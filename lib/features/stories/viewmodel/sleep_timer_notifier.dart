import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:resonate/features/stories/data/chapter_playback_progress.dart';
import 'package:resonate/features/stories/data/services/chapter_audio.dart';
import 'package:resonate/features/stories/model/sleep_timer_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/sleep_timer_notifier.g.dart';

/// Exposes the remaining playback duration for [chapterId] to the view layer
/// without requiring views to import `data/` providers directly.
@riverpod
Duration chapterRemainingDuration(Ref ref, String chapterId) {
  final snapshot = ref.watch(chapterPlaybackProgressProvider(chapterId));
  return snapshot.duration > snapshot.position
      ? snapshot.duration - snapshot.position
      : Duration.zero;
}

const int kSleepTimerFadeSeconds = 60;
const Duration _kFadeWindow = Duration(seconds: kSleepTimerFadeSeconds);
const Duration _kFadeTick = Duration(milliseconds: 100);

@riverpod
class SleepTimer extends _$SleepTimer {
  Timer? _countdownTimer;
  Timer? _fadeTimer;
  DateTime? _endTime;
  double _originalVolume = 1.0;
  bool _isDisposed = false;
  StreamSubscription<Duration>? _positionSubscription;
  ChapterAudio? _audio;
  String _chapterId = '';

  @visibleForTesting
  DateTime Function() nowProvider = DateTime.now;

  @override
  SleepTimerState build(String chapterId) {
    _chapterId = chapterId;
    ref.onDispose(_dispose);
    _listenToPositionChanges(chapterId);
    return const SleepTimerState();
  }

  ChapterAudio? _resolveAudio() {
    if (_audio != null) return _audio;
    if (_isDisposed) return null;
    _audio = ref.read(chapterAudioForChapterProvider(_chapterId));
    return _audio;
  }

  void _listenToPositionChanges(String chapterId) {
    final audio = _resolveAudio();
    if (audio == null) return;
    _positionSubscription = audio.positionChanges.listen((position) {
      if (_isDisposed || !state.isActive || state.isFading) return;
      if (state.endOfChapter) {
        final duration = ref
            .read(chapterPlaybackProgressProvider(chapterId))
            .duration;
        final remaining = duration > position
            ? duration - position
            : Duration.zero;
        if (remaining != state.remaining) {
          state = state.copyWith(remaining: remaining);
          if (remaining <= _kFadeWindow && state.gentleFadeOut) {
            unawaited(_startFadeOut(remaining));
          } else if (remaining <= Duration.zero && !state.gentleFadeOut) {
            unawaited(_pauseAndComplete());
          }
        }
      }
    });
  }

  void _dispose() {
    _isDisposed = true;
    _positionSubscription?.cancel();
    _positionSubscription = null;
    _countdownTimer?.cancel();
    _countdownTimer = null;
    _fadeTimer?.cancel();
    _fadeTimer = null;
    final audio = _audio;
    if (audio != null) {
      unawaited(_restoreVolumeFor(audio));
    }
  }

