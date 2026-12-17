import 'package:resonate/features/auth/data/current_user.dart';
import 'package:resonate/features/stories/data/repositories/recorded_chapters_repository.dart';
import 'package:resonate/features/stories/data/repositories/stories_repository.dart';
import 'package:resonate/features/stories/model/chapter.dart';
import 'package:resonate/features/stories/model/story_tags.dart';
import 'package:resonate/features/stories/data/category_stories.dart';
import 'package:resonate/features/stories/data/explore_stories.dart';
import 'package:resonate/utils/enums/story_category.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/create_story_notifier.g.dart';

@Riverpod(keepAlive: true) // kept alive as was dying mid upload
class CreateStory extends _$CreateStory {
  @override
  void build() {}

  Future<Chapter> buildChapter({
    required String title,
    required String description,
    required String coverImgPath,
    required String audioFilePath,
    required String lyricsFilePath,
    String storyId = '',
  }) => ref
      .read(storiesRepositoryProvider)
      .buildChapterFromFiles(
        storyId: storyId,
        title: title,
        description: description,
        coverImgPath: coverImgPath,
        audioFilePath: audioFilePath,
        lyricsFilePath: lyricsFilePath,
      );

  Future<Chapter> buildRecordedChapter({
    required String chapterId,
    required String storyId,
    required String title,
    required String description,
    required String coverImgPath,
    required String audioFilePath,
    required String lyrics,
  }) => ref
      .read(storiesRepositoryProvider)
      .buildRecordedChapter(
        chapterId: chapterId,
        storyId: storyId,
        title: title,
        description: description,
        coverImgPath: coverImgPath,
        audioFilePath: audioFilePath,
        lyrics: lyrics,
      );

  Future<void> updateRecordedChapter({
    required String chapterId,
    required String title,
    required String description,
    required String transcript,
  }) => ref
      .read(recordedChaptersRepositoryProvider)
      .updateDetails(
        id: chapterId,
        title: title,
        description: description,
        transcript: transcript,
      );

  Future<void> createStory({
    required String title,
    required String description,
    required StoryCategory category,
    required String coverImgRef,
    required int storyPlayDuration,
    required List<Chapter> chapters,
    List<String> tags = const [],
  }) async {
    await ref
        .read(storiesRepositoryProvider)
        .createStory(
          user: ref.read(requireUserProvider),
          title: title,
          description: description,
          category: category,
          coverImgRef: coverImgRef,
          storyPlayDuration: storyPlayDuration,
          chapters: chapters,
          tags: normalizeStoryTags(tags),
        );
    ref.invalidate(exploreStoriesProvider);
    ref.invalidate(categoryStoriesProvider(category));
  }

  Future<void> addChaptersToStory(
    List<Chapter> chapters,
    String storyId,
  ) async {
    await ref
        .read(storiesRepositoryProvider)
        .addChaptersToStory(chapters, storyId);
    ref.invalidate(exploreStoriesProvider);
  }
}
