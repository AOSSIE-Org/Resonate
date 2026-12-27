import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resonate/features/stories/data/chapter_playback_progress.dart';
import 'package:resonate/features/stories/data/services/chapter_audio.dart';
import 'package:resonate/features/stories/model/sleep_timer_state.dart';
import 'package:resonate/features/stories/viewmodel/sleep_timer_notifier.dart';

class _FakeChapterAudio implements ChapterAudio {
  final _position = StreamController<Duration>.broadcast();
  final _playing = StreamController<bool>.broadcast();
  final _duration = StreamController<Duration?>.broadcast();

  int pauseCount = 0;
  double _volume = 0.8;
  final List<double> volumeHistory = [];

  @override
  Stream<Duration> get positionChanges => _position.stream;

  @override
  Stream<bool> get playingChanges => _playing.stream;

  @override
  Stream<Duration?> get durationChanges => _duration.stream;

  @override
  Future<void> load(String url) async {}

  @override
  Future<void> play() async {}

  @override
  Future<void> pause() async => pauseCount++;

  @override
  Future<void> seek(Duration position) async {}

  @override
  Future<void> release() async {}

  @override
  double get currentVolume => _volume;

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume.clamp(0.0, 1.0);
    volumeHistory.add(_volume);
  }

  void emitPosition(Duration position) => _position.add(position);

  void dispose() {
    _position.close();
    _playing.close();
    _duration.close();
  }
}

