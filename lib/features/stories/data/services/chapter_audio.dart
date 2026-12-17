import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/chapter_audio.g.dart';

// Wraps the audio SDK so the chapter view model can drive playback without importing audioplayers
class ChapterAudio {
  ChapterAudio(this._player);

  final AudioPlayer _player;
  Future<void>? _loadFuture;
  HttpClient? _httpClient;
  bool _released = false;

  Stream<Duration> get positionChanges => _player.onPositionChanged;

  Stream<bool> get playingChanges =>
      _player.onPlayerStateChanged.map((s) => s == PlayerState.playing);

  Stream<Duration?> get durationChanges =>
      _player.onDurationChanged.map((d) => d.inMilliseconds > 0 ? d : null);

  Future<void> load(String url) {
    final future = _loadInternal(url);
    _loadFuture = future;
    return future;
  }

  Future<void> _loadInternal(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
      await _player.setSourceDeviceFile(url);
      return;
    }

    try {
      final cacheFile = await _cacheRemoteAudio(uri);
      if (_released) return;
      if (cacheFile != null) {
        await _player.setSourceDeviceFile(cacheFile.path);
        return;
      }
    } catch (_) {
      if (_released) return;
    }

    if (!_released) {
      await _player.setSourceUrl(url);
    }
  }

  Future<File?> _cacheRemoteAudio(Uri uri) async {
    final fileName = 'resonate_chapter_${_stableHash(uri.toString())}.audio';
    final target = File('${Directory.systemTemp.path}/$fileName');
    if (await target.exists() && await target.length() > 0) {
      return target;
    }

    final part = File('${target.path}.part');
    final client = HttpClient();
    _httpClient = client;
    try {
      final request = await client.getUrl(uri);
      final response = await request.close();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        await response.drain<void>();
        return null;
      }

      final sink = part.openWrite();
      try {
        await for (final chunk in response) {
          if (_released) {
            await sink.close();
            if (await part.exists()) await part.delete();
            return null;
          }
          sink.add(chunk);
        }
        await sink.flush();
      } finally {
        await sink.close();
      }

      if (_released || await part.length() == 0) {
        if (await part.exists()) await part.delete();
        return null;
      }

      return await part.rename(target.path);
    } finally {
      client.close(force: true);
      if (identical(_httpClient, client)) {
        _httpClient = null;
      }
    }
  }

  static String _stableHash(String input) {
    var hash = 0x811c9dc5;
    for (var i = 0; i < input.length; i++) {
      hash ^= input.codeUnitAt(i);
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }

  Future<void> play() async {
    await _loadFuture;
    if (_released) return;
    await _player.resume();
  }

  Future<void> pause() => _player.pause();

  Future<void> seek(Duration position) async {
    await _loadFuture;
    if (_released) return;
    await _player.seek(position);
  }

  Future<void> release() async {
    _released = true;
    _httpClient?.close(force: true);
    _httpClient = null;
    await _player.release();
  }

  double get currentVolume => _player.volume;

  Future<void> setVolume(double volume) =>
      _player.setVolume(volume.clamp(0.0, 1.0));
}

typedef ChapterAudioFactory = ChapterAudio Function();

@Riverpod(keepAlive: true)
ChapterAudioFactory chapterAudioFactory(Ref ref) =>
    () => ChapterAudio(AudioPlayer()..setReleaseMode(ReleaseMode.stop));
