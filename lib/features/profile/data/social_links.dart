import 'package:resonate/features/auth/data/current_user.dart';
import 'package:resonate/features/profile/data/repositories/profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/social_links.g.dart';

/// Social links shown on a profile. The signed-in user's own links come from
/// the session, everyone else's are fetched by id.
@riverpod
Future<List<String>> socialLinks(Ref ref, String uid) async {
  final me = ref.watch(currentUserProvider);
  if (me != null && me.uid == uid) return me.socialLinks;
  return ref.watch(profileRepositoryProvider).fetchSocialLinks(uid);
}
