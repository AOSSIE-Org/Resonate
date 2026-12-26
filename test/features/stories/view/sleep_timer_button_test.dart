import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resonate/features/stories/data/chapter_playback_progress.dart';
import 'package:resonate/features/stories/model/chapter_player_state.dart';
import 'package:resonate/features/stories/model/sleep_timer_state.dart';
import 'package:resonate/features/stories/view/pages/chapter_play_page.dart';
import 'package:resonate/features/stories/view/widgets/sleep_timer_button.dart';
import 'package:resonate/features/stories/viewmodel/chapter_player_notifier.dart';
import 'package:resonate/features/stories/viewmodel/sleep_timer_notifier.dart';

import 'chapter_play_page_test.dart';
import 'stories_test_helpers.dart';

class _StubChapterPlayer extends ChapterPlayer {
  @override
  ChapterPlayerState build(String chapterId) => const ChapterPlayerState();

  @override
  Duration get chapterDuration => const Duration(minutes: 20);

  @override
  void initialize({
    required String audioUrl,
    required String lyrics,
    required Duration duration,
  }) {}
}

class _FakeSleepTimer extends SleepTimer {
  _FakeSleepTimer(this._initialState);

  final SleepTimerState _initialState;
  SleepTimerMode? lastStartedMode;
  int? lastPresetMinutes;
  Duration? lastCustomDuration;
  bool? lastEndOfChapter;
  bool? lastGentleFadeOut;
  int cancelCount = 0;
  final List<Duration> addedTimes = [];

  @override
  SleepTimerState build(String chapterId) => _initialState;

  @override
  Future<void> start({
    required SleepTimerMode mode,
    int presetMinutes = 0,
    Duration customDuration = Duration.zero,
    required bool endOfChapter,
    bool gentleFadeOut = true,
  }) async {
    lastStartedMode = mode;
    lastPresetMinutes = presetMinutes;
    lastCustomDuration = customDuration;
    lastEndOfChapter = endOfChapter;
    lastGentleFadeOut = gentleFadeOut;
    state = state.copyWith(
      isActive: true,
      remaining: mode == SleepTimerMode.preset
          ? Duration(minutes: presetMinutes)
          : customDuration,
      mode: mode,
      presetMinutes: presetMinutes,
      customDuration: customDuration,
      endOfChapter: endOfChapter,
      gentleFadeOut: gentleFadeOut,
    );
  }

  @override
  Future<void> cancel() async {
    cancelCount++;
    state = state.copyWith(
      isActive: false,
      remaining: Duration.zero,
      isFading: false,
    );
  }

  @override
  Future<void> addTime(Duration extra) async {
    addedTimes.add(extra);
    state = state.copyWith(remaining: state.remaining + extra);
  }
}

