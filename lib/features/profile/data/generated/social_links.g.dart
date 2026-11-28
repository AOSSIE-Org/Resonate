// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../social_links.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Social links shown on a profile. The signed-in user's own links come from
/// the session, everyone else's are fetched by id.

@ProviderFor(socialLinks)
final socialLinksProvider = SocialLinksFamily._();

/// Social links shown on a profile. The signed-in user's own links come from
/// the session, everyone else's are fetched by id.

final class SocialLinksProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  /// Social links shown on a profile. The signed-in user's own links come from
  /// the session, everyone else's are fetched by id.
  SocialLinksProvider._({
    required SocialLinksFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'socialLinksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$socialLinksHash();

  @override
  String toString() {
    return r'socialLinksProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    final argument = this.argument as String;
    return socialLinks(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SocialLinksProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$socialLinksHash() => r'0e44620ad072fcd527c5bd1a8068db34c098401c';

/// Social links shown on a profile. The signed-in user's own links come from
/// the session, everyone else's are fetched by id.

final class SocialLinksFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<String>>, String> {
  SocialLinksFamily._()
    : super(
        retry: null,
        name: r'socialLinksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Social links shown on a profile. The signed-in user's own links come from
  /// the session, everyone else's are fetched by id.

  SocialLinksProvider call(String uid) =>
      SocialLinksProvider._(argument: uid, from: this);

  @override
  String toString() => r'socialLinksProvider';
}
