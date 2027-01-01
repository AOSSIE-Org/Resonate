import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resonate/features/stories/model/chapter.dart';
import 'package:resonate/features/stories/view/story_format.dart';
import 'package:resonate/features/stories/viewmodel/chapter_player_notifier.dart';
import 'package:resonate/features/stories/view/widgets/sleep_timer_button.dart';
import 'package:resonate/l10n/app_localizations.dart';
import 'package:resonate/utils/ui_sizes.dart';

class ChapterPlayerView extends ConsumerWidget {
  const ChapterPlayerView({
    super.key,
    required this.chapter,
    required this.progress,
  });

  final Chapter chapter;
  final double progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(chapterPlayerProvider(chapter.chapterId));
    final notifier = ref.read(
      chapterPlayerProvider(chapter.chapterId).notifier,
    );
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final durationMs = notifier.chapterDuration.inMilliseconds.toDouble();
    final sliderMax = durationMs > 0 ? durationMs : 1000.0;

    return Center(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              chapter.tintColor.withValues(alpha: progress < 0.75 ? 0.8 : 1),
              chapter.tintColor.withValues(alpha: progress < 0.75 ? 0.3 : 1),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 100),
              top: 25 - (progress * 100) < 20 ? 20 : 25 - (progress * 100),
              left: progress < 0.45 ? 100 + (progress * 100) : 30,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                height: progress > 0.65 ? 50 : 200 - (2 * (progress * 100)),
                width: progress > 0.65 ? 50 : 200 - (2 * (progress * 100)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(UiSizes.width_20),
                  child: Image.network(
                    chapter.coverImageUrl,
                    width: UiSizes.width_200,
                    height: UiSizes.width_200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 100),
              top: progress > 0.65 ? 25 : 238 - (2.5 * (progress * 100)),
              left: progress > 0.65 ? 90 : 100,
              right: progress > 0.65 ? 168 : 100,
              child: Text(
                chapter.title,
                maxLines: 1,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: UiSizes.size_26,
                  fontWeight: FontWeight.bold,
                  color:
                      isDark ||
                          (ThemeData.estimateBrightnessForColor(
                                    chapter.tintColor,
                                  ) ==
                                  Brightness.dark &&
                              progress > 0.75)
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
            ),
            // Progress bar + time labels
            AnimatedPositioned(
              duration: const Duration(milliseconds: 100),
              top: progress > 0.65 ? 70 : 284 - (3 * (progress * 100)),
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: UiSizes.width_10),
                child: Column(
                  children: [
                    Slider(
                      value: playerState.sliderProgress
                          .clamp(0, sliderMax)
                          .toDouble(),
                      onChanged: notifier.onSliderChanged,
                      onChangeEnd: notifier.onSliderChangeEnd,
                      min: 0,
                      max: sliderMax,
                      activeColor: Colors.white,
                      inactiveColor: Colors.grey.shade300,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 100),
                          opacity: progress > 0.70 ? 0 : 1,
                          child: Text(
                            formatChapterLength(
                              playerState.sliderProgress.toInt(),
                              AppLocalizations.of(context)!,
                            ),
                          ),
                        ),
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 100),
                          opacity: progress > 0.70 ? 0 : 1,
                          child: Text(
                            formatChapterLength(
                              notifier.chapterDuration.inMilliseconds,
                              AppLocalizations.of(context)!,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Expanded playback controls (-15s, Play/Pause, +15s)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 100),
              top: 348 - (3.3 * (progress * 100)) < 200
                  ? 200
                  : 348 - (3.3 * (progress * 100)),
              left: 0,
              right: 0,
              curve: Curves.easeInOut,
              child: IgnorePointer(
                ignoring: progress > 0.45,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: progress > 0.45 ? 0 : 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _SeekButton(
                        isForward: false,
                        enabled: progress <= 0.45,
                        onPressed: notifier.seekBackward,
                      ),
                      SizedBox(width: UiSizes.width_25),
                      _PlayButton(
                        isPlaying: playerState.isPlaying,
                        enabled: progress <= 0.45,
                        onPressed: notifier.togglePlayPause,
                      ),
                      SizedBox(width: UiSizes.width_25),
                      _SeekButton(
                        isForward: true,
                        enabled: progress <= 0.45,
                        onPressed: notifier.seekForward,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Expanded sleep timer pill centered below Play/Pause
            AnimatedPositioned(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeInOut,
              top: 414 - (3.3 * (progress * 100)) < 260
                  ? 260
                  : 414 - (3.3 * (progress * 100)),
              left: 0,
              right: 0,
              child: IgnorePointer(
                ignoring: progress > 0.45,
                child: AnimatedOpacity(
                  curve: Curves.easeInOut,
                  duration: const Duration(milliseconds: 200),
                  opacity: progress > 0.45 ? 0 : 1,
                  child: Center(
                    child: SleepTimerButton(chapterId: chapter.chapterId),
                  ),
                ),
              ),
            ),
            // Collapsed compact sleep timer button
            Positioned(
              top: 12,
              right: 68,
              child: IgnorePointer(
                ignoring: progress <= 0.45,
                child: AnimatedOpacity(
                  curve: Curves.easeInOut,
                  duration: const Duration(milliseconds: 200),
                  opacity: progress > 0.45 ? 1 : 0,
                  child: SleepTimerButton(
                    chapterId: chapter.chapterId,
                    compact: true,
                  ),
                ),
              ),
            ),
            // Collapsed play button
            Positioned(
              top: 12,
              right: 12,
              child: IgnorePointer(
                ignoring: progress <= 0.45,
                child: AnimatedOpacity(
                  curve: Curves.easeInOut,
                  duration: const Duration(milliseconds: 200),
                  opacity: progress > 0.45 ? 1 : 0,
                  child: _PlayButton(
                    isPlaying: playerState.isPlaying,
                    enabled: progress > 0.45,
                    onPressed: notifier.togglePlayPause,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeekButton extends StatelessWidget {
  const _SeekButton({
    required this.isForward,
    required this.enabled,
    required this.onPressed,
  });

  final bool isForward;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final iconWidget = Icon(
      Icons.replay,
      size: UiSizes.size_15,
      color: scheme.onSurfaceVariant,
    );
    final label = Text(
      '15',
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        color: scheme.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
    );

    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      button: true,
      label: isForward ? l10n.seekForward15Seconds : l10n.seekBackward15Seconds,
      excludeSemantics: true,
      child: Material(
        color: scheme.surfaceContainerHighest,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: enabled ? onPressed : null,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: isForward
                    ? [
                        label,
                        const SizedBox(width: 1),
                        Transform.flip(flipX: true, child: iconWidget),
                      ]
                    : [iconWidget, const SizedBox(width: 1), label],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton({
    required this.isPlaying,
    required this.enabled,
    required this.onPressed,
  });

  final bool isPlaying;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      iconSize: UiSizes.size_35,
      style: IconButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      onPressed: enabled ? onPressed : null,
      icon: Icon(
        isPlaying ? Icons.pause : Icons.play_arrow,
        color: Theme.of(context).colorScheme.onPrimary,
      ),
    );
  }
}
