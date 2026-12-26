// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../chapter_audio.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chapterAudioFactory)
final chapterAudioFactoryProvider = ChapterAudioFactoryProvider._();

final class ChapterAudioFactoryProvider
    extends
        $FunctionalProvider<
          ChapterAudioFactory,
          ChapterAudioFactory,
          ChapterAudioFactory
        >
    with $Provider<ChapterAudioFactory> {
  ChapterAudioFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chapterAudioFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chapterAudioFactoryHash();

  @$internal
  @override
  $ProviderElement<ChapterAudioFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChapterAudioFactory create(Ref ref) {
    return chapterAudioFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChapterAudioFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChapterAudioFactory>(value),
    );
  }
}

String _$chapterAudioFactoryHash() =>
    r'41e17227ce163b31766e05ca79deb28cceee1a04';

@ProviderFor(chapterAudioForChapter)
final chapterAudioForChapterProvider = ChapterAudioForChapterFamily._();

final class ChapterAudioForChapterProvider
    extends $FunctionalProvider<ChapterAudio, ChapterAudio, ChapterAudio>
    with $Provider<ChapterAudio> {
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
  $ProviderElement<ChapterAudio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChapterAudio create(Ref ref) {
    final argument = this.argument as String;
    return chapterAudioForChapter(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChapterAudio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChapterAudio>(value),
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
    r'19ad20aaf6b45b3d63357771e005a8030c3f6d7b';

final class ChapterAudioForChapterFamily extends $Family
    with $FunctionalFamilyOverride<ChapterAudio, String> {
  ChapterAudioForChapterFamily._()
    : super(
        retry: null,
        name: r'chapterAudioForChapterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ChapterAudioForChapterProvider call(String chapterId) =>
      ChapterAudioForChapterProvider._(argument: chapterId, from: this);

  @override
  String toString() => r'chapterAudioForChapterProvider';
}
