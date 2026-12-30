import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_lyric/flutter_lyric.dart';
import 'package:resonate/features/stories/data/services/chapter_audio.dart';
import 'package:resonate/features/stories/model/chapter.dart';
import 'package:resonate/features/stories/model/chapter_player_state.dart';
import 'package:resonate/features/stories/view/pages/chapter_play_page.dart';
import 'package:resonate/features/stories/viewmodel/chapter_player_notifier.dart';

import 'stories_test_helpers.dart';

class _StubChapterPlayer extends ChapterPlayer {
  _StubChapterPlayer(this._state);

  final ChapterPlayerState _state;

  ({String audioUrl, String lyrics, Duration duration})? initializedWith;
  int toggleCount = 0;
  int skipBackwardCount = 0;
  int skipForwardCount = 0;
  final List<Duration> seeks = [];
  final List<double> sliderChanges = [];

  @override
  ChapterPlayerState build(String chapterId) => _state;

  @override
  void initialize({
    required String audioUrl,
    required String lyrics,
    required Duration duration,
  }) {
    initializedWith = (audioUrl: audioUrl, lyrics: lyrics, duration: duration);
    lyricController.load(lyrics);
  }

  // The real notifier stores this during initialize; the slider's max reads
  // from it, and a zero max makes any progress value out of range.
  @override
  Duration get chapterDuration => initializedWith?.duration ?? Duration.zero;

  @override
  void togglePlayPause() => toggleCount++;

  @override
  void skipBackward() => skipBackwardCount++;

  @override
  void skipForward() => skipForwardCount++;

  @override
  void seek(Duration position) => seeks.add(position);

  @override
  void onSliderChanged(double value) => sliderChanges.add(value);
}

class _FakeChapterAudio implements ChapterAudio {
  final _position = StreamController<Duration>.broadcast();
  final _duration = StreamController<Duration>.broadcast();
  final _playing = StreamController<bool>.broadcast();

  @override
  Stream<Duration> get positionChanges => _position.stream;

  @override
  Stream<Duration> get durationChanges => _duration.stream;

  @override
  Stream<bool> get playingChanges => _playing.stream;

  @override
  Future<void> load(String url) async {}

  @override
  Future<void> play() async {}

  @override
  Future<void> pause() async {}

  @override
  Future<void> seek(Duration position) async {}

  @override
  Future<void> release() async {}

  void emitDuration(Duration duration) => _duration.add(duration);

  void dispose() {
    _position.close();
    _duration.close();
    _playing.close();
  }
}

Chapter buildChapter({
  String id = 'c1',
  String title = 'Chapter One',
  String description = 'How it begins',
  String lyrics = '',
  int playDuration = 65000,
}) => Chapter(
  chapterId: id,
  title: title,
  coverImageUrl: 'https://example.com/cover.jpg',
  description: description,
  lyrics: lyrics,
  audioFileUrl: 'https://example.com/audio.mp3',
  playDuration: playDuration,
  tintColor: const Color(0xff336699),
);

const _lrc = '[00:01.00]first line\n[00:05.00]second line';

