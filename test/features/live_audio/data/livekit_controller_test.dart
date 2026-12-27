import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:resonate/features/live_audio/data/services/audio_band_tracker.dart';
import 'package:resonate/features/live_audio/data/services/audio_device_service.dart';
import 'package:resonate/features/live_audio/data/services/livekit_controller.dart';
import 'package:resonate/features/live_audio/data/services/livekit_session.dart';

import '../live_audio_test_helpers.dart';

class FakeLiveKitSession implements LiveKitSession {
  final connectionResult = Completer<bool>();
  final started = Completer<void>();

  int disposeCalls = 0;

  @override
  Stream<bool> get connectionStates => const Stream.empty();

  @override
  Stream<RoomEvent> get events => const Stream.empty();

  @override
  Stream<SpeakerBands> get speakerBands => const Stream.empty();

  @override
  Future<bool> connect({bool isReconnect = false}) {
    started.complete();
    return connectionResult.future;
  }

  @override
  Future<void> dispose() async {
    disposeCalls++;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class TestLiveKitController extends LiveKitController {
  TestLiveKitController(this.sessions);

  final List<FakeLiveKitSession> sessions;
  int index = 0;

  @override
  LiveKitSession createSession({
    required String liveKitUri,
    required String roomToken,
    required bool isLiveChapter,
  }) {
    return sessions[index++];
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LiveKitController connection lifecycle', () {
    late FakeLiveKitSession first;
    late FakeLiveKitSession second;
    late FakeAudioDeviceService audio;
    late ProviderContainer container;
    late LiveKitController controller;

    setUp(() {
      first = FakeLiveKitSession();
      second = FakeLiveKitSession();
      audio = FakeAudioDeviceService();

      container = ProviderContainer(
        overrides: [
          liveKitControllerProvider.overrideWith(
            () => TestLiveKitController([first, second]),
          ),
          audioDeviceServiceProvider.overrideWithValue(audio),
        ],
      );

      controller = container.read(liveKitControllerProvider.notifier);
    });

    tearDown(() async {
      await controller.disconnect();
      container.dispose();
    });

    test('an older failed connection does not dispose '
        'the newer session', () async {
      final firstConnection = controller.connect(
        liveKitUri: 'wss://example.com',
        roomToken: 'first',
      );

      await first.started.future;

      final secondConnection = controller.connect(
        liveKitUri: 'wss://example.com',
        roomToken: 'second',
      );

      await second.started.future;

      second.connectionResult.complete(true);
      expect(await secondConnection, isTrue);

      first.connectionResult.complete(false);
      expect(await firstConnection, isFalse);

      expect(second.disposeCalls, 0);
      expect(container.read(liveKitControllerProvider).hasSession, isTrue);
    });

    test('disconnect invalidates a pending connection', () async {
      final connection = controller.connect(
        liveKitUri: 'wss://example.com',
        roomToken: 'first',
      );

      await first.started.future;

      await controller.disconnect();

      first.connectionResult.complete(true);

      expect(await connection, isFalse);
      expect(first.disposeCalls, 1);
      expect(audio.setCalls, isEmpty);

      expect(container.read(liveKitControllerProvider).hasSession, isFalse);
    });

    test('an older successful connection cannot replace '
        'the newer session', () async {
      final firstConnection = controller.connect(
        liveKitUri: 'wss://example.com',
        roomToken: 'first',
      );

      await first.started.future;

      final secondConnection = controller.connect(
        liveKitUri: 'wss://example.com',
        roomToken: 'second',
      );

      await second.started.future;

      second.connectionResult.complete(true);
      expect(await secondConnection, isTrue);

      first.connectionResult.complete(true);
      expect(await firstConnection, isFalse);

      expect(first.disposeCalls, 1);
      expect(second.disposeCalls, 0);
      expect(audio.setCalls.length, 1);

      expect(container.read(liveKitControllerProvider).hasSession, isTrue);
    });
  });
}
