import 'dart:convert';
import 'package:resonate/utils/dev_log.dart';
import 'dart:io' as io;

import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart';
import 'package:audio_metadata_reader/audio_metadata_reader.dart' hide Chapter;
import 'package:flutter/material.dart' hide Row;
import 'package:meilisearch/meilisearch.dart';
import 'package:resonate/core/providers/appwrite_providers.dart';
import 'package:resonate/features/auth/model/auth_user.dart';
import 'package:resonate/features/stories/model/story.dart';
import 'package:resonate/features/stories/model/chapter.dart';
import 'package:resonate/features/stories/model/live_chapter_attendees_model.dart';
import 'package:resonate/features/stories/model/live_chapter_model.dart';
import 'package:resonate/features/stories/model/stories_failure.dart';
import 'package:resonate/features/shell/model/notification.dart';
import 'package:resonate/utils/enums/notification_type.dart';
import 'package:resonate/features/stories/model/story_detail_state.dart';
import 'package:resonate/features/stories/model/story_tags.dart';
import 'package:resonate/features/stories/model/story_search_state.dart';
import 'package:resonate/shared/model/resonate_user.dart';
import 'package:resonate/utils/constants.dart';
import 'package:resonate/utils/enums/story_category.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/stories_repository.g.dart';

@Riverpod(keepAlive: true)
StoriesRepository storiesRepository(Ref ref) => StoriesRepository(
  tables: ref.watch(appwriteTablesProvider),
  storage: ref.watch(appwriteStorageProvider),
  functions: ref.watch(appwriteFunctionsProvider),
  meili: isUsingMeilisearch
      ? MeiliSearchClient(meilisearchEndpoint, meilisearchApiKey)
      : null,
);

class StoriesRepository {
  StoriesRepository({
    required TablesDB tables,
    required Storage storage,
    required Functions functions,
    MeiliSearchClient? meili,
  }) : _tables = tables,
       _storage = storage,
       _functions = functions,
       _meili = meili;

  final TablesDB _tables;
  final Storage _storage;
  final Functions _functions;
  final MeiliSearchClient? _meili;

  // Highlighted on the Meilisearch path, tags are searchable there by default.
  static const _storyHighlights = [
    'title',
    'creatorName',
    'description',
    'tags',
  ];

  static const _pageSize = 100;

  MeiliSearchIndex? get _storyIndex => _meili?.index('stories');
  MeiliSearchIndex? get _userIndex => _meili?.index('users');

  // Loaders

  Future<List<Story>> fetchRecommendedStories(String currentUid) async {
    try {
      final result = await _tables.listRows(
        databaseId: databaseId,
        tableId: storyTableId,
        // Newest first. Without an order Appwrite returns the oldest rows,
        // so a story published today never made it into the first 10.
        queries: [Query.orderDesc(r'$createdAt'), Query.limit(10)],
      );
      return Story.fromRows(result.rows, currentUid: currentUid);
    } on AppwriteException catch (e) {
      log('Failed to fetch recommended stories: ${e.message}');
      return [];
    }
  }

  Future<List<Story>> fetchStoriesByCategory(
    StoryCategory category,
    String currentUid,
  ) async {
    try {
      final result = await _tables.listRows(
        databaseId: databaseId,
        tableId: storyTableId,
        queries: [
          Query.equal('category', category.name),
          Query.orderDesc(r'$createdAt'),
          Query.limit(15),
        ],
      );
      return Story.fromRows(result.rows, currentUid: currentUid);
    } on AppwriteException catch (e) {
      log(
        'Failed to fetch stories for category ${category.name}: ${e.message}',
      );
      return [];
    }
  }

  Future<List<Story>> fetchCreatedStories(
    String creatorId, {
    String? viewerUid,
  }) async {
    try {
      final result = await _tables.listRows(
        databaseId: databaseId,
        tableId: storyTableId,
        queries: [Query.equal('creatorId', creatorId)],
      );
      return Story.fromRows(result.rows, currentUid: viewerUid);
    } on AppwriteException catch (e) {
      log('Failed to fetch created stories: ${e.message}');
      return [];
    }
  }

