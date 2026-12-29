import 'package:resonate/utils/dev_log.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:resonate/core/services/media_picker_service.dart';
import 'package:resonate/features/stories/data/services/recorded_chapter_store.dart';
import 'package:resonate/features/shell/viewmodel/tabview_notifier.dart';
import 'package:resonate/features/stories/view/widgets/cover_image_picker.dart';
import 'package:resonate/features/stories/viewmodel/create_story_notifier.dart';
import 'package:resonate/features/stories/data/live_chapter_coordinator.dart';
import 'package:resonate/features/stories/view/story_format.dart';
import 'package:resonate/l10n/app_localizations.dart';
import 'package:resonate/routes/route_paths.dart';
import 'package:resonate/utils/constants.dart';
import 'package:resonate/utils/enums/log_type.dart';
import 'package:resonate/utils/ui_sizes.dart';
import 'package:resonate/shared/widgets/snackbar.dart';

class VerifyChapterDetailsPage extends ConsumerStatefulWidget {
  const VerifyChapterDetailsPage({super.key});

  @override
  ConsumerState<VerifyChapterDetailsPage> createState() =>
      _VerifyChapterDetailsPageState();
}

class _VerifyChapterDetailsPageState
    extends ConsumerState<VerifyChapterDetailsPage> {
  final titleController = TextEditingController();
  final aboutController = TextEditingController();
  final lyricsController = TextEditingController();
  File? chapterCoverImage;
  File? audioFile;
  bool _isCreating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadInitialData());
  }

  @override
  void dispose() {
    titleController.dispose();
    aboutController.dispose();
    lyricsController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    final model = ref.read(liveChapterProvider).model;
    if (model == null) return;
    audioFile = await ref
        .read(recordedChapterStoreProvider)
        .audioFile(model.livekitRoomId);
    titleController.text = model.chapterTitle;
    aboutController.text = model.chapterDescription;
    // Transcription may already have finished while this page was opening.
    lyricsController.text =
        ref.read(liveChapterProvider).transcript.value ?? '';
    setState(() {});
  }

  Future<void> _pickCoverImage() async {
    final path = await ref.read(mediaPickerServiceProvider).pickCoverImage();
    if (path != null) {
      setState(() => chapterCoverImage = File(path));
    }
  }

  Future<void> _viewOrEditLyrics() async {
    final l10n = AppLocalizations.of(context)!;
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.viewOrEditLyrics),
        content: TextField(
          controller: lyricsController,
          maxLines: 10,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  Future<void> _createChapter() async {
    if (_isCreating) return;
    final l10n = AppLocalizations.of(context)!;
    final model = ref.read(liveChapterProvider).model;
    if (titleController.text.isEmpty ||
        aboutController.text.isEmpty ||
        audioFile == null ||
        model == null) {
      customSnackbar(l10n.error, l10n.fillAllRequiredFields, LogType.error);
      return;
    }

    final router = GoRouter.of(context);
    setState(() => _isCreating = true);
    try {
      final chapter = await ref
          .read(createStoryProvider.notifier)
          .buildRecordedChapter(
            chapterId: model.id,
            title: titleController.text,
            description: aboutController.text,
            coverImgPath:
                chapterCoverImage?.path ?? chapterCoverImagePlaceholderUrl,
            audioFilePath: audioFile!.path,
            lyrics: lyricsController.text,
          );
      await ref.read(createStoryProvider.notifier).addChaptersToStory([
        chapter,
      ], model.storyId);
      try {
        await ref
            .read(createStoryProvider.notifier)
            .updateRecordedChapter(
              chapterId: model.livekitRoomId,
              title: titleController.text,
              description: aboutController.text,
              transcript: lyricsController.text,
            );
      } catch (e) {
        log('verifyChapterDetails: updating the archived recording failed: $e');
      }

      ref.read(liveChapterProvider.notifier).reset();
      ref.read(tabViewProvider.notifier).setIndex(1);
      router.go(RoutePaths.tabview);
    } catch (e) {
      log('verifyChapterDetails: saving the chapter failed: $e');
      if (mounted) setState(() => _isCreating = false);
      customSnackbar(
        l10n.error,
        storiesFailureMessage(e, l10n),
        LogType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final transcript = ref.watch(
      liveChapterProvider.select((state) => state.transcript),
    );
    ref.listen(liveChapterProvider.select((state) => state.transcript), (
      _,
      next,
    ) {
      final text = next.value;
      if (text != null && text.isNotEmpty && lyricsController.text.isEmpty) {
        lyricsController.text = text;
      }
    });

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: colorScheme.surface,
        appBar: AppBar(title: Text(l10n.verifyChapterDetails)),
        body: Padding(
          padding: EdgeInsets.all(UiSizes.width_16),
          child: Column(
            children: [
              TextField(
                controller: titleController,
                maxLines: 1,
                maxLength: 20,
                decoration: InputDecoration(
                  labelText: l10n.chapterTitle,
                  counterText: '',
                ),
              ),
              SizedBox(height: UiSizes.height_20),
              TextField(
                controller: aboutController,
                maxLength: 2000,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.aboutRequired,
                  counterText: '',
                ),
              ),
              SizedBox(height: UiSizes.height_20),
              CoverImagePicker(
                image: chapterCoverImage,
                placeholderUrl: chapterCoverImagePlaceholderUrl,
                onTap: _pickCoverImage,
              ),
              SizedBox(height: UiSizes.height_30),
              _infoTile(
                context,
                onTap: null,
                label: audioFile != null
                    ? l10n.audioFileSelected(fileNameOf(audioFile!.path))
                    : l10n.uploadAudioFile,
              ),
              SizedBox(height: UiSizes.height_20),
              _infoTile(
                context,
                onTap: transcript.isLoading ? null : _viewOrEditLyrics,
                label: switch (transcript) {
                  AsyncLoading() => l10n.transcribing,
                  AsyncError() => l10n.transcriptionFailed,
                  _ => l10n.viewOrEditLyrics,
                },
              ),
              SizedBox(height: UiSizes.height_40),
              ElevatedButton(
                onPressed: _isCreating || transcript.isLoading
                    ? null
                    : _createChapter,
                child: _isCreating
                    ? SizedBox(
                        height: UiSizes.size_18,
                        width: UiSizes.size_18,
                        child: CircularProgressIndicator(
                          strokeWidth: UiSizes.width_2,
                        ),
                      )
                    : Text(l10n.createChapter),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(
    BuildContext context, {
    required VoidCallback? onTap,
    required String label,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: UiSizes.height_50,
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outline.withValues(alpha: 0.6)),
          borderRadius: BorderRadius.circular(UiSizes.width_8),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: UiSizes.width_8),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ),
        ),
      ),
    );
  }
}
