import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/chapter_playback_progress.g.dart';

typedef ChapterPlaybackSnapshot = ({Duration position, Duration duration});

@riverpod
class ChapterPlaybackProgress extends _$ChapterPlaybackProgress {
  @override
  ChapterPlaybackSnapshot build(String chapterId) =>
      (position: Duration.zero, duration: Duration.zero);

  void setDuration(Duration duration) {
    if (state.duration == duration) return;
    state = (position: state.position, duration: duration);
  }

  void setPosition(Duration position) {
    if (state.position == position) return;
    state = (position: position, duration: state.duration);
  }
}
