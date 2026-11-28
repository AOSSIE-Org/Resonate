import 'dart:async';

import 'package:resonate/features/interests/model/interest.dart';
import 'package:resonate/features/profile/data/repositories/profile_repository.dart';
import 'package:resonate/features/profile/model/user_profile_summary.dart';
import 'package:resonate/shared/model/follower_user_model.dart';

class FakeProfileRepository implements ProfileRepository {
  // Configurable returns.
  List<FollowerUserModel> followers = const [];
  UserProfileSummary? profileSummary;
  Object? profileSummaryError;
  bool usernameAvailableReturn = true;
  bool emailAvailableReturn = true;
  Object? changeEmailInAuthError;
  Object? changeEmailInDatabasesError;
  Object? createUsernameRowError;
  List<String> socialLinksReturn = const [];
  Object? updateSocialLinksError;

  // Recorded calls.
  String? fetchProfileSummaryArg;
  String? isUsernameAvailableArg;
  String? isUsernameAvailableCurrent;
  // Lets a test tell a debounced lookup from one per keystroke.
  int isUsernameAvailableCalls = 0;
  FollowerUserModel? followedFollower;
  String? unfollowedDocId;
  int newFollowerIdCount = 0;
  int deleteProfileImageCount = 0;
  String? deletedImageId;
  int uploadProfileImageCount = 0;
  ({String uid, String email, String imagePath})? uploadArgs;
  ({String uid, String url, String id})? updateProfileImageRowArgs;
  String? clearedImageRowUid;
  ({String uid, String email, String oldUsername, String newUsername})?
  changeUsernameArgs;
  ({String uid, String name})? updateDisplayNameArgs;
  ({String uid, List<String> links})? updateSocialLinksArgs;
  String? fetchSocialLinksArg;
  ({String username, String email})? createUsernameRowArgs;
  String? updateAccountNameArg;
  String? createUserRowUid;
  Map<String, dynamic>? createUserRowData;
  int markProfileCompleteCount = 0;
  ({String email, String password})? changeEmailInAuthArgs;
  ({String uid, String username, String email})? changeEmailInDatabasesArgs;

  @override
  Future<List<FollowerUserModel>> fetchFollowers(String userId) async =>
      followers;

  // Never emits on its own: tests drive a follower change by adding to
  // `followersController`.
  final StreamController<void> followersController =
      StreamController<void>.broadcast();

  @override
  Stream<void> followersChanged(String uid) => followersController.stream;

  @override
  Future<UserProfileSummary> fetchProfileSummary(String uid) async {
    fetchProfileSummaryArg = uid;
    if (profileSummaryError != null) throw profileSummaryError!;
    return profileSummary ??
        UserProfileSummary(
          uid: uid,
          name: 'Test User',
          username: 'testuser',
          avatarUrl: 'http://img/$uid',
          rating: 0,
          followerCount: 0,
        );
  }

  @override
  String newFollowerDocumentId() => 'follower-doc-${++newFollowerIdCount}';

  @override
  Future<void> followCreator(FollowerUserModel follower) async {
    followedFollower = follower;
  }

  @override
  Future<void> unfollowCreator(String followerDocumentId) async {
    unfollowedDocId = followerDocumentId;
  }

  @override
  Future<bool> isUsernameAvailable(
    String username, {
    String? currentUsername,
  }) async {
    isUsernameAvailableArg = username;
    isUsernameAvailableCurrent = currentUsername;
    isUsernameAvailableCalls++;
    return usernameAvailableReturn;
  }

  @override
  Future<bool> isEmailAvailable(String email) async => emailAvailableReturn;

  @override
  Future<void> changeEmailInAuth({
    required String email,
    required String password,
  }) async {
    changeEmailInAuthArgs = (email: email, password: password);
    if (changeEmailInAuthError != null) throw changeEmailInAuthError!;
  }

  @override
  Future<void> changeEmailInDatabases({
    required String uid,
    required String username,
    required String email,
  }) async {
    changeEmailInDatabasesArgs = (uid: uid, username: username, email: email);
    if (changeEmailInDatabasesError != null) throw changeEmailInDatabasesError!;
  }

  @override
  Future<({String url, String id})> uploadProfileImage({
    required String uid,
    required String email,
    required String imagePath,
  }) async {
    uploadProfileImageCount++;
    uploadArgs = (uid: uid, email: email, imagePath: imagePath);
    return (url: 'https://img/$uid', id: 'imgid-$uid');
  }

  @override
  Future<void> deleteProfileImage(String fileId) async {
    deleteProfileImageCount++;
    deletedImageId = fileId;
  }

  @override
  Future<void> updateProfileImageRow({
    required String uid,
    required String url,
    required String id,
  }) async {
    updateProfileImageRowArgs = (uid: uid, url: url, id: id);
  }

  @override
  Future<void> clearProfileImageRow(String uid) async {
    clearedImageRowUid = uid;
  }

  @override
  Future<void> changeUsername({
    required String uid,
    required String email,
    required String oldUsername,
    required String newUsername,
  }) async {
    changeUsernameArgs = (
      uid: uid,
      email: email,
      oldUsername: oldUsername,
      newUsername: newUsername,
    );
  }

  @override
  Future<void> updateDisplayName({
    required String uid,
    required String name,
  }) async {
    updateDisplayNameArgs = (uid: uid, name: name);
  }

  @override
  Future<void> updateSocialLinks({
    required String uid,
    required List<String> links,
  }) async {
    updateSocialLinksArgs = (uid: uid, links: links);
    if (updateSocialLinksError != null) throw updateSocialLinksError!;
  }

  @override
  Future<List<String>> fetchSocialLinks(String uid) async {
    fetchSocialLinksArg = uid;
    return socialLinksReturn;
  }

  @override
  Future<void> createUsernameRow({
    required String username,
    required String email,
  }) async {
    createUsernameRowArgs = (username: username, email: email);
    if (createUsernameRowError != null) throw createUsernameRowError!;
  }

  @override
  Future<void> updateAccountName(String name) async {
    updateAccountNameArg = name;
  }

  @override
  Future<void> createUserRow({
    required String uid,
    required String name,
    required String username,
    required String profileImageUrl,
    required String dob,
    required String email,
    String? profileImageID,
    List<Interest> interests = const [],
  }) async {
    createUserRowUid = uid;
    createUserRowData = {
      'name': name,
      'username': username,
      'profileImageUrl': profileImageUrl,
      'dob': dob,
      'email': email,
      'profileImageID': profileImageID,
      'interests': Interest.toWireList(interests),
    };
  }

  @override
  Future<void> markProfileComplete() async {
    markProfileCompleteCount++;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    '${invocation.memberName} not stubbed in FakeProfileRepository',
  );
}
