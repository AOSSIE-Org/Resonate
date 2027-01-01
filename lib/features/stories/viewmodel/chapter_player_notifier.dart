import 'dart:async';
import 'dart:math';

import 'package:flutter_lyric/flutter_lyric.dart';
import 'package:resonate/features/stories/data/services/chapter_audio.dart';
import 'package:resonate/features/stories/model/chapter_player_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/chapter_player_notifier.g.dart';

@riverpod
class ChapterPlayer extends _$ChapterPlayer {
  static const _skipInterval = Duration(seconds: 10);

  ChapterAudio? _audio;
  final LyricController _lyricController = LyricController();
  final _subscriptions = <StreamSubscription<void>>[];
  Duration _chapterDuration = Duration.zero;
  int _skipsInFlight = 0;

  LyricController get lyricController => _lyricController;
  Duration get chapterDuration => _chapterDuration;

  @override
  ChapterPlayerState build(String chapterId) {
    ref.onDispose(() {
      for (final subscription in _subscriptions) {
        unawaited(subscription.cancel());
      }
      _subscriptions.clear();
      unawaited(_audio?.release());
      _lyricController.dispose();
    });
    return const ChapterPlayerState();
  }

  void initialize({
    required String audioUrl,
    required String lyrics,
    required Duration duration,
  }) {
    _chapterDuration = duration;
    _lyricController.load(lyrics);

    final audio = ref.read(chapterAudioFactoryProvider)();
    _audio = audio;
    unawaited(audio.load(audioUrl));

    _subscriptions.addAll([
      audio.positionChanges.listen((position) {
        // Until a skip lands the player still reports the old position, which
        // would undo the skip and swallow the next quick tap.
        if (!ref.mounted || _skipsInFlight > 0) return;
        state = state.copyWith(
          sliderProgress: position.inMilliseconds.toDouble(),
        );
        _lyricController.setPosition(position);
      }),
      audio.playingChanges.listen((isPlaying) {
        if (!ref.mounted) return;
        state = state.copyWith(isPlaying: isPlaying);
      }),
    ]);
  }

  void togglePlayPause() {
    if (state.isPlaying) {
      unawaited(_audio?.pause());
    } else {
      unawaited(_audio?.play());
    }
  }

  void seek(Duration position) => unawaited(_audio?.seek(position));

  void skipForward() => _skipBy(_skipInterval);

  void skipBackward() => _skipBy(-_skipInterval);

  void _skipBy(Duration offset) {
    final current = state.sliderProgress.toInt();
    var target = max(0, current + offset.inMilliseconds);
    // The stored duration can be missing or shorter than the audio itself.
    if (_chapterDuration > Duration.zero) {
      target = min(target, max(current, _chapterDuration.inMilliseconds));
    }

    final position = Duration(milliseconds: target);
    state = state.copyWith(sliderProgress: target.toDouble());
    _lyricController.setPosition(position);

    final seek = _audio?.seek(position);
    if (seek == null) return;
    _skipsInFlight++;
    unawaited(seek.whenComplete(() => _skipsInFlight--));
  }

  void onSliderChanged(double value) =>
      state = state.copyWith(sliderProgress: value);

  void onSliderChangeEnd(double value) {
    final position = Duration(milliseconds: value.toInt());
    _lyricController.setPosition(position);
    unawaited(_audio?.seek(position));
  }
}