  Future<List<Story>> fetchLikedStories(String uid, {String? viewerUid}) async {
    try {
      final likeDocs = await _tables.listRows(
        databaseId: databaseId,
        tableId: likeTableId,
        queries: [
          Query.equal('uId', uid),
          Query.select(['storyId']),
          Query.limit(_pageSize),
        ],
      );

      final storyIds = <String>{
        for (final like in likeDocs.rows)
          if (like.data['storyId'] case final String id) id,
      };
      return Story.fromRows(
        await _storiesByIds(storyIds),
        currentUid: viewerUid,
      );
    } on AppwriteException catch (e) {
      log('Failed to fetch liked stories: ${e.message}');
      return [];
    }
  }

  Future<List<Row>> _storiesByIds(Set<String> storyIds) async {
    if (storyIds.isEmpty) return const [];
    final ids = storyIds.toList();
    final rows = <Row>[];
    for (var i = 0; i < ids.length; i += _pageSize) {
      final end = i + _pageSize > ids.length ? ids.length : i + _pageSize;
      final chunk = ids.sublist(i, end);
      final result = await _tables.listRows(
        databaseId: databaseId,
        tableId: storyTableId,
        queries: [Query.equal(r'$id', chunk), Query.limit(chunk.length)],
      );
      rows.addAll(result.rows);
    }
    return rows;
  }

  // Loads the reactive slice of a story on the detail page.
  Future<StoryDetailState> loadStoryDetail(
    String storyId,
    String currentUid,
  ) async {
    Future<T> attempt<T>(
      Future<T> Function() run,
      T fallback,
      String what,
    ) async {
      try {
        return await run();
      } on AppwriteException catch (e) {
        log('Failed to $what: ${e.message}');
        return fallback;
      }
    }

    final (chapters, hasUserLiked, likes, liveChapter) = await (
      attempt(
        () => fetchChaptersForStory(storyId),
        <Chapter>[],
        'fetch story chapters',
      ),
      attempt(
        () => checkIfStoryLikedByUser(storyId, currentUid),
        false,
        'check story like status',
      ),
      attempt(() => fetchLikesCount(storyId), 0, 'fetch story likes count'),
      attempt<LiveChapterModel?>(
        () => fetchLiveChapterForStory(storyId),
        null,
        'fetch live chapter',
      ),
    ).wait;

    return StoryDetailState(
      chapters: chapters,
      likesCount: likes,
      isLikedByCurrentUser: hasUserLiked,
      liveChapter: liveChapter,
    );
  }

  Future<List<Chapter>> fetchChaptersForStory(String storyId) async {
    final result = await _tables.listRows(
      databaseId: databaseId,
      tableId: chapterTableId,
      queries: [Query.equal('storyId', storyId)],
    );

    return result.rows.map((value) {
      final tintColor = Color(int.parse("0xff${value.data['tintColor']}"));
      return Chapter(
        chapterId: value.$id,
        storyId: storyId,
        title: value.data['title'],
        coverImageUrl: value.data['coverImgUrl'],
        description: value.data['description'],
        lyrics: value.data['lyrics'],
        audioFileUrl: value.data['audioFileUrl'],
        playDuration: value.data['playDuration'],
        tintColor: tintColor,
      );
    }).toList();
  }

  Future<int> fetchLikesCount(String storyId) async {
    final doc = await _tables.getRow(
      databaseId: databaseId,
      tableId: storyTableId,
      rowId: storyId,
      queries: [
        Query.select(["likes"]),
      ],
    );
    return doc.data['likes'] as int;
  }

  Future<bool> checkIfStoryLikedByUser(String storyId, String uid) async {
    final result = await _tables.listRows(
      databaseId: databaseId,
      tableId: likeTableId,
      queries: [
        Query.and([Query.equal('uId', uid), Query.equal('storyId', storyId)]),
      ],
    );
    return result.rows.isNotEmpty;
  }

  Future<LiveChapterModel?> fetchLiveChapterForStory(String storyId) async {
    final liveDocs = await _tables.listRows(
      databaseId: databaseId,
      tableId: liveChaptersTableId,
      queries: [Query.equal('storyId', storyId)],
    );
    if (liveDocs.rows.isEmpty) return null;

    final attendeesDoc = await _tables.getRow(
      databaseId: databaseId,
      tableId: liveChapterAttendeesTableId,
      rowId: liveDocs.rows.first.$id,
      queries: [
        Query.select(["*", "users.*"]),
      ],
    );

    final attendees = LiveChapterAttendeesModel.fromJson(attendeesDoc.data);
    return LiveChapterModel.fromJson(
      liveDocs.rows.first.data,
    ).copyWith(attendees: attendees);
  }