void main() {
  late _FakeChapterAudio audio;
  Duration currentPos = Duration.zero;
  Duration chapterDur = const Duration(minutes: 10);

  setUp(() {
    audio = _FakeChapterAudio();
    currentPos = Duration.zero;
    chapterDur = const Duration(minutes: 10);
  });

  tearDown(() => audio.dispose());

  ProviderContainer makeContainer() {
    return ProviderContainer(
      overrides: [
        chapterAudioForChapterProvider('c1').overrideWithValue(audio),
        chapterPlaybackProgressProvider(
          'c1',
        ).overrideWithValue((position: currentPos, duration: chapterDur)),
      ],
    );
  }

  testWidgets('countdown decrements remaining every second', (tester) async {
    final container = makeContainer();
    final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});

    final notifier = container.read(sleepTimerProvider('c1').notifier)
      ..nowProvider = tester.binding.clock.now;
    await notifier.start(
      mode: SleepTimerMode.preset,
      presetMinutes: 2,
      endOfChapter: false,
    );

    expect(sub.read().isActive, isTrue);
    expect(sub.read().remaining, const Duration(minutes: 2));

    await tester.pump(const Duration(seconds: 5));
    expect(sub.read().remaining, const Duration(minutes: 1, seconds: 55));

    sub.close();
    container.dispose();
  });

  testWidgets(
    '60s linear fade-out lowers volume to 0.0, pauses, and restores original volume',
    (tester) async {
      audio._volume = 0.8;
      final container = makeContainer();
      final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});
      addTearDown(() {
        sub.close();
        container.dispose();
      });

      final notifier = container.read(sleepTimerProvider('c1').notifier)
        ..nowProvider = tester.binding.clock.now;
      await notifier.start(
        mode: SleepTimerMode.custom,
        customDuration: const Duration(seconds: 70),
        endOfChapter: false,
      );

      // Elapse 10 seconds -> hits 60s remaining, fade-out begins
      await tester.pump(const Duration(seconds: 10));
      expect(sub.read().isFading, isTrue);
      expect(audio.pauseCount, 0);

      // Elapse 30 seconds into fade -> volume roughly halved
      await tester.pump(const Duration(seconds: 30));
      expect(audio.currentVolume, closeTo(0.4, 0.05));
      expect(audio.pauseCount, 0);

      // Elapse remaining 30 seconds -> volume reaches 0.0, pauses, restores 0.8
      await tester.pump(const Duration(seconds: 30));
      expect(audio.pauseCount, 1);
      expect(audio.volumeHistory, contains(0.0));
      expect(audio.currentVolume, 0.8);
      expect(sub.read().isActive, isFalse);
      expect(sub.read().isFading, isFalse);
    },
  );

  testWidgets('cancel during fade-out restores original volume even when 1.0', (
    tester,
  ) async {
    audio._volume = 1.0;
    final container = makeContainer();
    final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});
    addTearDown(() {
      sub.close();
      container.dispose();
    });

    final notifier = container.read(sleepTimerProvider('c1').notifier)
      ..nowProvider = tester.binding.clock.now;
    await notifier.start(
      mode: SleepTimerMode.custom,
      customDuration: const Duration(seconds: 30),
      endOfChapter: false,
    );

    await tester.pump(const Duration(seconds: 20));
    expect(sub.read().isFading, isTrue);
    expect(audio.currentVolume, lessThan(0.8));

    await notifier.cancel();

    expect(sub.read().isActive, isFalse);
    expect(audio.currentVolume, 1.0);
  });

  testWidgets(
    'addTime extends remaining duration and cancels active fade-out',
    (tester) async {
      audio._volume = 0.9;
      final container = makeContainer();
      final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});

      final notifier = container.read(sleepTimerProvider('c1').notifier)
        ..nowProvider = tester.binding.clock.now;
      await notifier.start(
        mode: SleepTimerMode.custom,
        customDuration: const Duration(seconds: 30),
        endOfChapter: false,
      );

      await tester.pump(const Duration(seconds: 10));
      expect(sub.read().isFading, isTrue);

      await notifier.addTime(const Duration(minutes: 5));

      expect(sub.read().isFading, isFalse);
      expect(sub.read().remaining, const Duration(minutes: 5, seconds: 20));
      expect(audio.currentVolume, 0.9);

      // Verify _endTime was extended so countdown continues from 5m20s
      await tester.pump(const Duration(seconds: 5));
      expect(sub.read().remaining, const Duration(minutes: 5, seconds: 15));

      sub.close();
      container.dispose();
    },
  );

  testWidgets('countdown catches up accurately after background time jump', (
    tester,
  ) async {
    var fakeNow = DateTime(2026, 1, 1, 12, 0, 0);
    final container = makeContainer();
    final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});

    final notifier = container.read(sleepTimerProvider('c1').notifier)
      ..nowProvider = () => fakeNow;
    await notifier.start(
      mode: SleepTimerMode.preset,
      presetMinutes: 2,
      endOfChapter: false,
    );

    // Simulate 45 seconds passing while app was backgrounded, then 1 tick
    fakeNow = fakeNow.add(const Duration(seconds: 45));
    await tester.pump(const Duration(seconds: 1));

    expect(sub.read().remaining, const Duration(minutes: 1, seconds: 15));

    sub.close();
    container.dispose();
  });

  testWidgets(
    'fade-out guard prevents duplicate fade timers across countdown ticks',
    (tester) async {
      audio._volume = 1.0;
      final container = makeContainer();
      final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});

      final notifier = container.read(sleepTimerProvider('c1').notifier)
        ..nowProvider = tester.binding.clock.now;
      await notifier.start(
        mode: SleepTimerMode.custom,
        customDuration: const Duration(seconds: 30),
        endOfChapter: false,
      );

      expect(sub.read().isFading, isTrue);

      // Pump 1 second: countdown ticks at 29s (still <= 30s), should not
      // spawn a second fade timer (10 steps of 100ms = 10 volume writes).
      audio.volumeHistory.clear();
      await tester.pump(const Duration(seconds: 1));

      expect(audio.volumeHistory.length, 10);
      expect(sub.read().isFading, isTrue);

      sub.close();
      container.dispose();
    },
  );

  testWidgets('endOfChapter tracks playback position and triggers fade-out', (
    tester,
  ) async {
    currentPos = const Duration(minutes: 8, seconds: 30);
    chapterDur = const Duration(minutes: 10);

    final container = makeContainer();
    final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});

    final notifier = container.read(sleepTimerProvider('c1').notifier);
    await notifier.start(mode: SleepTimerMode.endOfChapter, endOfChapter: true);

    expect(sub.read().remaining, const Duration(minutes: 1, seconds: 30));

    audio.emitPosition(const Duration(minutes: 9, seconds: 35));
    await tester.pump();

    expect(sub.read().remaining, const Duration(seconds: 25));
    expect(sub.read().isFading, isTrue);

    sub.close();
    container.dispose();
  });

  testWidgets('restarting timer during fade-out restores original volume', (
    tester,
  ) async {
    audio._volume = 0.9;
    final container = makeContainer();
    final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});
    addTearDown(() {
      sub.close();
      container.dispose();
    });

    final notifier = container.read(sleepTimerProvider('c1').notifier)
      ..nowProvider = tester.binding.clock.now;
    await notifier.start(
      mode: SleepTimerMode.custom,
      customDuration: const Duration(seconds: 30),
      endOfChapter: false,
    );

    await tester.pump(const Duration(seconds: 15));
    expect(sub.read().isFading, isTrue);
    expect(audio.currentVolume, lessThan(0.5));

    await notifier.start(
      mode: SleepTimerMode.preset,
      presetMinutes: 5,
      endOfChapter: false,
    );

    expect(sub.read().isFading, isFalse);
    expect(audio.currentVolume, 0.9);

    await notifier.cancel();
    expect(audio.currentVolume, 0.9);
  });

  testWidgets(
    'endOfChapter with under 60s remaining fades over the actual remaining time',
    (tester) async {
      audio._volume = 1.0;
      currentPos = const Duration(minutes: 9, seconds: 35);
      chapterDur = const Duration(minutes: 10);

      final container = makeContainer();
      final sub = container.listen(sleepTimerProvider('c1'), (_, _) {});
      addTearDown(() {
        sub.close();
        container.dispose();
      });

      final notifier = container.read(sleepTimerProvider('c1').notifier);
      await notifier.start(
        mode: SleepTimerMode.endOfChapter,
        endOfChapter: true,
      );

      expect(sub.read().isFading, isTrue);
      expect(sub.read().remaining, const Duration(seconds: 25));

      await tester.pump(const Duration(seconds: 25));
      expect(audio.pauseCount, 1);
      expect(audio.volumeHistory, contains(0.0));
      expect(audio.currentVolume, 1.0);
      expect(sub.read().isActive, isFalse);
      expect(sub.read().isFading, isFalse);
    },
  );
}
