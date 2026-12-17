// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../chapter_audio_access.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider that gives direct access to the ChapterAudio for a chapter.
/// This lives in the data layer so viewmodels can access audio without
/// importing each other.

@ProviderFor(chapterAudioForChapter)
final chapterAudioForChapterProvider = ChapterAudioForChapterFamily._();

/// Provider that gives direct access to the ChapterAudio for a chapter.
/// This lives in the data layer so viewmodels can access audio without
/// importing each other.

final class ChapterAudioForChapterProvider
    extends $FunctionalProvider<ChapterAudio?, ChapterAudio?, ChapterAudio?>
    with $Provider<ChapterAudio?> {
  /// Provider that gives direct access to the ChapterAudio for a chapter.
  /// This lives in the data layer so viewmodels can access audio without
  /// importing each other.
  ChapterAudioForChapterProvider._({
    required ChapterAudioForChapterFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chapterAudioForChapterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chapterAudioForChapterHash();

  @override
  String toString() {
    return r'chapterAudioForChapterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<ChapterAudio?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChapterAudio? create(Ref ref) {
    final argument = this.argument as String;
    return chapterAudioForChapter(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChapterAudio? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChapterAudio?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ChapterAudioForChapterProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chapterAudioForChapterHash() =>
    r'15febd457f6f3da06582e2f34e10c5d1336416fd';

/// Provider that gives direct access to the ChapterAudio for a chapter.
/// This lives in the data layer so viewmodels can access audio without
/// importing each other.

final class ChapterAudioForChapterFamily extends $Family
    with $FunctionalFamilyOverride<ChapterAudio?, String> {
  ChapterAudioForChapterFamily._()
    : super(
        retry: null,
        name: r'chapterAudioForChapterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider that gives direct access to the ChapterAudio for a chapter.
  /// This lives in the data layer so viewmodels can access audio without
  /// importing each other.

  ChapterAudioForChapterProvider call(String chapterId) =>
      ChapterAudioForChapterProvider._(argument: chapterId, from: this);

  @override
  String toString() => r'chapterAudioForChapterProvider';
}

/// Provider for the chapter duration.
/// This lives in the data layer so viewmodels can access it without
/// importing view models from other screens.

@ProviderFor(chapterDuration)
final chapterDurationProvider = ChapterDurationFamily._();

/// Provider for the chapter duration.
/// This lives in the data layer so viewmodels can access it without
/// importing view models from other screens.

final class ChapterDurationProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
  /// Provider for the chapter duration.
  /// This lives in the data layer so viewmodels can access it without
  /// importing view models from other screens.
  ChapterDurationProvider._({
    required ChapterDurationFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chapterDurationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chapterDurationHash();

  @override
  String toString() {
    return r'chapterDurationProvider'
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
    return chapterDuration(ref, argument);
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
    return other is ChapterDurationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chapterDurationHash() => r'5f5523998d8183622f0c8bd3b3f9cb459e7d4494';

/// Provider for the chapter duration.
/// This lives in the data layer so viewmodels can access it without
/// importing view models from other screens.

final class ChapterDurationFamily extends $Family
    with $FunctionalFamilyOverride<Duration, String> {
  ChapterDurationFamily._()
    : super(
        retry: null,
        name: r'chapterDurationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for the chapter duration.
  /// This lives in the data layer so viewmodels can access it without
  /// importing view models from other screens.

  ChapterDurationProvider call(String chapterId) =>
      ChapterDurationProvider._(argument: chapterId, from: this);

  @override
  String toString() => r'chapterDurationProvider';
}

/// Provider for the current playback position.

@ProviderFor(chapterCurrentPosition)
final chapterCurrentPositionProvider = ChapterCurrentPositionFamily._();

/// Provider for the current playback position.

final class ChapterCurrentPositionProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
  /// Provider for the current playback position.
  ChapterCurrentPositionProvider._({
    required ChapterCurrentPositionFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chapterCurrentPositionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chapterCurrentPositionHash();

  @override
  String toString() {
    return r'chapterCurrentPositionProvider'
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
    return chapterCurrentPosition(ref, argument);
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
    return other is ChapterCurrentPositionProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chapterCurrentPositionHash() =>
    r'eba0d0ccf13b33cc8dd2f7cc442b85690376227c';

/// Provider for the current playback position.

final class ChapterCurrentPositionFamily extends $Family
    with $FunctionalFamilyOverride<Duration, String> {
  ChapterCurrentPositionFamily._()
    : super(
        retry: null,
        name: r'chapterCurrentPositionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for the current playback position.

  ChapterCurrentPositionProvider call(String chapterId) =>
      ChapterCurrentPositionProvider._(argument: chapterId, from: this);

  @override
  String toString() => r'chapterCurrentPositionProvider';
}
