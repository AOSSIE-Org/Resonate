import 'dart:async';

import 'package:flutter_lyric/flutter_lyric.dart';
import 'package:resonate/features/stories/data/chapter_playback_progress.dart';
import 'package:resonate/features/stories/data/services/chapter_audio.dart';
import 'package:resonate/features/stories/model/chapter_player_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/chapter_player_notifier.g.dart';

@riverpod
class ChapterPlayer extends _$ChapterPlayer {
  ChapterAudio? _audio;
  final LyricController _lyricController = LyricController();
  final _subscriptions = <StreamSubscription<void>>[];
  Duration _chapterDuration = Duration.zero;
  int _seekGeneration = 0;
  bool _isSeeking = false;
  bool _isScrubbing = false;

  LyricController get lyricController => _lyricController;
  Duration get chapterDuration => _chapterDuration;
  ChapterAudio? get audio => _audio;
  Duration get currentPosition =>
      Duration(milliseconds: state.sliderProgress.toInt());

  @override
  ChapterPlayerState build(String chapterId) {
    ref.onDispose(() {
      for (final subscription in _subscriptions) {
        unawaited(subscription.cancel());
      }
      _subscriptions.clear();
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
    ref
        .read(chapterPlaybackProgressProvider(chapterId).notifier)
        .setDuration(duration);
    _lyricController.load(lyrics);

    final audio = ref.watch(chapterAudioForChapterProvider(chapterId));
    _audio = audio;
    unawaited(audio.load(audioUrl));

    _subscriptions.addAll([
      audio.positionChanges.listen((position) {
        if (!ref.mounted || _isSeeking || _isScrubbing) return;
        state = state.copyWith(
          sliderProgress: position.inMilliseconds.toDouble(),
        );
        ref
            .read(chapterPlaybackProgressProvider(chapterId).notifier)
            .setPosition(position);
        _lyricController.setPosition(position);
      }),
      audio.playingChanges.listen((isPlaying) {
        if (!ref.mounted) return;
        state = state.copyWith(isPlaying: isPlaying);
      }),
      audio.durationChanges.listen((duration) {
        if (duration == null || !ref.mounted) return;
        if (_chapterDuration != duration) {
          _chapterDuration = duration;
          ref
              .read(chapterPlaybackProgressProvider(chapterId).notifier)
              .setDuration(duration);
        }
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

  void seek(Duration position) => _seekTo(position);

  void seekBackward([Duration offset = const Duration(seconds: 15)]) {
    final target = currentPosition - offset;
    final clamped = target < Duration.zero ? Duration.zero : target;
    _seekTo(clamped);
  }

  void seekForward([Duration offset = const Duration(seconds: 15)]) {
    final target = currentPosition + offset;
    final clamped =
        _chapterDuration > Duration.zero && target > _chapterDuration
        ? _chapterDuration
        : target;
    _seekTo(clamped);
  }

  void _seekTo(Duration position) {
    final generation = ++_seekGeneration;
    _isSeeking = true;
    state = state.copyWith(sliderProgress: position.inMilliseconds.toDouble());
    ref
        .read(chapterPlaybackProgressProvider(chapterId).notifier)
        .setPosition(position);
    _lyricController.setPosition(position);
    unawaited(_performSeek(position, generation));
  }

  Future<void> _performSeek(Duration position, int generation) async {
    try {
      await _audio?.seek(position);
    } finally {
      if (ref.mounted && _seekGeneration == generation) {
        _isSeeking = false;
      }
    }
  }

  void onSliderChanged(double value) {
    _isScrubbing = true;
    state = state.copyWith(sliderProgress: value);
  }

  void onSliderChangeEnd(double value) {
    _isScrubbing = false;
    _seekTo(Duration(milliseconds: value.toInt()));
  }
}