void main() {
  late _StubChapterPlayer player;

  Future<void> pumpPlayPage(
    WidgetTester tester, {
    Chapter? chapter,
    ChapterPlayerState state = const ChapterPlayerState(),
  }) async {
    final target = chapter ?? buildChapter();
    player = _StubChapterPlayer(state);
    await pumpStoriesPage(
      tester,
      ChapterPlayPage(chapter: target),
      overrides: [
        chapterPlayerProvider(target.chapterId).overrideWith(() => player),
      ],
    );
    await tester.pumpAndSettle();
  }

  group('opening a chapter', () {
    testStoryWidget('hands the audio and lyrics to the player', (tester) async {
      await pumpPlayPage(
        tester,
        chapter: buildChapter(lyrics: _lrc, playDuration: 65000),
      );

      expect(player.initializedWith?.audioUrl, 'https://example.com/audio.mp3');
      expect(player.initializedWith?.lyrics, _lrc);
      expect(
        player.initializedWith?.duration,
        const Duration(milliseconds: 65000),
      );
    });

    testStoryWidget('shows the chapter title and description', (tester) async {
      await pumpPlayPage(
        tester,
        chapter: buildChapter(
          title: 'A Loud Night',
          description: 'What happened next',
        ),
      );

      expect(find.text('A Loud Night'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('What happened next'), findsOneWidget);
    });
  });

  group('lyrics', () {
    // A recorded chapter whose transcription failed has none; the panel must
    // say so rather than render an empty scroller.
    testStoryWidget('say so when the chapter has none', (tester) async {
      await pumpPlayPage(tester, chapter: buildChapter(lyrics: ''));

      expect(find.text('No lyrics'), findsOneWidget);
      expect(find.byType(LyricView), findsNothing);
    });

    testStoryWidget('whitespace-only lyrics count as none', (tester) async {
      await pumpPlayPage(tester, chapter: buildChapter(lyrics: '   \n  '));

      expect(find.text('No lyrics'), findsOneWidget);
    });

    testStoryWidget('render a lyric view when the chapter has them', (
      tester,
    ) async {
      await pumpPlayPage(tester, chapter: buildChapter(lyrics: _lrc));

      expect(find.byType(LyricView), findsOneWidget);
      expect(find.text('No lyrics'), findsNothing);
    });
  });

  group('the player controls', () {
    // The header renders a collapsed and an expanded control, so each icon
    // legitimately appears twice.
    testStoryWidget('start on the play icon', (tester) async {
      await pumpPlayPage(tester);

      expect(find.byIcon(Icons.play_arrow), findsWidgets);
      expect(find.byIcon(Icons.pause), findsNothing);
    });

    testStoryWidget('show pause while the chapter is playing', (tester) async {
      await pumpPlayPage(
        tester,
        state: const ChapterPlayerState(isPlaying: true),
      );

      expect(find.byIcon(Icons.pause), findsWidgets);
    });

    testStoryWidget('tapping play asks the player to toggle', (tester) async {
      await pumpPlayPage(tester);

      await tester.tap(find.byIcon(Icons.play_arrow).first);
      await tester.pumpAndSettle();

      expect(player.toggleCount, 1);
    });

    testStoryWidget('offer a seek slider across the chapter', (tester) async {
      await pumpPlayPage(tester, chapter: buildChapter(playDuration: 65000));

      expect(find.byType(Slider), findsOneWidget);
      final slider = tester.widget<Slider>(find.byType(Slider));
      expect(slider.value, 0.0);
    });

    testStoryWidget('reflect progress already made', (tester) async {
      await pumpPlayPage(
        tester,
        state: const ChapterPlayerState(sliderProgress: 30000),
      );

      expect(tester.widget<Slider>(find.byType(Slider)).value, 30000);
    });

    testStoryWidget('survive a position past the stored duration', (
      tester,
    ) async {
      await pumpPlayPage(
        tester,
        chapter: buildChapter(playDuration: 65000),
        state: const ChapterPlayerState(sliderProgress: 99000),
      );

      expect(tester.takeException(), isNull);
      final slider = tester.widget<Slider>(find.byType(Slider));
      expect(slider.value, slider.max);
    });

    testStoryWidget(
      'renders skip backward and forward controls centered around play',
      (tester) async {
        await pumpPlayPage(tester);

        final backFinder = find.byTooltip('Skip backward 10 seconds');
        final forwardFinder = find.byTooltip('Skip forward 10 seconds');
        final playFinder = find.byIcon(Icons.play_arrow).first;

        expect(backFinder, findsOneWidget);
        expect(forwardFinder, findsOneWidget);
        expect(find.byIcon(Icons.replay_10), findsOneWidget);
        expect(find.byIcon(Icons.forward_10), findsOneWidget);

        final backX = tester.getCenter(backFinder).dx;
        final playX = tester.getCenter(playFinder).dx;
        final forwardX = tester.getCenter(forwardFinder).dx;
        expect(backX, lessThan(playX));
        expect(playX, lessThan(forwardX));
      },
    );

    testStoryWidget(
      'tapping skip backward and skip forward invokes notifier methods',
      (tester) async {
        await pumpPlayPage(tester);

        await tester.tap(find.byIcon(Icons.replay_10));
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.forward_10));
        await tester.pumpAndSettle();

        expect(player.skipBackwardCount, 1);
        expect(player.skipForwardCount, 1);
      },
    );

    testStoryWidget(
      'hides and disables expanded skip controls when header is collapsed',
      (tester) async {
        await pumpPlayPage(
          tester,
          chapter: buildChapter(
            description: List.filled(
              25,
              'Chapter description line.',
            ).join('\n'),
          ),
        );

        await tester.drag(find.byType(CustomScrollView), const Offset(0, -350));
        await tester.pumpAndSettle();

        final backButton = tester.widget<IconButton>(
          find.ancestor(
            of: find.byIcon(Icons.replay_10),
            matching: find.byType(IconButton),
          ),
        );
        final forwardButton = tester.widget<IconButton>(
          find.ancestor(
            of: find.byIcon(Icons.forward_10),
            matching: find.byType(IconButton),
          ),
        );
        expect(backButton.onPressed, isNull);
        expect(forwardButton.onPressed, isNull);

        await tester.tap(find.byIcon(Icons.replay_10), warnIfMissed: false);
        await tester.tap(find.byIcon(Icons.forward_10), warnIfMissed: false);
        await tester.pumpAndSettle();

        expect(player.skipBackwardCount, 0);
        expect(player.skipForwardCount, 0);

        // Collapsed play/pause button remains active.
        await tester.tap(find.byIcon(Icons.play_arrow).last);
        await tester.pumpAndSettle();
        expect(player.toggleCount, 1);
      },
    );

    testStoryWidget('survive a chapter with no stored duration', (
      tester,
    ) async {
      await pumpPlayPage(
        tester,
        chapter: buildChapter(playDuration: 0),
        state: const ChapterPlayerState(sliderProgress: 12000),
      );

      expect(tester.takeException(), isNull);
      final slider = tester.widget<Slider>(find.byType(Slider));
      expect(slider.value, slider.max);
    });

    testStoryWidget(
      'updates slider max and total duration label when duration arrives while paused with zero stored duration',
      (tester) async {
        final fakeAudio = _FakeChapterAudio();
        addTearDown(fakeAudio.dispose);

        await pumpStoriesPage(
          tester,
          ChapterPlayPage(chapter: buildChapter(playDuration: 0)),
          overrides: [
            chapterAudioFactoryProvider.overrideWithValue(() => fakeAudio),
          ],
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(tester.widget<Slider>(find.byType(Slider)).max, 1000.0);
        expect(find.text('0:00 min'), findsNWidgets(2));

        // Emit only duration while paused (no position or play events).
        fakeAudio.emitDuration(const Duration(seconds: 30));
        await tester.pumpAndSettle();

        expect(tester.widget<Slider>(find.byType(Slider)).max, 30000.0);
        expect(find.text('0:30 min'), findsOneWidget);
      },
    );

    testStoryWidget(
      'overrides positive stored duration in slider max and label when runtime duration arrives while paused',
      (tester) async {
        final fakeAudio = _FakeChapterAudio();
        addTearDown(fakeAudio.dispose);

        await pumpStoriesPage(
          tester,
          ChapterPlayPage(chapter: buildChapter(playDuration: 65000)),
          overrides: [
            chapterAudioFactoryProvider.overrideWithValue(() => fakeAudio),
          ],
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(tester.widget<Slider>(find.byType(Slider)).max, 65000.0);
        expect(find.text('1:05 min'), findsOneWidget);

        // Runtime duration replaces positive stored duration cleanly; zero is ignored.
        fakeAudio.emitDuration(const Duration(seconds: 45));
        await tester.pumpAndSettle();
        expect(tester.widget<Slider>(find.byType(Slider)).max, 45000.0);
        expect(find.text('0:45 min'), findsOneWidget);

        fakeAudio.emitDuration(Duration.zero);
        await tester.pumpAndSettle();
        expect(tester.widget<Slider>(find.byType(Slider)).max, 45000.0);
        expect(find.text('0:45 min'), findsOneWidget);
      },
    );
  });
}