  Future<void> _restoreVolumeFor(ChapterAudio audio) async {
    try {
      await audio.setVolume(_originalVolume);
    } catch (e, stackTrace) {
      log(
        'Failed to restore playback volume',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _restoreVolume() async {
    final audio = _resolveAudio();
    if (audio != null) {
      await _restoreVolumeFor(audio);
    }
  }

  /// Starts the sleep timer for [duration], or until chapter end when
  /// [endOfChapter] is true.
  Future<void> start(
    Duration duration, {
    bool endOfChapter = false,
    bool gentleFadeOut = true,
  }) async {
    if (_isDisposed) return;

    if (state.isFading) {
      _cancelTimers();
      await _restoreVolume();
    } else {
      _cancelTimers();
    }

    Duration initialRemaining;
    if (endOfChapter) {
      final snapshot = ref.read(chapterPlaybackProgressProvider(_chapterId));
      final position = snapshot.position;
      final chapterDuration = snapshot.duration;
      initialRemaining = chapterDuration > position
          ? chapterDuration - position
          : Duration.zero;
    } else {
      initialRemaining = duration;
    }

    // Capture current volume before starting
    final audio = _resolveAudio();
    if (audio != null) {
      _originalVolume = audio.currentVolume;
    }

    state = state.copyWith(
      isActive: true,
      remaining: initialRemaining,
      endOfChapter: endOfChapter,
      gentleFadeOut: gentleFadeOut,
      isFading: false,
    );

    if (initialRemaining <= Duration.zero) {
      await _pauseAndComplete();
      return;
    }

    if (gentleFadeOut && initialRemaining <= _kFadeWindow) {
      unawaited(_startFadeOut(initialRemaining));
    }

    if (!endOfChapter) {
      _endTime = nowProvider().add(initialRemaining);
      _startCountdown();
    }
  }

  /// Extends the active timer by [extra] duration, cancelling any active fade.
  Future<void> addTime(Duration extra) async {
    if (_isDisposed || !state.isActive || extra <= Duration.zero) return;

    if (state.isFading) {
      _fadeTimer?.cancel();
      _fadeTimer = null;
      await _restoreVolume();
    }

    final now = nowProvider();
    final currentRemaining = _endTime != null
        ? (_endTime!.isAfter(now) ? _endTime!.difference(now) : Duration.zero)
        : state.remaining;
    final updatedRemaining = currentRemaining + extra;
    _endTime = now.add(updatedRemaining);

    state = state.copyWith(
      remaining: updatedRemaining,
      endOfChapter: false,
      isFading: false,
    );

    if (_countdownTimer == null || !_countdownTimer!.isActive) {
      _startCountdown();
    }
  }

  void _startCountdown() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isDisposed || !state.isActive) {
        timer.cancel();
        return;
      }

      final endTime = _endTime;
      if (endTime == null) {
        timer.cancel();
        return;
      }

      final diff = endTime.difference(nowProvider());
      final newRemaining = diff > Duration.zero ? diff : Duration.zero;
      if (newRemaining <= Duration.zero) {
        timer.cancel();
        state = state.copyWith(remaining: Duration.zero);
        if (!state.isFading) {
          unawaited(_pauseAndComplete());
        }
      } else {
        state = state.copyWith(remaining: newRemaining);
        if (state.gentleFadeOut &&
            newRemaining <= _kFadeWindow &&
            !state.isFading) {
          unawaited(_startFadeOut(newRemaining));
        }
      }
    });
  }

  Future<void> _pauseAndComplete() async {
    try {
      final audio = _resolveAudio();
      if (audio != null) {
        await audio.pause();
        await audio.setVolume(_originalVolume);
      }
    } finally {
      _onFadeComplete();
    }
  }

  Future<void> _startFadeOut([Duration fadeDuration = _kFadeWindow]) async {
    if (_isDisposed || _fadeTimer != null || state.isFading) return;

    final effectiveFade = fadeDuration < _kFadeWindow
        ? fadeDuration
        : _kFadeWindow;
    if (effectiveFade <= Duration.zero) {
      await _pauseAndComplete();
      return;
    }

    state = state.copyWith(isFading: true);

    try {
      final audio = _resolveAudio();
      if (audio == null) {
        _onFadeComplete();
        return;
      }

      _originalVolume = audio.currentVolume;

      final steps = (effectiveFade.inMilliseconds / _kFadeTick.inMilliseconds)
          .ceil();
      var currentStep = 0;

      _fadeTimer?.cancel();
      _fadeTimer = Timer.periodic(_kFadeTick, (timer) async {
        if (_isDisposed) {
          timer.cancel();
          return;
        }

        currentStep++;
        final progress = (currentStep / steps).clamp(0.0, 1.0);
        final volume = (_originalVolume * (1.0 - progress)).clamp(0.0, 1.0);

        await audio.setVolume(volume);

        if (currentStep >= steps) {
          timer.cancel();
          await audio.setVolume(0.0);
          await audio.pause();
          await audio.setVolume(_originalVolume);
          _onFadeComplete();
        }
      });
    } catch (e, stackTrace) {
      log('Sleep timer fade-out failed', error: e, stackTrace: stackTrace);
      _onFadeComplete();
    }
  }

  void _onFadeComplete() {
    _fadeTimer?.cancel();
    _fadeTimer = null;
    _countdownTimer?.cancel();
    _countdownTimer = null;
    _endTime = null;

    state = state.copyWith(
      isActive: false,
      remaining: Duration.zero,
      isFading: false,
    );
  }

  /// Cancels the sleep timer and restores volume.
  Future<void> cancel() async {
    _cancelTimers();
    await _restoreVolume();

    state = state.copyWith(
      isActive: false,
      remaining: Duration.zero,
      isFading: false,
    );
  }

  void _cancelTimers() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
    _fadeTimer?.cancel();
    _fadeTimer = null;
    _endTime = null;
  }
}
