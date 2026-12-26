import 'dart:async';
import 'package:resonate/utils/dev_log.dart';

import 'package:appwrite/appwrite.dart';
import 'package:resonate/features/auth/data/current_user.dart';
import 'package:resonate/features/rooms/data/repositories/rooms_repository.dart';
import 'package:resonate/features/rooms/model/appwrite_room.dart';
import 'package:resonate/utils/realtime_event.dart';
import 'package:resonate/utils/trace.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/live_rooms.g.dart';

// Data-layer cache of the live rooms list
@Riverpod(keepAlive: true)
class LiveRooms extends _$LiveRooms {
  StreamSubscription<RealtimeMessage>? _roomSub;
  String?_userUid;
  int _sessionGeneration=0;

  @override
  Future<List<AppwriteRoom>> build() async {
    ref.onDispose(_cancelRoomSub);
    final userUid = ref.watch(currentUserProvider)?.uid;
    if (_userUid != userUid) {
      _userUid = userUid;
      // Empty the cache so the previous account's rooms are never shown while
      // this account loads its own.
      state = const AsyncLoading();
    }
    final generation = ++_sessionGeneration;
    if (userUid == null) return const [];

    final repo = ref.watch(roomsRepositoryProvider);
    _subscribe(userUid, generation, repo);
    return repo.loadRooms(userUid);
  }

  // Without this the list only ever changed from this device.
    void _subscribe(String userUid, int generation, RoomsRepository repo) {
    _cancelRoomSub();
    _roomSub = repo.roomStream().listen((event) async {
      try {
        if (generation != _sessionGeneration) return;

        final roomId = event.payload[r'$id'] as String?;
        if (roomId == null) return;

        if (realtimeAction(event.events) case 'delete') {
          removeLocally(roomId);
          return;
        }

        final rooms = state.value;
        if (rooms == null) return;
        final index = rooms.indexWhere((room) => room.id == roomId);

        final reported = List<String>.from(
          event.payload['reportedUsers'] as List? ?? const [],
        );
        if (reported.contains(userUid)) {
          removeLocally(roomId);
          return;
        }

        if (index >= 0) {
          _replace(index, _patched(rooms[index], event.payload));
          return;
        }

        final room = await repo.getRoomById(roomId, userUid);
        if (room == null || !ref.mounted || generation != _sessionGeneration) {
          return;
        }
        addLocally(room);
      } catch (e) {
        log('live rooms listener error: $e');
      }
    });
  }
  
  void _cancelRoomSub() {
    final sub = _roomSub;
    _roomSub = null;
    if (sub != null) unawaited(sub.cancel());
  }

  void _replace(int index, AppwriteRoom room) {
    final rooms = state.value;
    if (rooms == null || index < 0 || index >= rooms.length) return;
    state = AsyncData([
      for (var i = 0; i < rooms.length; i++)
        if (i == index) room else rooms[i],
    ]);
  }

  AppwriteRoom _patched(AppwriteRoom room, Map<String, dynamic> payload) =>
      trace('LiveRooms.patch', () => _patch(room, payload));

  AppwriteRoom _patch(AppwriteRoom room, Map<String, dynamic> payload) {
    final tags = payload['tags'];
    return room.copyWith(
      name: (payload['name'] as String?) ?? room.name,
      description: (payload['description'] as String?) ?? room.description,
      totalParticipants:
          (payload['totalParticipants'] as num?)?.toInt() ??
          room.totalParticipants,
      tags: tags is List ? List<String>.from(tags) : room.tags,
    );
  }

  Future<void> refresh() async {
    final userUid = ref.read(currentUserProvider)?.uid;
    if (userUid == null) {
      state = const AsyncData([]);
      return;
    }

    final generation = _sessionGeneration;
    final refreshed = await AsyncValue.guard(
      () => ref.read(roomsRepositoryProvider).loadRooms(userUid),
    );
    if (!ref.mounted || generation != _sessionGeneration) return;
    state = refreshed;
  }

  void addLocally(AppwriteRoom room) {
    final rooms = state.value;
    if (rooms == null) return;
    if (rooms.any((existing) => existing.id == room.id)) return;
    state = AsyncData([room, ...rooms]);
  }

  // Drops a room from the cache
  void removeLocally(String roomId) {
    final rooms = state.value;
    if (rooms == null) return;
    state = AsyncData([
      for (final room in rooms)
        if (room.id != roomId) room,
    ]);
  }
}
