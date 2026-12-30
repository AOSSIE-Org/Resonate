import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resonate/features/stories/data/services/chapter_audio.dart';
import 'package:resonate/features/stories/viewmodel/chapter_player_notifier.dart';

// Stands in for the audio SDK so playback can be driven without a platform
// channel. Before `ChapterAudio` existed the notifier built its own
// AudioPlayer, which left everything below untestable.
class _FakeChapterAudio implements ChapterAudio {
  final _position = StreamController<Duration>.broadcast();
  final _duration = StreamController<Duration>.broadcast();
  final _playing = StreamController<bool>.broadcast();

  String? loadedUrl;
  int playCount = 0;
  int pauseCount = 0;
  int releaseCount = 0;
  final seeks = <Duration>[];
  final pendingSeeks = <Completer<void>>[];
  bool holdSeeks = false;

  @override
  Stream<Duration> get positionChanges => _position.stream;

  @override
  Stream<Duration> get durationChanges => _duration.stream;

  @override
  Stream<bool> get playingChanges => _playing.stream;

  @override
  Future<void> load(String url) async => loadedUrl = url;

  @override
  Future<void> play() async => playCount++;

  @override
  Future<void> pause() async => pauseCount++;

  @override
  Future<void> seek(Duration position) {
    seeks.add(position);
    if (!holdSeeks) return Future.value();
    final completer = Completer<void>();
    pendingSeeks.add(completer);
    return completer.future;
  }

  @override
  Future<void> release() async => releaseCount++;

  void emitPosition(Duration position) => _position.add(position);

  void emitDuration(Duration duration) => _duration.add(duration);

  void emitPlaying(bool playing) => _playing.add(playing);

  void dispose() {
    _position.close();
    _duration.close();
    _playing.close();
  }
}

