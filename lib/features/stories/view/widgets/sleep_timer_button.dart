import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resonate/features/stories/data/chapter_playback_progress.dart';
import 'package:resonate/features/stories/model/sleep_timer_state.dart';
import 'package:resonate/features/stories/viewmodel/sleep_timer_notifier.dart';
import 'package:resonate/l10n/app_localizations.dart';
import 'package:resonate/utils/ui_sizes.dart';

String formatSleepTimerCountdown(Duration duration) {
  final totalSeconds = duration.isNegative ? 0 : duration.inSeconds;
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;
  if (hours > 0) {
    return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

String _formatHumanDuration(Duration duration) {
  final totalSeconds = duration.isNegative ? 0 : duration.inSeconds;
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;
  if (hours > 0) {
    return minutes > 0 ? '${hours}h ${minutes}m' : '${hours}h';
  }
  if (minutes > 0) {
    return seconds > 0 && minutes < 20
        ? '${minutes}m ${seconds}s'
        : '$minutes min';
  }
  return '${seconds}s';
}

class SleepTimerButton extends ConsumerWidget {
  const SleepTimerButton({
    required this.chapterId,
    this.compact = false,
    super.key,
  });

  final String chapterId;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(sleepTimerProvider(chapterId));

    final EdgeInsetsGeometry pillPadding = !state.isActive && compact
        ? EdgeInsets.all(UiSizes.width_10)
        : compact
        ? EdgeInsets.symmetric(
            horizontal: UiSizes.width_10,
            vertical: UiSizes.height_8,
          )
        : EdgeInsets.symmetric(
            horizontal: UiSizes.width_20,
            vertical: UiSizes.height_10,
          );

    final Color backgroundColor = !state.isActive
        ? scheme.surfaceContainerHighest
        : state.isFading
        ? scheme.errorContainer
        : scheme.primary.withValues(alpha: 0.14);

    final Color borderColor = !state.isActive
        ? scheme.outlineVariant
        : state.isFading
        ? scheme.error
        : scheme.primary;

    final double borderWidth = state.isActive ? 1.2 : UiSizes.width_1;

    return Semantics(
      button: true,
      label: l10n.sleepTimer,
      child: Tooltip(
        message: l10n.sleepTimer,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _showSleepTimerSheet(context),
            borderRadius: BorderRadius.circular(UiSizes.width_25),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeInOut,
                  padding: pillPadding,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(UiSizes.width_25),
                    border: Border.all(color: borderColor, width: borderWidth),
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: state.isActive
                        ? _ActivePillContent(
                            key: ValueKey('active_${state.isFading}_$compact'),
                            remaining: state.remaining,
                            isFading: state.isFading,
                            fadingLabel: l10n.sleepTimerFadingShort,
                          )
                        : compact
                        ? Icon(
                            Icons.bedtime_outlined,
                            key: const ValueKey('idle_compact'),
                            size: UiSizes.size_20,
                            color: scheme.primary,
                          )
                        : Row(
                            key: const ValueKey('idle_pill'),
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.bedtime,
                                size: UiSizes.size_18,
                                color: scheme.primary,
                              ),
                              SizedBox(width: UiSizes.width_8),
                              Text(
                                l10n.sleepTimer,
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showSleepTimerSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(UiSizes.width_25),
        ),
      ),
      builder: (_) => SleepTimerSheet(chapterId: chapterId),
    );
  }
}

class _ActivePillContent extends StatefulWidget {
  const _ActivePillContent({
    required this.remaining,
    required this.isFading,
    required this.fadingLabel,
    super.key,
  });

  final Duration remaining;
  final bool isFading;
  final String fadingLabel;

  @override
  State<_ActivePillContent> createState() => _ActivePillContentState();
}

class _ActivePillContentState extends State<_ActivePillContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1100),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final foreground = widget.isFading
        ? scheme.onErrorContainer
        : scheme.primary;
    final iconColor = widget.isFading
        ? scheme.onErrorContainer
        : scheme.primary;
    final text = widget.isFading
        ? widget.fadingLabel
        : formatSleepTimerCountdown(widget.remaining);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _pulseController,
          builder: (_, child) => Opacity(
            opacity: 0.65 + 0.35 * _pulseController.value,
            child: child,
          ),
          child: Icon(Icons.bedtime, size: UiSizes.size_18, color: iconColor),
        ),
        SizedBox(width: UiSizes.width_6),
        Text(
          text,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: foreground,
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class SleepTimerSheet extends ConsumerWidget {
  const SleepTimerSheet({required this.chapterId, super.key});

  final String chapterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(sleepTimerProvider(chapterId));
    final notifier = ref.read(sleepTimerProvider(chapterId).notifier);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          UiSizes.width_20,
          0,
          UiSizes.width_20,
          UiSizes.height_24_6,
        ),
        child: state.isActive
            ? _ActiveTimerContent(
                state: state,
                notifier: notifier,
                l10n: l10n,
                scheme: scheme,
              )
            : _TimerSetupContent(
                chapterId: chapterId,
                notifier: notifier,
                l10n: l10n,
                scheme: scheme,
              ),
      ),
    );
  }
}