  // Search

  Future<StorySearchState> search(String query, String currentUid) async {
    final (stories, users) = await (
      _searchStories(query, currentUid),
      _searchUsers(query, currentUid),
    ).wait;
    return StorySearchState(stories: stories, users: users);
  }

  Future<List<Story>> _searchStories(String query, String currentUid) async {
    if (_meili != null) {
      final hits = await _searchStoryIndex(query);
      if (hits != null) return _meiliHitsToStories(hits, currentUid);
      // Meilisearch is optional infrastructure. If it cannot answer at all,
      // the Appwrite query below still does.
    }

    try {
      final result = await _tables.listRows(
        databaseId: databaseId,
        tableId: storyTableId,
        queries: [
          Query.or([
            Query.search('title', query),
            Query.search('creatorName', query),
            Query.search('description', query),
            Query.contains('tags', [normalizeStoryTag(query)]),
          ]),
          Query.limit(16),
        ],
      );
      return Story.fromRows(result.rows, currentUid: currentUid);
    } catch (e) {
      log('Story search failed: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>?> _searchStoryIndex(String query) async {
    final index = _storyIndex;
    if (index == null) return null;

    if (storySemanticEmbedder.isNotEmpty) {
      try {
        final result = await index.search(
          query,
          SearchQuery(
            attributesToHighlight: _storyHighlights,
            hybrid: HybridSearch(
              embedder: storySemanticEmbedder,
              semanticRatio: semanticSearchRatio,
            ),
            rankingScoreThreshold: semanticScoreThreshold,
          ),
        );
        return result.hits;
      } catch (e) {
        log('Semantic story search unavailable, using keywords instead: $e');
      }
    }

    try {
      final result = await index.search(
        query,
        SearchQuery(attributesToHighlight: _storyHighlights),
      );
      return result.hits;
    } catch (e) {
      log('Meilisearch story search failed: $e');
      return null;
    }
  }

  Future<List<ResonateUser>> _searchUsers(
    String query,
    String currentUid,
  ) async {
    try {
      if (_userIndex case final index?) {
        final result = await index.search(
          query,
          SearchQuery(attributesToHighlight: ['name', 'username']),
        );
        return result.hits
            .map((hit) => ResonateUser.fromRow(hit, hit[r'$id'] as String))
            .toList();
      }

      final result = await _tables.listRows(
        databaseId: databaseId,
        tableId: usersTableID,
        queries: [
          Query.or([
            Query.search('name', query),
            Query.search('username', query),
          ]),
          Query.notEqual('\$id', currentUid),
          Query.limit(16),
        ],
      );
      return result.rows
          .map((doc) => ResonateUser.fromRow(doc.data, doc.$id))
          .toList();
    } catch (e) {
      log('User search failed: $e');
      return [];
    }
  }

  // Actions

  Future<void> likeStory(Story story, String uid) async {
    try {
      await _tables.createRow(
        databaseId: databaseId,
        tableId: likeTableId,
        rowId: ID.unique(),
        data: <String, dynamic>{
          'uId': uid,
          'storyId': story.storyId,
          'story': story.storyId,
        },
      );
    } on AppwriteException catch (e) {
      if (e.code == 409) return;
      throw StoriesFailure.unknown(e.message ?? 'Failed to like story');
    }
    try {
      await _tables.incrementRowColumn(
        databaseId: databaseId,
        tableId: storyTableId,
        rowId: story.storyId,
        column: 'likes',
      );
    } on AppwriteException catch (e) {
      throw StoriesFailure.unknown(e.message ?? 'Failed to like story');
    }

    await _notifyLiked(story, uid);
  }

  Future<void> _notifyLiked(Story story, String likerUid) async {
    if (story.creatorId == likerUid) return; // no self-notifications
    try {
      final liker = await _tables.getRow(
        databaseId: databaseId,
        tableId: usersTableID,
        rowId: likerUid,
      );
      final username = (liker.data['username'] as String?) ?? '';
      final notification = NotificationModel(
        notificationType: NotificationType.like,
        initiatorUsername: username,
        initiatorProfileImgUrl:
            (liker.data['profileImageUrl'] as String?) ?? '',
        subject: story.title,
        isTagInUpcomingRoom: false,
      );
      await _functions.createExecution(
        functionId: sendSocialNotificationFunctionID,
        body: json.encode({
          'targetUid': story.creatorId,
          'payload': {
            'title': 'Someone liked your story',
            'body': '$username liked "${story.title}"',
          },
          'data': notification.toJson(),
        }),
      );
    } catch (e) {
      log('Failed to send like notification: $e');
    }
  }

  Future<void> unlikeStory(Story story, String uid) async {
    try {
      final likeDocs = await _tables.listRows(
        databaseId: databaseId,
        tableId: likeTableId,
        queries: [
          Query.and([
            Query.equal('uId', uid),
            Query.equal('storyId', story.storyId),
          ]),
          Query.select([r'$id']),
          Query.limit(1),
        ],
      );
      // Nothing to undo, so the counter stays where it is.
      if (likeDocs.rows.isEmpty) return;
      await _tables.deleteRow(
        databaseId: databaseId,
        tableId: likeTableId,
        rowId: likeDocs.rows.first.$id,
      );
      await _tables.decrementRowColumn(
        databaseId: databaseId,
        tableId: storyTableId,
        rowId: story.storyId,
        column: 'likes',
        min: 0,
      );
    } on AppwriteException catch (e) {
      throw StoriesFailure.unknown(e.message ?? 'Failed to unlike story');
    }
  }

  // Builds a chapter from the picked files
  Future<Chapter> buildChapterFromFiles({
    required String storyId,
    required String title,
    required String description,
    required String coverImgPath,
    required String audioFilePath,
    required String lyricsFilePath,
  }) async {
    var lyrics = '';
    if (lyricsFilePath.isNotEmpty) {
      lyrics = await io.File(lyricsFilePath).readAsString();
    }
    return buildRecordedChapter(
      chapterId: ID.unique(),
      storyId: storyId,
      title: title,
      description: description,
      coverImgPath: coverImgPath,
      audioFilePath: audioFilePath,
      lyrics: lyrics,
    );
  }

  Future<Chapter> buildRecordedChapter({
    required String chapterId,
    required String storyId,
    required String title,
    required String description,
    required String coverImgPath,
    required String audioFilePath,
    required String lyrics,
  }) async {
    final metadata = readMetadata(io.File(audioFilePath));
    final playDuration = metadata.duration?.inMilliseconds ?? 0;
    final primaryColor = await _tintForCover(coverImgPath);
    return Chapter(
      chapterId: chapterId,
      storyId: storyId,
      title: title,
      coverImageUrl: coverImgPath,
      description: description,
      lyrics: lyrics,
      audioFileUrl: audioFilePath,
      playDuration: playDuration,
      tintColor: primaryColor,
    );
  }

  Future<void> createStory({
    required AuthUser user,
    required String title,
    required String description,
    required StoryCategory category,
    required String coverImgRef,
    required int storyPlayDuration,
    required List<Chapter> chapters,
    List<String> tags = const [],
  }) async {
    final storyId = ID.unique();
    var coverImgUrl = coverImgRef;
    Color primaryColor;

    if (!coverImgUrl.contains("http")) {
      primaryColor = await _tintForCover(coverImgUrl);
      coverImgUrl = await _uploadFile(
        fileId: storyId,
        filePath: coverImgRef,
        what: "story cover",
      );
    } else {
      primaryColor = const Color(0xffcbc6c6);
    }

    await pushChaptersToStory(chapters, storyId);

    try {
      await _tables.createRow(
        databaseId: databaseId,
        tableId: storyTableId,
        rowId: storyId,
        data: <String, dynamic>{
          'title': title,
          'description': description,
          'category': category.name,
          'coverImgUrl': coverImgUrl,
          'creatorId': user.uid,
          'creatorName': user.displayName,
          'creatorImgUrl': user.profileImageUrl,
          'likes': 0,
          'playDuration': storyPlayDuration,
          'tintColor': _colorToHex(primaryColor),
          'tags': normalizeStoryTags(tags),
        },
      );
    } on AppwriteException catch (e) {
      log('Failed to create story row: ${e.message}');
      throw StoriesFailure.unknown(e.message ?? 'Failed to create story');
    }

    // Notify followers
    if (user.followers.isNotEmpty) {
      try {
        await _functions.createExecution(
          functionId: sendStoryNotificationFunctionID,
          body: json.encode({
            'creatorId': user.uid,
            'payload': {
              'title': 'New story added!',
              'body':
                  "A new story was just added by ${user.displayName}: $title",
            },
          }),
        );
      } catch (e) {
        log('Failed to send story notification: $e');
      }
    }
  }

  Future<void> pushChaptersToStory(
    List<Chapter> chapters,
    String storyId,
  ) async {
    for (final chapter in chapters) {
      var coverImgUrl = chapter.coverImageUrl;
      if (!coverImgUrl.contains("http")) {
        coverImgUrl = await _uploadFile(
          fileId: chapter.chapterId,
          filePath: coverImgUrl,
          what: "chapter cover",
        );
      }

      final audioFileUrl = await _uploadFile(
        fileId: 'audioFor${chapter.chapterId}',
        filePath: chapter.audioFileUrl,
        what: "audio file",
      );

      final chapterData = <String, dynamic>{
        'title': chapter.title,
        'description': chapter.description,
        'coverImgUrl': coverImgUrl,
        'lyrics': chapter.lyrics,
        'playDuration': chapter.playDuration,
        'tintColor': _colorToHex(chapter.tintColor),
        'storyId': storyId,
        'story': storyId,
        'audioFileUrl': audioFileUrl,
      };

      try {
        await _tables.createRow(
          databaseId: databaseId,
          tableId: chapterTableId,
          rowId: chapter.chapterId,
          data: chapterData,
        );
      } on AppwriteException catch (e) {
        if (e.code == 409) {
          log("Chapter row '${chapter.chapterId}' already exists; updating it");
          await _tables.updateRow(
            databaseId: databaseId,
            tableId: chapterTableId,
            rowId: chapter.chapterId,
            data: chapterData,
          );
        } else {
          rethrow;
        }
      }
    }
  }

  Future<void> addChaptersToStory(
    List<Chapter> chapters,
    String storyId,
  ) async {
    await pushChaptersToStory(chapters, storyId);
    try {
      final all = await fetchChaptersForStory(storyId);
      final total = all.fold(0, (sum, c) => sum + c.playDuration);
      await _tables.updateRow(
        databaseId: databaseId,
        tableId: storyTableId,
        rowId: storyId,
        data: <String, dynamic>{"playDuration": total},
      );
    } on AppwriteException catch (e) {
      log("Failed to update story duration: ${e.message}");
    }
  }

  Future<void> deleteStory(Story story) async {
    try {
      await _storage.deleteFile(bucketId: storyBucketId, fileId: story.storyId);
    } on AppwriteException catch (e) {
      log('Failed to delete story cover image: ${e.message}');
    }

    try {
      final chapters = await fetchChaptersForStory(story.storyId);
      await Future.wait(chapters.map(deleteChapter));
    } on AppwriteException catch (e) {
      log('Failed to delete story chapters: ${e.message}');
    }

    try {
      await _deleteAllStoryLikes(story.storyId);
    } on AppwriteException catch (e) {
      log('Failed to delete story likes: ${e.message}');
    }

    try {
      await _tables.deleteRow(
        databaseId: databaseId,
        tableId: storyTableId,
        rowId: story.storyId,
      );
    } on AppwriteException catch (e) {
      throw StoriesFailure.unknown(e.message ?? 'Failed to delete story');
    }
  }

  Future<void> deleteChapter(Chapter chapter) async {
    try {
      await _storage.deleteFile(
        bucketId: storyBucketId,
        fileId: chapter.chapterId,
      );
    } on AppwriteException catch (e) {
      log("Failed to delete chapter cover image: ${e.message}");
    }
    try {
      await _storage.deleteFile(
        bucketId: storyBucketId,
        fileId: 'audioFor${chapter.chapterId}',
      );
    } on AppwriteException catch (e) {
      log("Failed to delete chapter audio file: ${e.message}");
    }
    try {
      await _tables.deleteRow(
        databaseId: databaseId,
        tableId: chapterTableId,
        rowId: chapter.chapterId,
      );
    } on AppwriteException catch (e) {
      log("Failed to delete chapter document: ${e.message}");
    }
  }

  /// Corrects a chapter's stored duration when the actual audio duration differs.
  Future<void> updateChapterDuration(String chapterId, int durationMs) async {
    try {
      await _tables.updateRow(
        databaseId: databaseId,
        tableId: chapterTableId,
        rowId: chapterId,
        data: <String, dynamic>{'playDuration': durationMs},
      );
    } on AppwriteException catch (e) {
      log("Failed to update chapter duration for $chapterId: ${e.message}");
    }
  }

  /// Corrects a story's stored duration by summing chapter durations.
  Future<void> updateStoryDuration(String storyId) async {
    try {
      final chapters = await fetchChaptersForStory(storyId);
      final total = chapters.fold<int>(0, (sum, c) => sum + c.playDuration);
      await _tables.updateRow(
        databaseId: databaseId,
        tableId: storyTableId,
        rowId: storyId,
        data: <String, dynamic>{'playDuration': total},
      );
    } on AppwriteException catch (e) {
      log("Failed to update story duration for $storyId: ${e.message}");
    }
  }

  Future<void> _deleteAllStoryLikes(String storyId) async {
    final likeDocs = await _tables.listRows(
      databaseId: databaseId,
      tableId: likeTableId,
      queries: [
        Query.equal('storyId', storyId),
        Query.select([r'$id']),
        Query.limit(_pageSize),
      ],
    );
    await Future.wait([
      for (final like in likeDocs.rows)
        _tables.deleteRow(
          databaseId: databaseId,
          tableId: likeTableId,
          rowId: like.$id,
        ),
    ]);
  }

  // Helpers

  Future<String> _uploadFile({
    required String fileId,
    required String filePath,
    required String what,
  }) async {
    final source = io.File(filePath);
    final length = await source.exists() ? await source.length() : 0;
    if (length > maxUploadBytes) {
      log(
        "Refusing to upload $what: $length exceeds the $maxUploadBytes limit",
      );
      throw StoriesFailure.tooLarge(what, length, maxUploadBytes);
    }

    try {
      await _storage.createFile(
        bucketId: storyBucketId,
        fileId: fileId,
        file: InputFile.fromPath(path: filePath),
      );
    } on AppwriteException catch (e) {
      // if user tries uploading same file then reuse
      if (e.code == 409 || e.type == 'storage_file_already_exists') {
        log("File '$fileId' already exists ($what); reusing it");
      } else {
        log("Failed to upload $what: ${e.message}");
        throw StoriesFailure.upload(what);
      }
    }
    return "$appwriteEndpoint/storage/buckets/$storyBucketId/files/$fileId/view?project=$appwriteProjectId";
  }

  Future<Color> _tintForCover(String coverPath) async {
    if (coverPath.contains('http')) return const Color(0xffcbc6c6);
    final scheme = await ColorScheme.fromImageProvider(
      provider: FileImage(io.File(coverPath)),
    );
    return scheme.primary;
  }

  List<Story> _meiliHitsToStories(
    List<Map<String, dynamic>> hits,
    String currentUid,
  ) {
    final stories = <Story>[];
    for (final hit in hits) {
      try {
        stories.add(
          Story.fromMap(
            hit,
            id: hit['\$id'],
            createdAt: hit['\$createdAt'],
            currentUid: currentUid,
          ),
        );
      } catch (e) {
        log('Skipping malformed meilisearch story hit: $e');
      }
    }
    return stories;
  }

  String _colorToHex(Color color) =>
      '${(color.a * 255).toInt().toRadixString(16).padLeft(2, '0')}'
      '${(color.r * 255).toInt().toRadixString(16).padLeft(2, '0')}'
      '${(color.g * 255).toInt().toRadixString(16).padLeft(2, '0')}'
      '${(color.b * 255).toInt().toRadixString(16).padLeft(2, '0')}';
}
