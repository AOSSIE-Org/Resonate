import 'dart:async';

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
  Duration _storedDuration = Duration.zero;
  Duration _lastConfirmedPosition = Duration.zero;
  bool _isSeeking = false;
  Duration? _queuedSeekTarget;

  LyricController get lyricController => _lyricController;
  Duration get chapterDuration => state.chapterDuration > Duration.zero
      ? state.chapterDuration
      : _storedDuration;

  @override
  ChapterPlayerState build(String chapterId) {
    ref.onDispose(() {
      _queuedSeekTarget = null;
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
    // Keep the initial stored duration out of `state` here because
    // ChapterPlayPage calls initialize() inside initState() while the widget
    // tree is building; runtime updates arrive asynchronously via durationChanges.
    _storedDuration = duration > Duration.zero ? duration : Duration.zero;
    _lyricController.load(lyrics);

    final audio = ref.read(chapterAudioFactoryProvider)();
    _audio = audio;
    unawaited(audio.load(audioUrl));

    _subscriptions.addAll([
      audio.positionChanges.listen((position) {
        if (!ref.mounted || _isSeeking) return;
        _lastConfirmedPosition = position;
        state = state.copyWith(
          sliderProgress: position.inMilliseconds.toDouble(),
        );
        _lyricController.setPosition(position);
      }),
      audio.durationChanges.listen((duration) {
        if (!ref.mounted ||
            duration <= Duration.zero ||
            duration == state.chapterDuration) {
          return;
        }
        state = state.copyWith(chapterDuration: duration);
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

  void seek(Duration position) => _enqueueSeek(position);

  void skipBackward() => _skipBy(-_skipInterval);

  void skipForward() => _skipBy(_skipInterval);

  void _skipBy(Duration offset) {
    final currentMs = state.sliderProgress.isFinite
        ? state.sliderProgress.round()
        : 0;
    final currentPosition = Duration(
      milliseconds: currentMs < 0 ? 0 : currentMs,
    );
    var target = currentPosition + offset;
    final duration = chapterDuration;

    if (target < Duration.zero) {
      target = Duration.zero;
    } else if (duration > Duration.zero && target > duration) {
      // Only enforce the upper bound when a positive duration is known;
      // when stored/runtime duration is still zero, avoid clamping forward
      // skips back to zero or inventing a synthetic duration.
      target = duration;
    }

    _enqueueSeek(target);
  }

  void _enqueueSeek(Duration target) {
    if (!ref.mounted) return;
    state = state.copyWith(sliderProgress: target.inMilliseconds.toDouble());
    _lyricController.setPosition(target);

    final audio = _audio;
    if (audio == null) return;

    _queuedSeekTarget = target;
    if (_isSeeking) return;
    unawaited(_drainSeekQueue(audio));
  }

  Future<void> _drainSeekQueue(ChapterAudio audio) async {
    _isSeeking = true;
    try {
      while (ref.mounted && _queuedSeekTarget != null) {
        final nextTarget = _queuedSeekTarget!;
        _queuedSeekTarget = null;
        try {
          await audio.seek(nextTarget);
          if (!ref.mounted) return;
          _lastConfirmedPosition = nextTarget;
        } catch (_) {
          if (!ref.mounted) return;
          if (_queuedSeekTarget == null) {
            state = state.copyWith(
              sliderProgress: _lastConfirmedPosition.inMilliseconds.toDouble(),
            );
            _lyricController.setPosition(_lastConfirmedPosition);
          }
        }
        // Broadcast stream deliveries are asynchronous; drain already-queued
        // microtasks before releasing _isSeeking (native replies arriving in
        // later event-loop turns remain outside this guard).
        if (ref.mounted && _queuedSeekTarget == null) {
          await Future<void>.microtask(() {});
        }
      }
    } finally {
      _isSeeking = false;
    }
  }

  void onSliderChanged(double value) =>
      state = state.copyWith(sliderProgress: value);

  void onSliderChangeEnd(double value) {
    _enqueueSeek(Duration(milliseconds: value.toInt()));
  }
}
