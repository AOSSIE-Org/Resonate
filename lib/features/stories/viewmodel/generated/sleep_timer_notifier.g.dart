// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../sleep_timer_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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

String _$sleepTimerHash() => r'6a151f17712c65b293b0ae8539c1f55f2a877c43';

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
