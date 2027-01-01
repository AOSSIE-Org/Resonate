// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../sleep_timer_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Exposes the remaining playback duration for [chapterId] to the view layer
/// without requiring views to import `data/` providers directly.

@ProviderFor(chapterRemainingDuration)
final chapterRemainingDurationProvider = ChapterRemainingDurationFamily._();

/// Exposes the remaining playback duration for [chapterId] to the view layer
/// without requiring views to import `data/` providers directly.

final class ChapterRemainingDurationProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
  /// Exposes the remaining playback duration for [chapterId] to the view layer
  /// without requiring views to import `data/` providers directly.
  ChapterRemainingDurationProvider._({
    required ChapterRemainingDurationFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chapterRemainingDurationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chapterRemainingDurationHash();

  @override
  String toString() {
    return r'chapterRemainingDurationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Duration> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Duration create(Ref ref) {
    final argument = this.argument as String;
    return chapterRemainingDuration(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Duration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Duration>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ChapterRemainingDurationProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chapterRemainingDurationHash() =>
    r'b262b4576cba4fb3e79035125162ca50af0386a5';

/// Exposes the remaining playback duration for [chapterId] to the view layer
/// without requiring views to import `data/` providers directly.

final class ChapterRemainingDurationFamily extends $Family
    with $FunctionalFamilyOverride<Duration, String> {
  ChapterRemainingDurationFamily._()
    : super(
        retry: null,
        name: r'chapterRemainingDurationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Exposes the remaining playback duration for [chapterId] to the view layer
  /// without requiring views to import `data/` providers directly.

  ChapterRemainingDurationProvider call(String chapterId) =>
      ChapterRemainingDurationProvider._(argument: chapterId, from: this);

  @override
  String toString() => r'chapterRemainingDurationProvider';
}

@ProviderFor(SleepTimer)
final sleepTimerProvider = SleepTimerFamily._();

final class SleepTimerProvider
    extends $NotifierProvider<SleepTimer, SleepTimerState> {
  SleepTimerProvider._({
    required SleepTimerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'sleepTimerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sleepTimerHash();

  @override
  String toString() {
    return r'sleepTimerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SleepTimer create() => SleepTimer();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SleepTimerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SleepTimerState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SleepTimerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sleepTimerHash() => r'986322f6486516bf619375ae7fc4d61192193e61';

final class SleepTimerFamily extends $Family
    with
        $ClassFamilyOverride<
          SleepTimer,
          SleepTimerState,
          SleepTimerState,
          SleepTimerState,
          String
        > {
  SleepTimerFamily._()
    : super(
        retry: null,
        name: r'sleepTimerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SleepTimerProvider call(String chapterId) =>
      SleepTimerProvider._(argument: chapterId, from: this);

  @override
  String toString() => r'sleepTimerProvider';
}

abstract class _$SleepTimer extends $Notifier<SleepTimerState> {
  late final _$args = ref.$arg as String;
  String get chapterId => _$args;

  SleepTimerState build(String chapterId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<SleepTimerState, SleepTimerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SleepTimerState, SleepTimerState>,
              SleepTimerState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
