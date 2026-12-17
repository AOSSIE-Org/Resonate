import 'package:resonate/features/stories/data/services/chapter_audio.dart';
import 'package:resonate/features/stories/viewmodel/chapter_player_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/chapter_audio_access.g.dart';

/// Provider that gives direct access to the ChapterAudio for a chapter.
/// This lives in the data layer so viewmodels can access audio without
/// importing each other.
@riverpod
ChapterAudio? chapterAudioForChapter(Ref ref, String chapterId) {
  // The chapterPlayerProvider creates the audio via the factory.
  // We read it from there to get the same instance.
  final player = ref.watch(chapterPlayerProvider(chapterId).notifier);
  return player.audio;
}

/// Provider for the chapter duration.
/// This lives in the data layer so viewmodels can access it without
/// importing view models from other screens.
@riverpod
Duration chapterDuration(Ref ref, String chapterId) {
  final player = ref.watch(chapterPlayerProvider(chapterId).notifier);
  return player.chapterDuration;
}

/// Provider for the current playback position.
@riverpod
Duration chapterCurrentPosition(Ref ref, String chapterId) {
  final player = ref.watch(chapterPlayerProvider(chapterId).notifier);
  return player.currentPosition;
}