void main() {
  setUp(TestWidgetsFlutterBinding.ensureInitialized);

  late _FakeChapterAudio audio;

  setUp(() {
    audio = _FakeChapterAudio();
    addTearDown(audio.dispose);
  });

  ProviderContainer makeContainer() {
    final container = ProviderContainer(
      overrides: [chapterAudioFactoryProvider.overrideWithValue(() => audio)],
    );
    addTearDown(container.dispose);
    return container;
  }

  ChapterPlayer started(
    ProviderContainer container, {
    String lyrics = '',
    Duration duration = const Duration(seconds: 30),
  }) {
    final key = chapterPlayerProvider('c1');
    container.listen(key, (_, _) {});
    final notifier = container.read(key.notifier);
    notifier.initialize(
      audioUrl: 'http://audio/c1.mp3',
      lyrics: lyrics,
      duration: duration,
    );
    return notifier;
  }

  test('build returns the default player state', () {
    final container = makeContainer();
    final key = chapterPlayerProvider('c1');
    container.listen(key, (_, _) {});

    final state = container.read(key);

    expect(state.sliderProgress, 0.0);
    expect(state.isPlaying, isFalse);
    expect(state.chapterDuration, Duration.zero);
  });

  test('onSliderChanged updates the slider progress', () {
    final container = makeContainer();
    final key = chapterPlayerProvider('c1');
    container.listen(key, (_, _) {});

    container.read(key.notifier).onSliderChanged(42.0);

    expect(container.read(key).sliderProgress, 42.0);
  });

  test('initialize loads the audio source and keeps the duration', () {
    final container = makeContainer();

    final notifier = started(container);

    expect(audio.loadedUrl, 'http://audio/c1.mp3');
    expect(notifier.chapterDuration, const Duration(seconds: 30));
  });

  test('a position event drives the slider progress', () async {
    final container = makeContainer();
    started(container);

    audio.emitPosition(const Duration(milliseconds: 1500));
    await Future<void>.delayed(Duration.zero);

    expect(container.read(chapterPlayerProvider('c1')).sliderProgress, 1500.0);
  });

  test('a playing event drives isPlaying', () async {
    final container = makeContainer();
    started(container);

    audio.emitPlaying(true);
    await Future<void>.delayed(Duration.zero);

    expect(container.read(chapterPlayerProvider('c1')).isPlaying, isTrue);
  });

  test('togglePlayPause plays when paused and pauses when playing', () async {
    final container = makeContainer();
    final notifier = started(container);

    notifier.togglePlayPause();
    expect(audio.playCount, 1);

    audio.emitPlaying(true);
    await Future<void>.delayed(Duration.zero);
    notifier.togglePlayPause();

    expect(audio.pauseCount, 1);
  });

  test('onSliderChangeEnd seeks to the dragged position', () {
    final container = makeContainer();
    final notifier = started(container);

    notifier.onSliderChangeEnd(2000);

    expect(audio.seeks, [const Duration(milliseconds: 2000)]);
  });

  test('seek passes the position straight through', () {
    final container = makeContainer();
    final notifier = started(container);

    notifier.seek(const Duration(seconds: 5));

    expect(audio.seeks, [const Duration(seconds: 5)]);
  });

  test('disposing the container releases the audio player', () {
    final container = ProviderContainer(
      overrides: [chapterAudioFactoryProvider.overrideWithValue(() => audio)],
    );
    started(container);

    container.dispose();

    expect(audio.releaseCount, 1);
  });

  group('skip controls', () {
    test(
      'skipBackward rewinds 10 seconds from 15 seconds to 5 seconds',
      () async {
        final container = makeContainer();
        final notifier = started(container);
        audio.emitPosition(const Duration(seconds: 15));
        await Future<void>.delayed(Duration.zero);

        notifier.skipBackward();

        expect(audio.seeks, [const Duration(seconds: 5)]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          5000.0,
        );
      },
    );

    test('skipBackward clamps to zero when skipping from 4 seconds', () async {
      final container = makeContainer();
      final notifier = started(container);
      audio.emitPosition(const Duration(seconds: 4));
      await Future<void>.delayed(Duration.zero);

      notifier.skipBackward();

      expect(audio.seeks, [Duration.zero]);
      expect(container.read(chapterPlayerProvider('c1')).sliderProgress, 0.0);
    });

    test(
      'skipForward advances 10 seconds from 10 seconds to 20 seconds',
      () async {
        final container = makeContainer();
        final notifier = started(container);
        audio.emitPosition(const Duration(seconds: 10));
        await Future<void>.delayed(Duration.zero);

        notifier.skipForward();

        expect(audio.seeks, [const Duration(seconds: 20)]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          20000.0,
        );
      },
    );

    test(
      'skipForward clamps to the 30-second track end from 25 seconds',
      () async {
        final container = makeContainer();
        final notifier = started(container);
        audio.emitPosition(const Duration(seconds: 25));
        await Future<void>.delayed(Duration.zero);

        notifier.skipForward();

        expect(audio.seeks, [const Duration(seconds: 30)]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          30000.0,
        );
      },
    );

    test(
      'handles zero or unknown duration without clamping forward skips to zero',
      () async {
        final container = makeContainer();
        final notifier = started(container, duration: Duration.zero);

        notifier.skipForward();
        expect(audio.seeks, [const Duration(seconds: 10)]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          10000.0,
        );
        await Future<void>.delayed(Duration.zero);

        // Once runtime duration arrives from the audio service, forward skips clamp to it.
        audio.emitDuration(const Duration(seconds: 30));
        audio.emitPosition(const Duration(seconds: 25));
        await Future<void>.delayed(Duration.zero);

        notifier.skipForward();
        expect(notifier.chapterDuration, const Duration(seconds: 30));
        expect(audio.seeks.last, const Duration(seconds: 30));
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          30000.0,
        );
      },
    );

    test('synchronizes slider progress and lyric controller on skip', () async {
      final container = makeContainer();
      final notifier = started(
        container,
        lyrics: '[00:01.00]line one\n[00:10.00]line two\n[00:20.00]line three',
      );
      audio.emitPosition(const Duration(seconds: 15));
      await Future<void>.delayed(Duration.zero);
      expect(notifier.lyricController.activeLineIndexListenable.value, 1);

      notifier.skipBackward();
      expect(
        container.read(chapterPlayerProvider('c1')).sliderProgress,
        5000.0,
      );
      expect(notifier.lyricController.activeLineIndexListenable.value, 0);

      notifier.skipForward();
      expect(
        container.read(chapterPlayerProvider('c1')).sliderProgress,
        15000.0,
      );
      expect(notifier.lyricController.activeLineIndexListenable.value, 1);
    });

    test('preserves playback state when paused and when playing', () async {
      final container = makeContainer();
      final notifier = started(container);
      audio.emitPosition(const Duration(seconds: 12));
      await Future<void>.delayed(Duration.zero);

      notifier.skipBackward();
      expect(container.read(chapterPlayerProvider('c1')).isPlaying, isFalse);
      expect(audio.playCount, 0);
      expect(audio.pauseCount, 0);

      audio.emitPlaying(true);
      await Future<void>.delayed(Duration.zero);

      notifier.skipForward();
      expect(container.read(chapterPlayerProvider('c1')).isPlaying, isTrue);
      expect(audio.playCount, 0);
      expect(audio.pauseCount, 0);
    });

    test(
      'skipping exactly to zero and exactly to track end succeeds',
      () async {
        final container = makeContainer();
        final notifier = started(container);

        audio.emitPosition(const Duration(seconds: 10));
        await Future<void>.delayed(Duration.zero);
        notifier.skipBackward();
        expect(audio.seeks.last, Duration.zero);
        expect(container.read(chapterPlayerProvider('c1')).sliderProgress, 0.0);
        await Future<void>.delayed(Duration.zero);

        audio.emitPosition(const Duration(seconds: 20));
        await Future<void>.delayed(Duration.zero);
        notifier.skipForward();
        expect(audio.seeks.last, const Duration(seconds: 30));
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          30000.0,
        );
      },
    );

    test(
      'ignores stale position events while seek is in flight and coalesces three rapid skips sequentially',
      () async {
        final container = makeContainer();
        final notifier = started(
          container,
          duration: const Duration(seconds: 40),
          lyrics:
              '[00:01.00]line one\n[00:10.00]line two\n[00:20.00]line three\n[00:30.00]line four',
        );
        audio.holdSeeks = true;
        audio.emitPosition(const Duration(seconds: 2));
        await Future<void>.delayed(Duration.zero);

        // Three rapid consecutive taps while the first seek has not completed yet.
        notifier.skipForward();
        notifier.skipForward();
        notifier.skipForward();

        // Only the first seek is dispatched immediately; intermediate 22s is coalesced.
        expect(audio.seeks, [const Duration(seconds: 12)]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          32000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 3);

        // A stale pre-seek position event arrives before seek #1 completes.
        audio.emitPosition(const Duration(seconds: 3));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          32000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 3);

        // Completing the first seek dispatches only the latest coalesced target (32s).
        audio.pendingSeeks[0].complete();
        await Future<void>.delayed(Duration.zero);
        expect(audio.seeks, [
          const Duration(seconds: 12),
          const Duration(seconds: 32),
        ]);

        // Stale position events remain ignored while the coalesced seek is still active.
        audio.emitPosition(const Duration(seconds: 12));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          32000.0,
        );

        // Once the final seek finishes, normal position updates resume.
        audio.pendingSeeks[1].complete();
        await Future<void>.delayed(Duration.zero);
        audio.emitPosition(const Duration(seconds: 33));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          33000.0,
        );
      },
    );

    test(
      'failed seek restores last confirmed position and clears guard',
      () async {
        final container = makeContainer();
        final notifier = started(
          container,
          lyrics:
              '[00:01.00]line one\n[00:10.00]line two\n[00:20.00]line three',
        );
        audio.emitPosition(const Duration(seconds: 12));
        await Future<void>.delayed(Duration.zero);
        expect(notifier.lyricController.activeLineIndexListenable.value, 1);

        audio.holdSeeks = true;
        notifier.skipForward();
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          22000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 2);

        audio.pendingSeeks[0].completeError(Exception('seek failed'));
        await Future<void>.delayed(Duration.zero);

        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          12000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 1);

        // Guard must be cleared so subsequent position stream ticks apply normally.
        audio.emitPosition(const Duration(seconds: 13));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          13000.0,
        );
      },
    );

    test(
      'failed seek continues to newer queued request instead of rolling back',
      () async {
        final container = makeContainer();
        final notifier = started(
          container,
          lyrics:
              '[00:01.00]line one\n[00:10.00]line two\n[00:20.00]line three',
        );
        audio.emitPosition(const Duration(seconds: 5));
        await Future<void>.delayed(Duration.zero);

        audio.holdSeeks = true;
        notifier.skipForward();
        notifier.skipForward();

        expect(audio.seeks, [const Duration(seconds: 15)]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          25000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 2);

        audio.pendingSeeks[0].completeError(Exception('first seek failed'));
        await Future<void>.delayed(Duration.zero);

        // Keeps newer optimistic position and executes queued 25s seek.
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          25000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 2);
        expect(audio.seeks, [
          const Duration(seconds: 15),
          const Duration(seconds: 25),
        ]);

        audio.pendingSeeks[1].complete();
        await Future<void>.delayed(Duration.zero);
        audio.emitPosition(const Duration(seconds: 26));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          26000.0,
        );
      },
    );

    test(
      'disposal during in-flight seek handles both completion and failure safely',
      () async {
        // Subcase 1: in-flight seek completes with a newer queued seek after dispose.
        final audioSuccess = _FakeChapterAudio()..holdSeeks = true;
        addTearDown(audioSuccess.dispose);
        final containerSuccess = ProviderContainer(
          overrides: [
            chapterAudioFactoryProvider.overrideWithValue(() => audioSuccess),
          ],
        );
        final key = chapterPlayerProvider('c1');
        containerSuccess.listen(key, (_, _) {});
        final notifierSuccess = containerSuccess.read(key.notifier);
        notifierSuccess.initialize(
          audioUrl: 'http://audio/c1.mp3',
          lyrics: '',
          duration: const Duration(seconds: 30),
        );
        audioSuccess.emitPosition(const Duration(seconds: 5));
        await Future<void>.delayed(Duration.zero);

        notifierSuccess.skipForward();
        notifierSuccess.skipForward();
        containerSuccess.dispose();

        audioSuccess.pendingSeeks[0].complete();
        await Future<void>.delayed(Duration.zero);
        expect(audioSuccess.seeks, [const Duration(seconds: 15)]);

        // Subcase 2: in-flight seek fails with a newer queued seek after dispose.
        final audioFailure = _FakeChapterAudio()..holdSeeks = true;
        addTearDown(audioFailure.dispose);
        final containerFailure = ProviderContainer(
          overrides: [
            chapterAudioFactoryProvider.overrideWithValue(() => audioFailure),
          ],
        );
        containerFailure.listen(key, (_, _) {});
        final notifierFailure = containerFailure.read(key.notifier);
        notifierFailure.initialize(
          audioUrl: 'http://audio/c1.mp3',
          lyrics: '',
          duration: const Duration(seconds: 30),
        );
        audioFailure.emitPosition(const Duration(seconds: 5));
        await Future<void>.delayed(Duration.zero);

        notifierFailure.skipForward();
        notifierFailure.skipForward();
        containerFailure.dispose();

        audioFailure.pendingSeeks[0].completeError(Exception('seek failed'));
        await Future<void>.delayed(Duration.zero);
        expect(audioFailure.seeks, [const Duration(seconds: 15)]);
      },
    );

    test(
      'serializes overlapping slider drag, lyric seek, and skip requests',
      () async {
        final container = makeContainer();
        final notifier = started(
          container,
          lyrics:
              '[00:01.00]line one\n[00:10.00]line two\n[00:20.00]line three',
        );
        audio.holdSeeks = true;
        audio.emitPosition(const Duration(seconds: 5));
        await Future<void>.delayed(Duration.zero);

        // Skip starts 15s, then slider drag end queues 22s, then skipBackward changes it to 12s.
        notifier.skipForward();
        notifier.onSliderChangeEnd(22000);
        notifier.skipBackward();

        expect(audio.seeks, [const Duration(seconds: 15)]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          12000.0,
        );

        audio.pendingSeeks[0].complete();
        await Future<void>.delayed(Duration.zero);
        expect(audio.seeks, [
          const Duration(seconds: 15),
          const Duration(seconds: 12),
        ]);

        // Stale position tick ignored while 12s seek is active.
        audio.emitPosition(const Duration(seconds: 15));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          12000.0,
        );

        audio.pendingSeeks[1].complete();
        await Future<void>.delayed(Duration.zero);

        // Overlapping lyric tap seek followed by skipForward runs sequentially.
        notifier.seek(const Duration(seconds: 4));
        notifier.skipForward();
        expect(audio.seeks, [
          const Duration(seconds: 15),
          const Duration(seconds: 12),
          const Duration(seconds: 4),
        ]);

        audio.pendingSeeks[2].complete();
        await Future<void>.delayed(Duration.zero);
        expect(audio.seeks, [
          const Duration(seconds: 15),
          const Duration(seconds: 12),
          const Duration(seconds: 4),
          const Duration(seconds: 14),
        ]);

        audio.pendingSeeks[3].complete();
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          14000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 1);
      },
    );

    test(
      'coalesces rapid mixed backward and forward skips to the final target',
      () async {
        final container = makeContainer();
        final notifier = started(
          container,
          lyrics:
              '[00:01.00]line one\n[00:10.00]line two\n[00:20.00]line three',
        );
        audio.holdSeeks = true;
        audio.emitPosition(const Duration(seconds: 15));
        await Future<void>.delayed(Duration.zero);

        // First tap dispatches 5s immediately; subsequent mixed taps queue:
        // 5s -> 0s -> 10s -> 20s.
        notifier.skipBackward();
        notifier.skipBackward();
        notifier.skipForward();
        notifier.skipForward();

        expect(audio.seeks, [const Duration(seconds: 5)]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          20000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 2);

        audio.pendingSeeks[0].complete();
        await Future<void>.delayed(Duration.zero);
        expect(audio.seeks, [
          const Duration(seconds: 5),
          const Duration(seconds: 20),
        ]);

        audio.pendingSeeks[1].complete();
        await Future<void>.delayed(Duration.zero);
        audio.emitPosition(const Duration(seconds: 21));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          21000.0,
        );
      },
    );

    test(
      'processes a seek arriving at drain-loop exit without dropping it',
      () async {
        final container = makeContainer();
        final notifier = started(container);
        audio.holdSeeks = true;
        audio.emitPosition(const Duration(seconds: 5));
        await Future<void>.delayed(Duration.zero);

        notifier.skipForward();
        expect(audio.seeks, [const Duration(seconds: 15)]);

        // Complete the active seek so the drain loop exits cleanly, then enqueue
        // immediately in the following turn and microtask.
        audio.pendingSeeks[0].complete();
        unawaited(Future.microtask(notifier.skipForward));
        await Future<void>.delayed(Duration.zero);

        expect(audio.seeks, [
          const Duration(seconds: 15),
          const Duration(seconds: 25),
        ]);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          25000.0,
        );

        audio.pendingSeeks[1].complete();
        await Future<void>.delayed(Duration.zero);
        audio.emitPosition(const Duration(seconds: 26));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          26000.0,
        );
      },
    );

    test(
      'ignores stale position event emitted during seek and delivered after completion',
      () async {
        final container = makeContainer();
        final notifier = started(
          container,
          lyrics:
              '[00:01.00]line one\n[00:10.00]line two\n[00:20.00]line three',
        );
        audio.holdSeeks = true;
        audio.emitPosition(const Duration(seconds: 10));
        await Future<void>.delayed(Duration.zero);

        notifier.skipForward();
        expect(audio.seeks, [const Duration(seconds: 20)]);

        // Emit a stale position during the in-flight seek whose asynchronous
        // broadcast delivery runs after the seek Future completes.
        unawaited(
          Future.microtask(
            () => audio.emitPosition(const Duration(seconds: 10)),
          ),
        );
        audio.pendingSeeks[0].complete();
        await Future<void>.delayed(Duration.zero);

        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          20000.0,
        );
        expect(notifier.lyricController.activeLineIndexListenable.value, 2);

        // Legitimate subsequent playback position updates still work.
        audio.emitPosition(const Duration(seconds: 21));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(chapterPlayerProvider('c1')).sliderProgress,
          21000.0,
        );
      },
    );

    test(
      'durationChanges updates watched ChapterPlayerState while paused and ignores non-positive or duplicate values',
      () async {
        final container = makeContainer();
        final key = chapterPlayerProvider('c1');
        var stateUpdates = 0;
        container.listen(key, (_, _) => stateUpdates++);
        container
            .read(key.notifier)
            .initialize(
              audioUrl: 'http://audio/c1.mp3',
              lyrics: '',
              duration: Duration.zero,
            );
        final baselineUpdates = stateUpdates;

        // Paused with zero stored duration: runtime duration notifies listeners
        // without needing any position or playing event.
        audio.emitDuration(const Duration(seconds: 30));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(key).chapterDuration,
          const Duration(seconds: 30),
        );
        expect(stateUpdates, baselineUpdates + 1);

        // Non-positive or identical emissions must not clobber state or notify.
        audio.emitDuration(Duration.zero);
        audio.emitDuration(const Duration(seconds: -5));
        audio.emitDuration(const Duration(seconds: 30));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(key).chapterDuration,
          const Duration(seconds: 30),
        );
        expect(stateUpdates, baselineUpdates + 1);

        // A changed positive runtime duration updates state again.
        audio.emitDuration(const Duration(seconds: 45));
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(key).chapterDuration,
          const Duration(seconds: 45),
        );
        expect(stateUpdates, baselineUpdates + 2);
      },
    );
  });
}
