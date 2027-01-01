import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/sleep_timer_state.freezed.dart';

enum SleepTimerMode { preset, custom, endOfChapter }

@freezed
abstract class SleepTimerState with _$SleepTimerState {
  const factory SleepTimerState({
    @Default(false) bool isActive,
    @Default(Duration.zero) Duration remaining,
    @Default(false) bool isFading,
    @Default(false) bool endOfChapter,
    @Default(true) bool gentleFadeOut,
  }) = _SleepTimerState;
}
