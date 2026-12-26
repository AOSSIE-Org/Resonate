import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/chapter_audio.g.dart';

// Wraps the audio SDK so the chapter view model can drive playback without importing audioplayers
class ChapterAudio {
  ChapterAudio(this._player);

  final AudioPlayer _player;

  Stream<Duration> get positionChanges => _player.onPositionChanged;

  Stream<bool> get playingChanges =>
      _player.onPlayerStateChanged.map((s) => s == PlayerState.playing);

  Stream<Duration?> get durationChanges =>
      _player.onDurationChanged.map((d) => d.inMilliseconds > 0 ? d : null);

  Future<void> load(String url) => _player.setSourceUrl(url);

  Future<void> play() => _player.resume();

  Future<void> pause() => _player.pause();

  Future<void> seek(Duration position) => _player.seek(position);

  Future<void> release() => _player.release();

  double get currentVolume => _player.volume;

  Future<void> setVolume(double volume) =>
      _player.setVolume(volume.clamp(0.0, 1.0));
}

typedef ChapterAudioFactory = ChapterAudio Function();

@Riverpod(keepAlive: true)
ChapterAudioFactory chapterAudioFactory(Ref ref) =>
    () => ChapterAudio(AudioPlayer()..setReleaseMode(ReleaseMode.stop));

@riverpod
ChapterAudio chapterAudioForChapter(Ref ref, String chapterId) {
  final audio = ref.read(chapterAudioFactoryProvider)();
  ref.onDispose(() => unawaited(audio.release()));
  return audio;
}
