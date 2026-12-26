// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../chapter_playback_progress.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ChapterPlaybackProgress)
final chapterPlaybackProgressProvider = ChapterPlaybackProgressFamily._();

final class ChapterPlaybackProgressProvider
    extends
        $NotifierProvider<ChapterPlaybackProgress, ChapterPlaybackSnapshot> {
  ChapterPlaybackProgressProvider._({
    required ChapterPlaybackProgressFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chapterPlaybackProgressProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chapterPlaybackProgressHash();

  @override
  String toString() {
    return r'chapterPlaybackProgressProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ChapterPlaybackProgress create() => ChapterPlaybackProgress();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChapterPlaybackSnapshot value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChapterPlaybackSnapshot>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ChapterPlaybackProgressProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chapterPlaybackProgressHash() =>
    r'fe8e8fe19b495898263af34fb3acb4516f0754d3';

final class ChapterPlaybackProgressFamily extends $Family
    with
        $ClassFamilyOverride<
          ChapterPlaybackProgress,
          ChapterPlaybackSnapshot,
          ChapterPlaybackSnapshot,
          ChapterPlaybackSnapshot,
          String
        > {
  ChapterPlaybackProgressFamily._()
    : super(
        retry: null,
        name: r'chapterPlaybackProgressProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ChapterPlaybackProgressProvider call(String chapterId) =>
      ChapterPlaybackProgressProvider._(argument: chapterId, from: this);

  @override
  String toString() => r'chapterPlaybackProgressProvider';
}

abstract class _$ChapterPlaybackProgress
    extends $Notifier<ChapterPlaybackSnapshot> {
  late final _$args = ref.$arg as String;
  String get chapterId => _$args;

  ChapterPlaybackSnapshot build(String chapterId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<ChapterPlaybackSnapshot, ChapterPlaybackSnapshot>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ChapterPlaybackSnapshot, ChapterPlaybackSnapshot>,
              ChapterPlaybackSnapshot,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
