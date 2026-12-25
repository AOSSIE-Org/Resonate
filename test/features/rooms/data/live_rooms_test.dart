import 'dart:async';

import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:resonate/features/auth/model/auth_state.dart';
import 'package:resonate/features/rooms/data/live_rooms.dart';
import 'package:resonate/features/rooms/data/room_launcher.dart';
import 'package:resonate/utils/constants.dart';

import '../../../helpers/test_root_container.dart';
import '../../../helpers/test_root_container.mocks.dart';

Row _roomRow({
  String id = 'r1',
  String name = 'Room',
  String description = '',
  int totalParticipants = 1,
  List<String> tags = const [],
  String adminUid = 'me',
  List<String> reportedUsers = const [],
}) =>
    buildRow(
      id: id,
      tableId: roomsTableId,
      databaseId: databaseId,
      data: {
        'name': name,
        'description': description,
        'totalParticipants': totalParticipants,
        'tags': tags,
        'adminUid': adminUid,
        'reportedUsers': reportedUsers,
      },
    );

void main() {
  late MockTablesDB tables;
  late MockRealtime realtime;
  late MockFunctions functions;
  late StreamController<RealtimeMessage> roomEvents;

  setUp(() {
    stubFlutterSecureStorageChannel();
    tables = MockTablesDB();
    realtime = MockRealtime();
    functions = MockFunctions();
    roomEvents = stubRealtimeChannel(realtime);
    // Default: no participants for any room (avoids per-test boilerplate).
    when(tables.listRows(
      databaseId: databaseId,
      tableId: participantsTableId,
      queries: anyNamed('queries'),
    )).thenAnswer((_) async => RowList(total: 0, rows: []));
    when(tables.deleteRow(
      databaseId: anyNamed('databaseId'),
      tableId: anyNamed('tableId'),
      rowId: anyNamed('rowId'),
    )).thenAnswer((_) async => '');
  });

  // The live-rooms cache now lives in the data layer as a plain list (search is
  // per-view UI state handled by the browser, not the cache).
  group('LiveRooms (data-layer cache)', () {
    test('build loads rooms from the repository', () async {
      when(tables.listRows(
        databaseId: databaseId,
        tableId: roomsTableId,
        queries: anyNamed('queries'),
      )).thenAnswer((_) async => RowList(
            total: 2,
            rows: [_roomRow(id: 'r1'), _roomRow(id: 'r2')],
          ));

      final container = await installTestRootContainer(
        authState: AuthState.authenticated(fakeAuthUser(uid: 'me')),
        tables: tables,
        realtime: realtime,
        functions: functions,
      );

      final rooms = await container.read(liveRoomsProvider.future);
      expect(rooms, hasLength(2));
    });

    test('refresh re-invokes repository load', () async {
      var callCount = 0;
      when(tables.listRows(
        databaseId: databaseId,
        tableId: roomsTableId,
        queries: anyNamed('queries'),
      )).thenAnswer((_) async {
        callCount++;
        return RowList(total: 0, rows: []);
      });

      final container = await installTestRootContainer(
        authState: AuthState.authenticated(fakeAuthUser(uid: 'me')),
        tables: tables,
        realtime: realtime,
        functions: functions,
      );
      await container.read(liveRoomsProvider.future);
      expect(callCount, 1);

      await container.read(liveRoomsProvider.notifier).refresh();
      expect(callCount, 2);
    });
  });

  // Without these the list only ever changed from this device: a room opened or
  // closed on someone else's phone never arrived.
  group('LiveRooms follows the rooms table', () {
    const roomsChannel =
        'databases.$databaseId.tables.$roomsTableId.rows';

    Future<ProviderContainer> openWith(List<Row> rows) async {
      when(tables.listRows(
        databaseId: databaseId,
        tableId: roomsTableId,
        queries: anyNamed('queries'),
      )).thenAnswer((_) async => RowList(total: rows.length, rows: rows));
      // A room arriving is fetched by id, the way getRoomById does.
      when(tables.getRow(
        databaseId: databaseId,
        tableId: roomsTableId,
        rowId: anyNamed('rowId'),
      )).thenAnswer(
        (invocation) async =>
            _roomRow(id: invocation.namedArguments[#rowId] as String),
      );
      final container = await installTestRootContainer(
        authState: AuthState.authenticated(fakeAuthUser(uid: 'me')),
        tables: tables,
        realtime: realtime,
        functions: functions,
      );
      await container.read(liveRoomsProvider.future);
      return container;
    }

    // Realtime payloads are the row flattened: fields beside the $ keys.
    Future<void> emit(String action, Row row) async {
      roomEvents.add(RealtimeMessage(
        events: ['$roomsChannel.${row.$id}.$action'],
        payload: {...row.toMap()..remove('data'), ...row.data},
        channels: const [roomsChannel],
        timestamp: '',
      ));
      for (var i = 0; i < 5; i++) {
        await Future<void>.delayed(Duration.zero);
      }
    }

    List<String> idsIn(ProviderContainer container) =>
        [for (final r in container.read(liveRoomsProvider).value!) r.id];

    test('a room opened elsewhere arrives', () async {
      final container = await openWith([_roomRow(id: 'r1')]);

      await emit('create', _roomRow(id: 'r2', name: 'New'));

      expect(idsIn(container), containsAll(['r1', 'r2']));
    });

    test('it arrives even when reported as an update', () async {
      final container = await openWith([_roomRow(id: 'r1')]);

      await emit('update', _roomRow(id: 'r2', name: 'New'));

      expect(idsIn(container), containsAll(['r1', 'r2']));
    });

    test('a room deleted elsewhere goes away', () async {
      final container = await openWith([_roomRow(id: 'r1'), _roomRow(id: 'r2')]);

      await emit('delete', _roomRow(id: 'r2'));

      expect(idsIn(container), ['r1']);
    });

    test('an update to a listed room patches it in place', () async {
      final container = await openWith([_roomRow(id: 'r1', totalParticipants: 1)]);

      await emit('update', _roomRow(id: 'r1', totalParticipants: 7));

      final rooms = container.read(liveRoomsProvider).value!;
      expect(rooms, hasLength(1));
      expect(rooms.single.totalParticipants, 7);
    });

    test('a room I reported never joins the list', () async {
      final container = await openWith([_roomRow(id: 'r1')]);

      await emit(
        'create',
        _roomRow(id: 'r2', reportedUsers: const ['me']),
      );

      expect(idsIn(container), ['r1']);
    });
  });

  // The room page pops before its teardown finishes, so the list has to be
  // corrected in the cache or it shows the room the user just left.
  group('LiveRooms optimistic removal', () {
    Future<ProviderContainer> containerWith(List<Row> rows) async {
      when(tables.listRows(
        databaseId: databaseId,
        tableId: roomsTableId,
        queries: anyNamed('queries'),
      )).thenAnswer((_) async => RowList(total: rows.length, rows: rows));
      final container = await installTestRootContainer(
        authState: AuthState.authenticated(fakeAuthUser(uid: 'me')),
        tables: tables,
        realtime: realtime,
        functions: functions,
      );
      await container.read(liveRoomsProvider.future);
      return container;
    }

    List<String> idsIn(ProviderContainer container) => [
      for (final room in container.read(liveRoomsProvider).value!) room.id,
    ];

    test('removeLocally drops just that room', () async {
      final container = await containerWith([
        _roomRow(id: 'r1'),
        _roomRow(id: 'r2'),
      ]);

      container.read(liveRoomsProvider.notifier).removeLocally('r1');

      expect(idsIn(container), ['r2']);
    });

    test('the host leaving drops the room before it awaits anything', () async {
      final container = await containerWith([
        _roomRow(id: 'r1'),
        _roomRow(id: 'r2'),
      ]);

      // Deliberately not awaited: the page pops on the next frame, so the list
      // has to be right synchronously, not once the teardown finishes.
      final pending = container
          .read(roomLauncherProvider)
          .leave(fakeAppwriteRoom(id: 'r1', isUserAdmin: true));

      expect(idsIn(container), ['r2']);
      await pending;
      // The host leaving is what ends the room.
      verify(tables.deleteRow(
        databaseId: databaseId,
        tableId: roomsTableId,
        rowId: 'r1',
      )).called(1);
    });

    // A room outlives anyone but its host, so it stays listed; the refresh at
    // the end of leave picks up the new participant count.
    test('a listener leaving keeps the room in the list', () async {
      final container = await containerWith([
        _roomRow(id: 'r1', totalParticipants: 3),
        _roomRow(id: 'r2'),
      ]);

      await container
          .read(roomLauncherProvider)
          .leave(fakeAppwriteRoom(id: 'r1', isUserAdmin: false));

      expect(idsIn(container), ['r1', 'r2']);
      verifyNever(tables.deleteRow(
        databaseId: databaseId,
        tableId: roomsTableId,
        rowId: 'r1',
      ));
    });
  });

  group('RoomLauncher.createAndEnterLiveRoom', () {
    test('the new room joins the list without a refetch', () async {
      var roomListLoads = 0;
      when(tables.listRows(
        databaseId: databaseId,
        tableId: roomsTableId,
        queries: anyNamed('queries'),
      )).thenAnswer((_) async {
        roomListLoads++;
        return RowList(total: 0, rows: []);
      });
      when(tables.createRow(
        databaseId: databaseId,
        tableId: participantsTableId,
        rowId: anyNamed('rowId'),
        data: anyNamed('data'),
      )).thenAnswer((_) async => buildRow(
            id: 'doc-mine',
            tableId: participantsTableId,
            databaseId: databaseId,
            data: const {},
          ));
      when(tables.getRow(
        databaseId: anyNamed('databaseId'),
        tableId: anyNamed('tableId'),
        rowId: anyNamed('rowId'),
      )).thenAnswer((_) async => _roomRow(id: 'new-room'));
      when(tables.updateRow(
        databaseId: anyNamed('databaseId'),
        tableId: anyNamed('tableId'),
        rowId: anyNamed('rowId'),
        data: anyNamed('data'),
      )).thenAnswer((_) async => _roomRow(id: 'new-room'));
      when(tables.incrementRowColumn(
        databaseId: anyNamed('databaseId'),
        tableId: anyNamed('tableId'),
        rowId: anyNamed('rowId'),
        column: anyNamed('column'),
        value: anyNamed('value'),
      )).thenAnswer((_) async => _roomRow(id: 'new-room'));
      when(functions.createExecution(
        functionId: createRoomServiceId,
        body: anyNamed('body'),
      )).thenAnswer((_) async => _execution({
            'livekit_room': {'name': 'new-room'},
            'access_token': 'tok',
            'livekit_socket_url': 'wss://example.com',
          }));

      final container = await installTestRootContainer(
        authState: AuthState.authenticated(fakeAuthUser(uid: 'me')),
        tables: tables,
        realtime: realtime,
        functions: functions,
      );
      expect(await container.read(liveRoomsProvider.future), isEmpty);

      final created = await container
          .read(roomLauncherProvider)
          .createAndEnterLiveRoom(
            name: 'Standup',
            description: 'daily',
            tags: const ['work'],
          );

      // Minimising the sheet drops the host back here, and nothing else
      // reloads the list, so the room has to be in it already.
      final rooms = container.read(liveRoomsProvider).value;
      expect(rooms?.map((r) => r.id), contains(created.id));
      expect(rooms?.first.name, 'Standup');
      expect(roomListLoads, 1, reason: 'a refetch would race local edits');
    });
  });

  group('RoomLauncher.enterRoom', () {
    test('returns room with myDocId populated', () async {
      when(tables.deleteRow(
        databaseId: anyNamed('databaseId'),
        tableId: anyNamed('tableId'),
        rowId: anyNamed('rowId'),
      )).thenAnswer((_) async => '');
      when(tables.createRow(
        databaseId: databaseId,
        tableId: participantsTableId,
        rowId: anyNamed('rowId'),
        data: anyNamed('data'),
      )).thenAnswer((inv) async => buildRow(
            id: 'doc-mine',
            tableId: participantsTableId,
            databaseId: databaseId,
            data: const {},
          ));
      when(tables.getRow(
        databaseId: databaseId,
        tableId: roomsTableId,
        rowId: 'r1',
      )).thenAnswer((_) async => _roomRow(id: 'r1', totalParticipants: 1));
      when(tables.updateRow(
        databaseId: anyNamed('databaseId'),
        tableId: anyNamed('tableId'),
        rowId: anyNamed('rowId'),
        data: anyNamed('data'),
      )).thenAnswer((_) async => _roomRow());
      when(tables.incrementRowColumn(
        databaseId: anyNamed('databaseId'),
        tableId: anyNamed('tableId'),
        rowId: anyNamed('rowId'),
        column: anyNamed('column'),
        value: anyNamed('value'),
      )).thenAnswer((_) async => _roomRow(totalParticipants: 2));
      when(tables.decrementRowColumn(
        databaseId: anyNamed('databaseId'),
        tableId: anyNamed('tableId'),
        rowId: anyNamed('rowId'),
        column: anyNamed('column'),
        value: anyNamed('value'),
      )).thenAnswer((_) async => _roomRow(totalParticipants: 0));
      when(functions.createExecution(
        functionId: joinRoomServiceId,
        body: anyNamed('body'),
      )).thenAnswer((_) async => _execution({
            'access_token': 'tok',
            'livekit_socket_url': 'wss://example.com',
          }));

      final container = await installTestRootContainer(
        authState: AuthState.authenticated(fakeAuthUser(uid: 'me')),
        tables: tables,
        realtime: realtime,
        functions: functions,
      );

      final joined = await container
          .read(roomLauncherProvider)
          .enterRoom(fakeAppwriteRoom(id: 'r1', isUserAdmin: false));

      expect(joined.myDocId, 'doc-mine');
    });

    test('rethrows when the cloud function fails', () async {
      when(functions.createExecution(
        functionId: joinRoomServiceId,
        body: anyNamed('body'),
      )).thenThrow(Exception('appwrite down'));

      final container = await installTestRootContainer(
        authState: AuthState.authenticated(fakeAuthUser(uid: 'me')),
        tables: tables,
        realtime: realtime,
        functions: functions,
      );

      expect(
        () => container
            .read(roomLauncherProvider)
            .enterRoom(fakeAppwriteRoom(id: 'r1')),
        throwsA(isA<Exception>()),
      );
    });
  });
  // A refresh or a room fetch can outlive the account it was started for. If
  // its result is applied afterwards, the previous account's rooms land in the
  // new account's list, so both paths check the session generation.
  group('LiveRooms account switch', () {
    late FakeAuthRepository auth;
    late List<Completer<RowList>> loads;

    Future<ProviderContainer> open() async {
      loads = [];
      auth = FakeAuthRepository(
        AuthState.authenticated(fakeAuthUser(uid: 'alice')),
      );
      when(tables.listRows(
        databaseId: databaseId,
        tableId: roomsTableId,
        queries: anyNamed('queries'),
      )).thenAnswer((_) {
        final pending = Completer<RowList>();
        loads.add(pending);
        return pending.future;
      });
      final container = await installTestRootContainer(
        authRepository: auth,
        tables: tables,
        realtime: realtime,
        functions: functions,
      );
      addTearDown(() {
        for (final pending in loads) {
          if (!pending.isCompleted) {
            pending.complete(RowList(total: 0, rows: []));
          }
        }
      });
      return container;
    }

    // Resolves the oldest load still in flight.
    Future<void> resolveLoad(List<Row> rows) async {
      final pending = loads.removeAt(0);
      pending.complete(RowList(total: rows.length, rows: rows));
      await pumpEventQueue();
    }

    Future<void> signIn(ProviderContainer container, String uid) async {
      auth.state = AuthState.authenticated(fakeAuthUser(uid: uid));
      await auth.refresh();
      await pumpEventQueue();
    }

    List<String> idsIn(ProviderContainer container) => [
      for (final room in container.read(liveRoomsProvider).value!) room.id,
    ];

    test('a refresh started as the old account cannot replace the new list',
        () async {
      final container = await open();

      final firstLoad = container.read(liveRoomsProvider.future);
      await resolveLoad([_roomRow(id: 'a1')]);
      await firstLoad;
      expect(idsIn(container), ['a1']);

      final refreshing = container.read(liveRoomsProvider.notifier).refresh();
      await pumpEventQueue();
      final staleLoad = loads.removeAt(0);

      await signIn(container, 'bob');
      final bobLoad = container.read(liveRoomsProvider.future);
      await resolveLoad([_roomRow(id: 'b1')]);
      await bobLoad;

      await signIn(container, 'alice');
      final aliceLoad = container.read(liveRoomsProvider.future);
      await resolveLoad([_roomRow(id: 'a1')]);
      await aliceLoad;

      staleLoad.complete(RowList(total: 1, rows: [_roomRow(id: 'stale')]));
      await refreshing;
      await pumpEventQueue();

      expect(idsIn(container), ['a1']);
    });

    test('a room fetch started as the old account cannot add to the new list',
        () async {
      final container = await open();

      final pendingRoom = Completer<Row>();
      when(tables.getRow(
        databaseId: databaseId,
        tableId: roomsTableId,
        rowId: 'a2',
      )).thenAnswer((_) => pendingRoom.future);

      final firstLoad = container.read(liveRoomsProvider.future);
      await resolveLoad([_roomRow(id: 'a1')]);
      await firstLoad;

      final incoming = _roomRow(id: 'a2');
      roomEvents.add(RealtimeMessage(
        events: ['databases.$databaseId.tables.$roomsTableId.rows.a2.create'],
        payload: {...incoming.toMap()..remove('data'), ...incoming.data},
        channels: ['databases.$databaseId.tables.$roomsTableId.rows'],
        timestamp: '',
      ));
      await pumpEventQueue();

      await signIn(container, 'bob');
      final bobLoad = container.read(liveRoomsProvider.future);
      await resolveLoad([_roomRow(id: 'b1')]);
      await bobLoad;

      await signIn(container, 'alice');
      final aliceLoad = container.read(liveRoomsProvider.future);
      await resolveLoad([_roomRow(id: 'a1')]);
      await aliceLoad;

      pendingRoom.complete(incoming);
      await pumpEventQueue();

      expect(idsIn(container), ['a1']);
    });
  });
}

MockExecution _execution(Map<String, dynamic> body) {
  final json = '{'
      '"livekit_room":{"name":"r1"},'
      '"access_token":"${body['access_token']}",'
      '"livekit_socket_url":"${body['livekit_socket_url']}"'
      '}';
  final exec = MockExecution();
  when(exec.responseStatusCode).thenReturn(200);
  when(exec.responseBody).thenReturn(json);
  return exec;
}