class _ActiveTimerContent extends StatelessWidget {
  const _ActiveTimerContent({
    required this.state,
    required this.notifier,
    required this.l10n,
    required this.scheme,
  });

  final SleepTimerState state;
  final SleepTimer notifier;
  final AppLocalizations l10n;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final countdownText = formatSleepTimerCountdown(state.remaining);

    final String statusText;
    final Color pillColor;
    final Color dotColor;
    final Color statusTextColor;

    if (state.isFading) {
      statusText = l10n.sleepTimerFadeOut;
      pillColor = scheme.errorContainer;
      dotColor = scheme.error;
      statusTextColor = scheme.onErrorContainer;
    } else if (state.gentleFadeOut) {
      statusText = l10n.sleepTimerFadeStartsAt(
        formatSleepTimerCountdown(
          const Duration(seconds: kSleepTimerFadeSeconds),
        ),
      );
      pillColor = scheme.surfaceContainerHighest.withValues(alpha: 0.7);
      dotColor = scheme.primary;
      statusTextColor = scheme.onSurfaceVariant;
    } else {
      statusText = l10n.sleepTimerFadeOff;
      pillColor = scheme.surfaceContainerHighest.withValues(alpha: 0.7);
      dotColor = scheme.onSurfaceVariant;
      statusTextColor = scheme.onSurfaceVariant;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Icon(Icons.bedtime, color: scheme.primary, size: UiSizes.size_26),
            SizedBox(width: UiSizes.width_10),
            Expanded(
              child: Text(
                l10n.sleepTimerActive,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: scheme.onSurface,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: UiSizes.height_8),
        Text(
          l10n.sleepTimerActiveSubtitle,
          style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        SizedBox(height: UiSizes.height_24_6),
        Center(
          child: Column(
            children: [
              Text(
                countdownText,
                style: textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: state.isFading ? scheme.error : scheme.onSurface,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              SizedBox(height: UiSizes.height_4),
              Text(
                l10n.sleepTimerRemaining,
                style: textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: UiSizes.height_16),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: UiSizes.width_16,
                  vertical: UiSizes.height_8,
                ),
                decoration: BoxDecoration(
                  color: pillColor,
                  borderRadius: BorderRadius.circular(UiSizes.width_20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: UiSizes.width_6,
                      height: UiSizes.width_6,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: UiSizes.width_8),
                    Flexible(
                      child: Text(
                        statusText,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelMedium?.copyWith(
                          color: statusTextColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: UiSizes.height_24_6),
        Row(
          children: [
            Expanded(
              child: _ExtendButton(
                label: l10n.sleepTimerExtend5m,
                onTap: () => notifier.addTime(const Duration(minutes: 5)),
                scheme: scheme,
              ),
            ),
            SizedBox(width: UiSizes.width_16),
            Expanded(
              child: _ExtendButton(
                label: l10n.sleepTimerExtend10m,
                onTap: () => notifier.addTime(const Duration(minutes: 10)),
                scheme: scheme,
              ),
            ),
          ],
        ),
        SizedBox(height: UiSizes.height_16),
        SizedBox(
          width: double.infinity,
          height: UiSizes.height_50,
          child: FilledButton.tonal(
            onPressed: () {
              notifier.cancel();
              Navigator.of(context).pop();
            },
            style: FilledButton.styleFrom(
              backgroundColor: scheme.errorContainer,
              foregroundColor: scheme.onErrorContainer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(UiSizes.width_16),
              ),
            ),
            child: Text(
              l10n.sleepTimerCancelTimer,
              style: textTheme.titleMedium?.copyWith(
                color: scheme.onErrorContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        SizedBox(height: UiSizes.height_12),
        Text(
          l10n.sleepTimerCancelNote,
          style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _ExtendButton extends StatelessWidget {
  const _ExtendButton({
    required this.label,
    required this.onTap,
    required this.scheme,
  });

  final String label;
  final VoidCallback onTap;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: UiSizes.height_50,
      child: FilledButton.tonal(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: scheme.surfaceContainerHighest.withValues(
            alpha: 0.7,
          ),
          foregroundColor: scheme.onSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(UiSizes.width_16),
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: scheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _TimerSetupContent extends ConsumerStatefulWidget {
  const _TimerSetupContent({
    required this.chapterId,
    required this.notifier,
    required this.l10n,
    required this.scheme,
  });

  final String chapterId;
  final SleepTimer notifier;
  final AppLocalizations l10n;
  final ColorScheme scheme;

  @override
  ConsumerState<_TimerSetupContent> createState() => _TimerSetupContentState();
}

class _TimerSetupContentState extends ConsumerState<_TimerSetupContent> {
  static const List<int> _presets = [15, 30, 45, 60];

  SleepTimerMode _selectedMode = SleepTimerMode.preset;
  int _selectedPreset = 30;
  int _customMinutes = 30;
  bool _gentleFadeOut = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = widget.scheme;
    final l10n = widget.l10n;

    final snapshot = ref.watch(
      chapterPlaybackProgressProvider(widget.chapterId),
    );
    final chapterDuration = snapshot.duration;
    final chapterPosition = snapshot.position;
    final chapterRemaining = chapterDuration > chapterPosition
        ? chapterDuration - chapterPosition
        : Duration.zero;

    final String headlineText;
    if (_selectedMode == SleepTimerMode.endOfChapter) {
      headlineText = l10n.sleepTimerEndOfChapter;
    } else if (_selectedMode == SleepTimerMode.preset) {
      headlineText = _formatHumanDuration(Duration(minutes: _selectedPreset));
    } else {
      headlineText = _formatHumanDuration(Duration(minutes: _customMinutes));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Icon(Icons.bedtime, color: scheme.primary, size: UiSizes.size_26),
            SizedBox(width: UiSizes.width_10),
            Expanded(
              child: Text(
                l10n.sleepTimer,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: scheme.onSurface,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: UiSizes.height_12),
        Text(
          headlineText,
          style: textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: scheme.onSurface,
          ),
        ),
        SizedBox(height: UiSizes.height_4),
        Text(
          l10n.sleepTimerSubtitle,
          style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        SizedBox(height: UiSizes.height_16),
        Row(
          children: [
            for (var i = 0; i < _presets.length; i++) ...[
              if (i > 0) SizedBox(width: UiSizes.width_8),
              Expanded(
                child: _PresetChip(
                  label: _presetLabel(_presets[i], l10n),
                  selected:
                      _selectedMode == SleepTimerMode.preset &&
                      _selectedPreset == _presets[i],
                  onTap: () => setState(() {
                    _selectedMode = SleepTimerMode.preset;
                    _selectedPreset = _presets[i];
                    _customMinutes = _presets[i];
                  }),
                ),
              ),
            ],
          ],
        ),
        SizedBox(height: UiSizes.height_16),
        _EndOfChapterCard(
          selected: _selectedMode == SleepTimerMode.endOfChapter,
          remainingText: chapterRemaining > Duration.zero
              ? l10n.sleepTimerLeft(_formatHumanDuration(chapterRemaining))
              : null,
          onTap: () => setState(() {
            _selectedMode = SleepTimerMode.endOfChapter;
          }),
          l10n: l10n,
          scheme: scheme,
        ),
        SizedBox(height: UiSizes.height_20),
        Text(
          l10n.sleepTimerDuration.toUpperCase(),
          style: textTheme.labelSmall?.copyWith(
            color: scheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        SizedBox(height: UiSizes.height_8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.sleepTimerMinRange,
              style: textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(
              l10n.sleepTimerMaxRange,
              style: textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: scheme.primary,
            inactiveTrackColor: scheme.surfaceContainerHighest,
            thumbColor: scheme.primary,
            overlayColor: scheme.primary.withValues(alpha: 0.16),
          ),
          child: Slider(
            value: _customMinutes.toDouble().clamp(1, 480),
            min: 1,
            max: 480,
            onChanged: (value) => setState(() {
              _selectedMode = SleepTimerMode.custom;
              _customMinutes = value.round();
            }),
          ),
        ),
        SizedBox(height: UiSizes.height_8),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.sleepTimerGentleFadeOut,
                    style: textTheme.titleSmall?.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: UiSizes.height_2),
                  Text(
                    l10n.sleepTimerGentleFadeOutDesc(kSleepTimerFadeSeconds),
                    style: textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Switch.adaptive(
              value: _gentleFadeOut,
              activeThumbColor: scheme.primary,
              onChanged: (value) => setState(() => _gentleFadeOut = value),
            ),
          ],
        ),
        SizedBox(height: UiSizes.height_20),
        SizedBox(
          width: double.infinity,
          height: UiSizes.height_50,
          child: FilledButton(
            onPressed: _applyTimer,
            style: FilledButton.styleFrom(
              backgroundColor: scheme.primary,
              foregroundColor: scheme.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(UiSizes.width_16),
              ),
            ),
            child: Text(
              l10n.sleepTimerStart,
              style: textTheme.titleMedium?.copyWith(
                color: scheme.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _presetLabel(int minutes, AppLocalizations l10n) => switch (minutes) {
    15 => l10n.sleepTimer15mShort,
    30 => l10n.sleepTimer30mShort,
    45 => l10n.sleepTimer45mShort,
    _ => l10n.sleepTimer60mShort,
  };

  void _applyTimer() {
    final customDuration = _selectedMode == SleepTimerMode.custom
        ? Duration(minutes: _customMinutes)
        : Duration.zero;

    widget.notifier.start(
      mode: _selectedMode,
      presetMinutes: _selectedMode == SleepTimerMode.preset
          ? _selectedPreset
          : 0,
      customDuration: customDuration,
      endOfChapter: _selectedMode == SleepTimerMode.endOfChapter,
      gentleFadeOut: _gentleFadeOut,
    );
    Navigator.of(context).pop();
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(UiSizes.width_20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(
              horizontal: UiSizes.width_10,
              vertical: UiSizes.height_10,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? scheme.primary
                  : scheme.surfaceContainerHighest.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(UiSizes.width_20),
              border: Border.all(
                color: selected
                    ? scheme.primary
                    : scheme.outlineVariant.withValues(alpha: 0.4),
                width: UiSizes.width_1,
              ),
            ),
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: selected ? scheme.onPrimary : scheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EndOfChapterCard extends StatelessWidget {
  const _EndOfChapterCard({
    required this.selected,
    required this.remainingText,
    required this.onTap,
    required this.l10n,
    required this.scheme,
  });

  final bool selected;
  final String? remainingText;
  final VoidCallback onTap;
  final AppLocalizations l10n;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(UiSizes.width_16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: EdgeInsets.symmetric(
              horizontal: UiSizes.width_16,
              vertical: UiSizes.height_14,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? scheme.primaryContainer.withValues(alpha: 0.7)
                  : scheme.surfaceContainerHighest.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(UiSizes.width_16),
              border: Border.all(
                color: selected
                    ? scheme.primary
                    : scheme.outlineVariant.withValues(alpha: 0.4),
                width: UiSizes.width_1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.schedule,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                  size: UiSizes.size_20,
                ),
                SizedBox(width: UiSizes.width_10),
                Expanded(
                  child: Text(
                    l10n.sleepTimerEndOfChapter,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (remainingText != null)
                  Text(
                    remainingText!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: selected
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