void main() {
  testStoryWidget(
    'Expanded ChapterPlayPage shows SleepTimerButton pill below Play/Pause and 15s seek buttons',
    (tester) async {
      final chapter = buildChapter(playDuration: 1200000);
      final sleepTimer = _FakeSleepTimer(const SleepTimerState());

      await pumpStoriesPage(
        tester,
        ChapterPlayPage(chapter: chapter),
        overrides: [
          chapterPlayerProvider(
            chapter.chapterId,
          ).overrideWith(_StubChapterPlayer.new),
          sleepTimerProvider(chapter.chapterId).overrideWith(() => sleepTimer),
        ],
      );
      await tester.pumpAndSettle();

      // Expanded pill is visible; collapsed compact button is hidden at opacity 0.
      expect(find.text('Zen-Sleep Timer'), findsOneWidget);
      final pillFinder = find.ancestor(
        of: find.text('Zen-Sleep Timer'),
        matching: find.byType(SleepTimerButton),
      );
      expect(pillFinder, findsOneWidget);

      final pillSize = tester.getSize(pillFinder);
      expect(pillSize.width, greaterThanOrEqualTo(48));
      expect(pillSize.height, greaterThanOrEqualTo(48));

      // Verify expanded pill is positioned below the Play/Pause button
      final playCenter = tester.getCenter(find.byIcon(Icons.play_arrow).first);
      final pillCenter = tester.getCenter(pillFinder);
      expect(pillCenter.dy, greaterThan(playCenter.dy));

      // Verify -15s and +15s buttons flank Play/Pause
      final replayFinder = find.bySemanticsLabel('Seek backward 15 seconds');
      final forwardFinder = find.bySemanticsLabel('Seek forward 15 seconds');
      expect(replayFinder, findsOneWidget);
      expect(forwardFinder, findsOneWidget);
      expect(tester.getCenter(replayFinder).dx, lessThan(playCenter.dx));
      expect(tester.getCenter(forwardFinder).dx, greaterThan(playCenter.dx));
    },
  );

  testStoryWidget(
    'SleepTimerButton shows live MM:SS countdown pill with primary contrast and Fading... when fading',
    (tester) async {
      final sleepTimer = _FakeSleepTimer(
        const SleepTimerState(
          isActive: true,
          remaining: Duration(minutes: 14, seconds: 32),
        ),
      );

      await pumpStoriesPage(
        tester,
        const Center(child: SleepTimerButton(chapterId: 'c1')),
        overrides: [sleepTimerProvider('c1').overrideWith(() => sleepTimer)],
      );
      await tester.pump();

      final countdownText = tester.widget<Text>(find.text('14:32'));
      final context = tester.element(find.text('14:32'));
      final scheme = Theme.of(context).colorScheme;
      expect(countdownText.style?.color, scheme.primary);

      final moonIcon = tester.widget<Icon>(find.byIcon(Icons.bedtime));
      expect(moonIcon.color, scheme.primary);

      sleepTimer.state = sleepTimer.state.copyWith(
        isFading: true,
        remaining: const Duration(seconds: 20),
      );
      await tester.pump();

      final fadingText = tester.widget<Text>(find.text('Fading...'));
      expect(fadingText.style?.color, scheme.onErrorContainer);
    },
  );

  testStoryWidget(
    'SleepTimerSheet shows presets, End of Chapter with remaining time, custom slider, and starts timer',
    (tester) async {
      final sleepTimer = _FakeSleepTimer(const SleepTimerState());

      await pumpStoriesPage(
        tester,
        const Center(child: SleepTimerButton(chapterId: 'c1')),
        overrides: [
          sleepTimerProvider('c1').overrideWith(() => sleepTimer),
          chapterPlaybackProgressProvider('c1').overrideWithValue((
            position: const Duration(minutes: 7, seconds: 20),
            duration: const Duration(minutes: 20),
          )),
        ],
      );
      await tester.pump();

      await tester.tap(find.byType(SleepTimerButton));
      await tester.pumpAndSettle();

      expect(find.text('15m'), findsOneWidget);
      expect(find.text('30m'), findsOneWidget);
      expect(find.text('45m'), findsOneWidget);
      expect(find.text('60m'), findsOneWidget);
      expect(find.text('End of Chapter'), findsOneWidget);
      expect(find.text('12m 40s left'), findsOneWidget);
      expect(find.text('Gentle fade-out'), findsOneWidget);

      // Selected preset (30m by default) uses onPrimary text for crisp contrast
      final selectedChipText = tester.widget<Text>(find.text('30m'));
      final sheetContext = tester.element(find.text('30m'));
      expect(
        selectedChipText.style?.color,
        Theme.of(sheetContext).colorScheme.onPrimary,
      );

      await tester.tap(find.text('45m'));
      await tester.pump();
      await tester.tap(find.text('Start Timer'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));

      expect(sleepTimer.lastStartedMode, SleepTimerMode.preset);
      expect(sleepTimer.lastPresetMinutes, 45);
      expect(sleepTimer.lastGentleFadeOut, isTrue);
    },
  );

  testStoryWidget(
    'Active SleepTimerSheet supports +5 min, +10 min, and Cancel Timer',
    (tester) async {
      final sleepTimer = _FakeSleepTimer(
        const SleepTimerState(isActive: true, remaining: Duration(minutes: 15)),
      );

      await pumpStoriesPage(
        tester,
        const Center(child: SleepTimerButton(chapterId: 'c1')),
        overrides: [sleepTimerProvider('c1').overrideWith(() => sleepTimer)],
      );
      await tester.pump();

      await tester.tap(find.byType(SleepTimerButton));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('15:00'), findsWidgets);
      expect(find.text('+5 min'), findsOneWidget);
      expect(find.text('+10 min'), findsOneWidget);
      expect(find.text('Cancel Timer'), findsOneWidget);

      await tester.tap(find.text('+5 min'));
      await tester.pump();
      expect(sleepTimer.addedTimes, [const Duration(minutes: 5)]);

      await tester.tap(find.text('Cancel Timer'));
      await tester.pumpAndSettle();
      expect(sleepTimer.cancelCount, 1);
    },
  );

  testStoryWidget('Gentle fade-out toggle updates state when tapped', (
    tester,
  ) async {
    final sleepTimer = _FakeSleepTimer(const SleepTimerState());

    await pumpStoriesPage(
      tester,
      const Center(child: SleepTimerButton(chapterId: 'c1')),
      overrides: [sleepTimerProvider('c1').overrideWith(() => sleepTimer)],
    );
    await tester.pump();

    await tester.tap(find.byType(SleepTimerButton));
    await tester.pumpAndSettle();

    final switchFinder = find.byType(Switch);
    expect(switchFinder, findsOneWidget);
    expect(tester.widget<Switch>(switchFinder).value, isTrue);

    await tester.tap(switchFinder);
    await tester.pump();
    expect(tester.widget<Switch>(switchFinder).value, isFalse);

    await tester.tap(find.text('Start Timer'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    expect(sleepTimer.lastGentleFadeOut, isFalse);
  });
}
