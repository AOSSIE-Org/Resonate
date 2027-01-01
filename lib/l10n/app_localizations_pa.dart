// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get title => 'ਰੇਜ਼ੋਨੇਟ';

  @override
  String get roomDescription =>
      'ਵਿਨਮ੍ਰ ਰਹੋ ਅਤੇ ਦੂਜੇ ਵਿਅਕਤੀ ਦੀ ਰਾਏ ਦਾ ਆਦਰ ਕਰੋ। ਅਪਮਾਨਜਨਕ ਟਿੱਪਣੀਆਂ ਤੋਂ ਬਚੋ।';

  @override
  String get hidePassword => 'ਪਾਸਵਰਡ ਲੁਕਾਓ';

  @override
  String get showPassword => 'ਪਾਸਵਰਡ ਦਿਖਾਓ';

  @override
  String get passwordEmpty => 'ਪਾਸਵਰਡ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';

  @override
  String get password => 'ਪਾਸਵਰਡ';

  @override
  String get confirmPassword => 'ਪਾਸਵਰਡ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get passwordsNotMatch => 'ਪਾਸਵਰਡ ਮਿਲਦੇ ਨਹੀਂ ਹਨ';

  @override
  String get userCreatedStories => 'ਯੂਜ਼ਰ ਵਲੋਂ ਬਣਾਈਆਂ ਕਹਾਣੀਆਂ';

  @override
  String get yourStories => 'ਤੁਹਾਡੀਆਂ ਕਹਾਣੀਆਂ';

  @override
  String get userNoStories => 'ਯੂਜ਼ਰ ਨੇ ਹਾਲੇ ਕੋਈ ਕਹਾਣੀ ਨਹੀਂ ਬਣਾਈ';

  @override
  String get youNoStories => 'ਤੁਸੀਂ ਹਾਲੇ ਕੋਈ ਕਹਾਣੀ ਨਹੀਂ ਬਣਾਈ';

  @override
  String get follow => 'ਫਾਲो ਕਰੋ';

  @override
  String get editProfile => 'ਪ੍ਰੋਫਾਈਲ ਐਡਿਟ ਕਰੋ';

  @override
  String get verifyEmail => 'ਈਮੇਲ ਵੇਰੀਫਾਈ ਕਰੋ';

  @override
  String get verified => 'ਵੇਰੀਫਾਈਡ';

  @override
  String get profile => 'ਪ੍ਰੋਫਾਈਲ';

  @override
  String get userLikedStories => 'ਯੂਜ਼ਰ ਨੂੰ ਪਸੰਦ ਆਈਆਂ ਕਹਾਣੀਆਂ';

  @override
  String get yourLikedStories => 'ਤੁਹਾਨੂੰ ਪਸੰਦ ਆਈਆਂ ਕਹਾਣੀਆਂ';

  @override
  String get userNoLikedStories => 'ਯੂਜ਼ਰ ਨੇ ਹਾਲੇ ਕੋਈ ਕਹਾਣੀ ਲਾਈਕ ਨਹੀਂ ਕੀਤੀ';

  @override
  String get youNoLikedStories => 'ਤੁਸੀਂ ਹਾਲੇ ਕੋਈ ਕਹਾਣੀ ਲਾਈਕ ਨਹੀਂ ਕੀਤੀ';

  @override
  String get live => 'ਲਾਈਵ';

  @override
  String get upcoming => 'ਆਉਣ ਵਾਲਾ';

  @override
  String noAvailableRoom(String isRoom) {
    String _temp0 = intl.Intl.selectLogic(isRoom, {
      'true': 'ਕੋਈ ਰੂਮ ਉਪਲਬਧ ਨਹੀਂ ਹੈ',
      'false': 'ਕੋਈ ਆਉਣ ਵਾਲਾ ਰੂਮ ਉਪਲਬਧ ਨਹੀਂ ਹੈ',
      'other': 'ਰੂਮ ਦੀ ਜਾਣਕਾਰੀ ਉਪਲਬਧ ਨਹੀਂ ਹੈ',
    });
    return '$_temp0\nਹੇਠਾਂ ਤੋਂ ਇੱਕ ਰੂਮ ਬਣਾਕੇ ਸ਼ੁਰੂਆਤ ਕਰੋ!';
  }

  @override
  String get user1 => 'ਯੂਜ਼ਰ 1';

  @override
  String get user2 => 'ਯੂਜ਼ਰ 2';

  @override
  String get you => 'ਤੁਸੀਂ';

  @override
  String get areYouSure => 'ਕੀ ਤੁਸੀਂ ਪੱਕੇ ਹੋ?';

  @override
  String get loggingOut => 'ਤੁਸੀਂ ਰੇਜ਼ੋਨੇਟ ਤੋਂ ਲੌਗ ਆਉਟ ਹੋ ਰਹੇ ਹੋ।';

  @override
  String get yes => 'ਹਾਂ';

  @override
  String get no => 'ਨਹੀਂ';

  @override
  String get incorrectEmailOrPassword => 'ਈਮੇਲ ਜਾਂ ਪਾਸਵਰਡ ਗਲਤ ਹੈ';

  @override
  String get passwordShort => 'ਪਾਸਵਰਡ 8 ਅੱਖਰ ਤੋਂ ਛੋਟਾ ਹੈ';

  @override
  String get tryAgain => 'ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ!';

  @override
  String get success => 'ਸਫਲਤਾ';

  @override
  String get passwordResetSent => 'ਪਾਸਵਰਡ ਰੀਸੈਟ ਈਮੇਲ ਭੇਜੀ ਗਈ!';

  @override
  String get error => 'ਗਲਤੀ';

  @override
  String get resetPassword => 'ਪਾਸਵਰਡ ਰੀਸੈਟ ਕਰੋ';

  @override
  String get enterNewPassword => 'ਨਵਾਂ ਪਾਸਵਰਡ ਦਾਖਲ ਕਰੋ';

  @override
  String get newPassword => 'ਨਵਾਂ ਪਾਸਵਰਡ';

  @override
  String get setNewPassword => 'ਨਵਾਂ ਪਾਸਵਰਡ ਸੈੱਟ ਕਰੋ';

  @override
  String get emailChanged => 'ਈਮੇਲ ਬਦਲ ਦਿੱਤੀ ਗਈ';

  @override
  String get emailChangeSuccess => 'ਈਮੇਲ ਸਫਲਤਾਪੂਰਵਕ ਬਦਲ ਗਈ!';

  @override
  String get failed => 'ਅਸਫਲ';

  @override
  String get emailChangeFailed => 'ਈਮੇਲ ਬਦਲਣ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get oops => 'ਉਫ਼!';

  @override
  String get emailExists => 'ਈਮੇਲ ਪਹਿਲਾਂ ਤੋਂ ਮੌਜੂਦ ਹੈ';

  @override
  String get changeEmail => 'ਈਮੇਲ ਬਦਲੋ';

  @override
  String get enterValidEmail => 'ਕਿਰਪਾ ਕਰਕੇ ਇੱਕ ਵੈਧ ਈਮੇਲ ਦਾਖਲ ਕਰੋ';

  @override
  String get newEmail => 'ਨਵੀਂ ਈਮੇਲ';

  @override
  String get currentPassword => 'ਮੌਜੂਦਾ ਪਾਸਵਰਡ';

  @override
  String get emailChangeInfo =>
      'ਸੁਰੱਖਿਆ ਲਈ, ਈਮੇਲ ਬਦਲਣ ਲਈ ਮੌਜੂਦਾ ਪਾਸਵਰਡ ਦਾਖਲ ਕਰੋ। ਬਦਲਣ ਤੋਂ ਬਾਅਦ, ਨਵੀਂ ਈਮੇਲ ਨਾਲ ਲੌਗਿਨ ਕਰੋ।';

  @override
  String get oauthUsersMessage =>
      '(ਕੇਵਲ ਗੂਗਲ ਜਾਂ ਗਿਥੁਬ ਨਾਲ ਲੌਗਿਨ ਕਰਨ ਵਾਲੇ ਯੂਜ਼ਰਾਂ ਲਈ)';

  @override
  String get oauthUsersEmailChangeInfo =>
      'ਈਮੇਲ ਬਦਲਣ ਲਈ, \"ਮੌਜੂਦਾ ਪਾਸਵਰਡ\" ਫੀਲਡ ਵਿੱਚ ਨਵਾਂ ਪਾਸਵਰਡ ਦਾਖਲ ਕਰੋ। ਇਸ ਨੂੰ ਯਾਦ ਰੱਖੋ—ਅੱਗੇ ਕੇਵਲ ਗੂਗਲ/ਗਿਥੁਬ ਜਾਂ ਨਵੇਂ ਪਾਸਵਰਡ ਨਾਲ ਲੌਗਿਨ ਹੋਵੇਗਾ।';

  @override
  String get resonateTagline => 'ਗੱਲਾਂ ਦੀ ਇੱਕ ਅਨੰਤ ਦੁਨੀਆ ਵਿੱਚ ਕਦਮ ਰੱਖੋ';

  @override
  String get signInWithEmail => 'ਈਮੇਲ ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get or => 'ਜਾਂ';

  @override
  String get continueWith => 'ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਕਿਸੇ ਇੱਕ ਨਾਲ ਲੌਗਿਨ ਕਰੋ';

  @override
  String get continueWithGoogle => 'ਗੂਗਲ ਨਾਲ ਲੌਗਿਨ ਕਰੋ';

  @override
  String get continueWithGitHub => 'ਗਿਥੁਬ ਨਾਲ ਲੌਗਿਨ ਕਰੋ';

  @override
  String get resonateLogo => 'ਰੇਜ਼ੋਨੇਟ ਲੋਗੋ';

  @override
  String get iAlreadyHaveAnAccount => 'ਮੇਰੇ ਕੋਲ ਪਹਿਲਾਂ ਤੋਂ ਇੱਕ ਅਕਾਊਂਟ ਹੈ';

  @override
  String get createNewAccount => 'ਨਵਾਂ ਅਕਾਊਂਟ ਬਣਾਓ';

  @override
  String get userProfile => 'ਯੂਜ਼ਰ ਪ੍ਰੋਫਾਈਲ';

  @override
  String get passwordIsStrong => 'ਪਾਸਵਰਡ ਮਜ਼ਬੂਤ ਹੈ';

  @override
  String get admin => 'ਐਡਮਿਨ';

  @override
  String get moderator => 'ਮੋਡਰੇਟਰ';

  @override
  String get speaker => 'ਸਪੀਕਰ';

  @override
  String get listener => 'ਲਿਸਨਰ';

  @override
  String get removeModerator => 'ਮੋਡਰੇਟਰ ਹਟਾਓ';

  @override
  String get kickOut => 'ਕਿਕ ਆਉਟ ਕਰੋ';

  @override
  String get addModerator => 'ਮੋਡਰੇਟਰ ਜੋੜੋ';

  @override
  String get addSpeaker => 'ਸਪੀਕਰ ਜੋੜੋ';

  @override
  String get makeListener => 'ਲਿਸਨਰ ਬਣਾਓ';

  @override
  String get pairChat => 'ਪੇਅਰ ਚੈਟ';

  @override
  String get chooseIdentity => 'ਪਛਾਣ ਚੁਣੋ';

  @override
  String get selectLanguage => 'ਭਾਸ਼ਾ ਚੁਣੋ';

  @override
  String get noConnection => 'ਕੋਈ ਕਨੈਕਸ਼ਨ ਨਹੀਂ';

  @override
  String get loadingDialog => 'ਲੋਡ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String get createAccount => 'ਅਕਾਊਂਟ ਬਣਾਓ';

  @override
  String get enterValidEmailAddress => 'ਵੈਧ ਈਮੇਲ ਪਤਾ ਦਾਖਲ ਕਰੋ';

  @override
  String get email => 'ਈਮੇਲ';

  @override
  String get passwordRequirements => 'ਪਾਸਵਰਡ ਘੱਟੋ-ਘੱਟ 8 ਅੱਖਰ ਦਾ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get includeNumericDigit => 'ਘੱਟੋ-ਘੱਟ 1 ਸੰਖਿਆ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get includeUppercase => 'ਘੱਟੋ-ਘੱਟ 1 ਵੱਡਾ ਅੱਖਰ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get includeLowercase => 'ਘੱਟੋ-ਘੱਟ 1 ਛੋਟਾ ਅੱਖਰ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get includeSymbol => 'ਘੱਟੋ-ਘੱਟ 1 ਚਿੰਨ੍ਹ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get signedUpSuccessfully => 'ਸਫਲਤਾਪੂਰਵਕ ਸਾਈਨ ਅੱਪ ਹੋ ਗਿਆ!';

  @override
  String get newAccountCreated => 'ਤੁਹਾਡਾ ਨਵਾਂ ਅਕਾਊਂਟ ਸਫਲਤਾਪੂਰਵਕ ਬਣ ਗਿਆ ਹੈ';

  @override
  String get signUp => 'ਸਾਈਨ ਅੱਪ';

  @override
  String get login => 'ਲੌਗਿਨ';

  @override
  String get settings => 'ਸੈਟਿੰਗਜ਼';

  @override
  String get accountSettings => 'ਅਕਾਊਂਟ ਸੈਟਿੰਗਜ਼';

  @override
  String get account => 'ਅਕਾਊਂਟ';

  @override
  String get appSettings => 'ਐਪ ਸੈਟਿੰਗਜ਼';

  @override
  String get themes => 'ਥੀਮਜ਼';

  @override
  String get about => 'ਰੇਜ਼ੋਨੇਟ ਬਾਰੇ';

  @override
  String get other => 'ਹੋਰ';

  @override
  String get contribute => 'ਯੋਗਦਾਨ ਕਰੋ';

  @override
  String get appPreferences => 'ਐਪ ਪਸੰਦ';

  @override
  String get features => 'ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ';

  @override
  String get featuresDescription =>
      'ਜਿਹੜੀਆਂ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਤੁਸੀਂ ਨਹੀਂ ਵਰਤਦੇ, ਉਹ ਬੰਦ ਕਰ ਦਿਓ। ਜਦੋਂ ਤੱਕ ਤੁਸੀਂ ਉਨ੍ਹਾਂ ਨੂੰ ਦੁਬਾਰਾ ਚਾਲੂ ਨਹੀਂ ਕਰਦੇ, ਉਹ ਇਸ ਡਿਵਾਈਸ ਉੱਤੇ ਲੁਕੀਆਂ ਰਹਿਣਗੀਆਂ।';

  @override
  String get pairChatFeatureDescription =>
      'ਕਿਸੇ ਰੈਂਡਮ ਜਾਂ ਚੁਣੇ ਹੋਏ ਯੂਜ਼ਰ ਨਾਲ ਆਹਮੋ-ਸਾਹਮਣੇ ਵੌਇਸ ਚੈਟ।';

  @override
  String get liveChapterFeatureDescription =>
      'ਸਰੋਤਿਆਂ ਸਾਹਮਣੇ ਕਹਾਣੀ ਦਾ ਅਧਿਆਇ ਲਾਈਵ ਰਿਕਾਰਡ ਕਰੋ, ਅਤੇ ਹੋਰਾਂ ਵੱਲੋਂ ਹੋਸਟ ਕੀਤੇ ਅਧਿਆਇਆਂ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ।';

  @override
  String get transcriptionModel => 'ਟ੍ਰਾਂਸਕ੍ਰਿਪਸ਼ਨ ਮਾਡਲ';

  @override
  String get transcriptionModelDescription =>
      'ਵਾਇਸ ਟ੍ਰਾਂਸਕ੍ਰਿਪਸ਼ਨ ਲਈ AI ਮਾਡਲ ਚੁਣੋ। ਵੱਡੇ ਮਾਡਲ ਵਧੇਰੇ ਸਟੀਕ ਹਨ ਪਰ ਹੌਲੇ ਹਨ ਅਤੇ ਵਧੇਰੇ ਸਟੋਰੇਜ ਦੀ ਲੋੜ ਹੁੰਦੀ ਹੈ।';

  @override
  String get whisperModelTiny => 'ਟਾਈਨੀ';

  @override
  String get whisperModelTinyDescription => 'ਸਭ ਤੋਂ ਤੇਜ਼, ਘੱਟ ਸਟੀਕ (~39 MB)';

  @override
  String get whisperModelBase => 'ਬੇਸ';

  @override
  String get whisperModelBaseDescription => 'ਸੰਤੁਲਿਤ ਗਤੀ ਅਤੇ ਸਟੀਕਤਾ (~74 MB)';

  @override
  String get whisperModelSmall => 'ਸਮਾਲ';

  @override
  String get whisperModelSmallDescription => 'ਚੰਗੀ ਸਟੀਕਤਾ, ਹੌਲਾ (~244 MB)';

  @override
  String get whisperModelMedium => 'ਮੀਡੀਅਮ';

  @override
  String get whisperModelMediumDescription => 'ਉੱਚ ਸਟੀਕਤਾ, ਹੌਲਾ (~769 MB)';

  @override
  String get whisperModelLargeV1 => 'ਲਾਰਜ V1';

  @override
  String get whisperModelLargeV1Description =>
      'ਸਭ ਤੋਂ ਵਧੇਰੇ ਸਟੀਕ, ਸਭ ਤੋਂ ਹੌਲਾ (~1.55 GB)';

  @override
  String get whisperModelLargeV2 => 'ਲਾਰਜ V2';

  @override
  String get whisperModelLargeV2Description =>
      'ਉੱਚ ਸਟੀਕਤਾ ਨਾਲ ਵਧੀਆ ਵੱਡਾ ਮਾਡਲ (~1.55 GB)';

  @override
  String get modelDownloadInfo =>
      'ਮਾਡਲ ਪਹਿਲੀ ਵਾਰ ਵਰਤਣ \'ਤੇ ਡਾਊਨਲੋਡ ਹੋ ਜਾਂਦੇ ਹਨ। ਅਸੀਂ ਬੇਸ, ਸਮਾਲ ਜਾਂ ਮੀਡੀਅਮ ਵਰਤਣ ਦੀ ਸਿਫਾਰਸ਼ ਕਰਦੇ ਹਾਂ। ਵੱਡੇ ਮਾਡਲ ਲਈ ਬਹੁਤ ਉੱਚ-ਅੰਤ ਡਿਵਾਈਸ ਦੀ ਲੋੜ ਹੁੰਦੀ ਹੈ।';

  @override
  String get logOut => 'ਲੌਗ ਆਉਟ';

  @override
  String get participants => 'ਭਾਗੀਦਾਰ';

  @override
  String get delete => 'ਡਿਲੀਟ';

  @override
  String get leave => 'ਛੱਡੋ';

  @override
  String get leaveButton => 'ਛੱਡੋ';

  @override
  String get findingRandomPartner => 'ਤੁਹਾਡੇ ਲਈ ਇੱਕ ਰੈਂਡਮ ਭਾਗੀਦਾਰ ਲੱਭ ਰਹੇ ਹਾਂ';

  @override
  String get quickFact => 'ਤੁਰੰਤ ਤੱਥ';

  @override
  String get cancel => 'ਕੈਂਸਲ';

  @override
  String get hide => 'ਲੁਕਾਓ';

  @override
  String get removeRoom => 'ਰੂਮ ਹਟਾਓ';

  @override
  String get removeRoomFromList => 'ਲਿਸਟ ਤੋਂ ਰੂਮ ਹਟਾਓ';

  @override
  String get removeRoomConfirmation => 'ਕੀ ਤੁਸੀਂ ਇਹ ਰੂਮ ਹਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get completeYourProfile => 'ਆਪਣੀ ਪ੍ਰੋਫਾਈਲ ਪੂਰੀ ਕਰੋ';

  @override
  String get uploadProfilePicture => 'ਪ੍ਰੋਫਾਈਲ ਪਿਕਚਰ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get enterValidName => 'ਵੈਧ ਨਾਮ ਦਾਖਲ ਕਰੋ';

  @override
  String get name => 'ਨਾਮ';

  @override
  String get username => 'ਯੂਜ਼ਰਨੇਮ';

  @override
  String get enterValidDOB => 'ਠੀक ਜਨਮ ਤਾਰੀਖ ਦਾਖਲ ਕਰੋ';

  @override
  String get dateOfBirth => 'ਜਨਮ ਤਾਰੀਖ';

  @override
  String get forgotPassword => 'ਪਾਸਵਰਡ ਭੁੱਲ ਗਏ?';

  @override
  String get next => 'ਅੱਗੇ';

  @override
  String get noStoriesExist => 'ਕੋਈ ਕਹਾਣੀ ਹਾਲੇ ਮੌਜੂਦ ਨਹੀਂ ਹੈ';

  @override
  String get enterVerificationCode => 'ਆਪਣਾ\nਵੇਰੀਫਿਕੇਸ਼ਨ ਕੋਡ ਦਾਖਲ ਕਰੋ';

  @override
  String get verificationCodeSent => 'ਅਸੀਂ 6-ਅੰਕਾਂ ਦਾ ਕੋਡ ਭੇਜਿਆ ਹੈ\n';

  @override
  String get verificationComplete => 'ਵੇਰੀਫਿਕੇਸ਼ਨ ਪੂਰਾ ਹੋ ਗਿਆ';

  @override
  String get verificationCompleteMessage =>
      'ਵਧਾਈ ਹੋ! ਤੁਹਾਡੀ ਈਮੇਲ ਵੇਰੀਫਾਈ ਹੋ ਗਈ ਹੈ';

  @override
  String get verificationFailed => 'ਵੇਰੀਫਿਕੇਸ਼ਨ ਅਸਫਲ ਹੋ ਗਿਆ';

  @override
  String get otpMismatch => 'OTP ਮਿਲਦਾ ਨਹੀਂ, ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get otpResent => 'OTP ਮੁੜ ਭੇਜਿਆ ਗਿਆ';

  @override
  String get requestNewCode => 'ਨਵਾਂ ਕੋਡ ਮੰਗੋ';

  @override
  String get requestNewCodeIn => 'ਨਵਾਂ ਕੋਡ ਮੰਗਣ ਲਈ ਉਡੀਕ ਕਰੋ';

  @override
  String get clickPictureCamera => 'ਕੈਮਰਾ ਨਾਲ ਫੋਟੋ ਲਓ';

  @override
  String get pickImageGallery => 'ਗੈਲਰੀ ਤੋਂ ਚਿੱਤਰ ਚੁਣੋ';

  @override
  String get deleteMyAccount => 'ਮੇਰਾ ਅਕਾਊਂਟ ਹਟਾਓ';

  @override
  String get createNewRoom => 'ਨਵਾਂ ਰੂਮ ਬਣਾਓ';

  @override
  String get pleaseEnterScheduledDateTime =>
      'ਕਿਰਪਾ ਕਰਕੇ ਨਿਰਧਾਰਤ ਤਾਰੀਖ ਅਤੇ ਸਮਾਂ ਦਾਖਲ ਕਰੋ';

  @override
  String get scheduleDateTimeLabel => 'ਨਿਰਧਾਰਤ ਤਾਰੀਖ ਅਤੇ ਸਮਾਂ';

  @override
  String get enterTags => 'ਟੈਗ ਦਾਖਲ ਕਰੋ';

  @override
  String get joinCommunity => 'ਕਮਿਊਨਿਟੀ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ';

  @override
  String get followUsOnX => 'X \'ਤੇ ਸਾਡਾ ਪਾਲਣਾ ਕਰੋ';

  @override
  String get joinDiscordServer => 'Discord ਸਰਵਰ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ';

  @override
  String get noLyrics => 'ਕੋਈ ਲਿਰਿਕਸ ਨਹੀਂ';

  @override
  String noStoriesInCategory(String categoryName) {
    return '$categoryName ਸ਼੍ਰੇਣੀ ਵਿੱਚ ਕੋਈ ਕਹਾਣੀ ਨਹੀਂ';
  }

  @override
  String get newChapters => 'ਨਵੇਂ ਅਧਿਆਇ';

  @override
  String get helpToGrow => 'ਵਧਣ ਵਿੱਚ ਮਦਦ ਕਰੋ';

  @override
  String get share => 'ਸਾਂਝਾ ਕਰੋ';

  @override
  String get rate => 'ਰੇਟ ਕਰੋ';

  @override
  String get aboutResonate => 'ਰੇਜ਼ੋਨੇਟ ਬਾਰੇ';

  @override
  String get description => 'ਵਰਣਨ';

  @override
  String get confirm => 'ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get classic => 'ਕਲਾਸਿਕ';

  @override
  String get time => 'ਸਮਾਂ';

  @override
  String get vintage => 'ਵਿੰਟੇਜ';

  @override
  String get amber => 'ਐਂਬਰ';

  @override
  String get forest => 'ਫਾਰਸਟ';

  @override
  String get cream => 'ਕਰੀਮ';

  @override
  String get none => 'ਕੋਈ ਨਹੀਂ';

  @override
  String checkOutGitHub(String url) {
    return 'ਸਾਡਾ GitHub ਰੈਪੋ ਦੇਖੋ: $url';
  }

  @override
  String get aossie => 'AOSSIE';

  @override
  String get aossieLogo => 'AOSSIE ਲੋਗੋ';

  @override
  String get errorLoadPackageInfo => 'ਪੈਕੇਜ ਜਾਣਕਾਰੀ ਲੋਡ ਕਰਨ ਵਿੱਚ ਗਲਤੀ';

  @override
  String get searchFailed => 'ਖੋਜ ਅਸਫਲ ਰਹੀ';

  @override
  String get updateAvailable => 'ਅੱਪਡੇਟ ਉਪਲਬਧ ਹੈ';

  @override
  String get newVersionAvailable => 'ਨਵਾਂ ਵਰਜਨ ਉਪਲਬਧ ਹੈ';

  @override
  String get upToDate => 'ਅੱਪ-ਟੂ-ਡੇਟ';

  @override
  String get latestVersion => 'ਨਵਾਂ ਵਰਜਨ';

  @override
  String get profileCreatedSuccessfully => 'ਪ੍ਰੋਫਾਈਲ ਸਫਲਤਾਪੂਰਵਕ ਬਣਾਈ ਗਈ';

  @override
  String get invalidScheduledDateTime => 'ਅਵੈਧ ਨਿਰਧਾਰਤ ਤਾਰੀਖ/ਸਮਾਂ';

  @override
  String get scheduledDateTimePast => 'ਨਿਰਧਾਰਤ ਤਾਰੀਖ/ਸਮਾਂ ਪਿਛਲੇ ਸਮੇਂ ਵਿੱਚ ਹੈ';

  @override
  String get joinRoom => 'ਰੂਮ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ';

  @override
  String get unknownUser => 'ਅਣਜਾਣ ਯੂਜ਼ਰ';

  @override
  String get canceled => 'ਰੱਦ ਕੀਤਾ ਗਿਆ';

  @override
  String get english => 'ਅੰਗਰੇਜ਼ੀ';

  @override
  String get emailVerificationRequired => 'ਈਮੇਲ ਵੈਰੀਫਿਕੇਸ਼ਨ ਲਾਜ਼ਮੀ ਹੈ';

  @override
  String get verify => 'ਵੇਰੀਫਾਈ ਕਰੋ';

  @override
  String get audioRoom => 'ਆਡੀਓ ਰੂਮ';

  @override
  String toRoomAction(String action) {
    return 'ਰੂਮ ਨੂੰ $action ਕਰਨ ਲਈ';
  }

  @override
  String get mailSentMessage => 'ਮੇਲ ਭੇਜੀ ਗਈ';

  @override
  String get disconnected => 'ਡਿਸਕਨੈਕਟ ਕੀਤਾ ਗਿਆ';

  @override
  String get micOn => 'ਮਾਈਕ ਚਾਲੂ';

  @override
  String get endChat => 'ਚੈਟ ਖਤਮ ਕਰੋ';

  @override
  String get monthJan => 'ਜਨਵਰੀ';

  @override
  String get monthFeb => 'ਫਰਵਰੀ';

  @override
  String get monthMar => 'ਮਾਰਚ';

  @override
  String get monthApr => 'ਅਪ੍ਰੈਲ';

  @override
  String get monthMay => 'ਮਈ';

  @override
  String get monthJun => 'ਜੂਨ';

  @override
  String get monthJul => 'ਜੁਲਾਈ';

  @override
  String get monthAug => 'ਅਗਸਤ';

  @override
  String get monthSep => 'ਸਤੰਬਰ';

  @override
  String get monthOct => 'ਅਕਤੂਬਰ';

  @override
  String get monthNov => 'ਨਵੰਬਰ';

  @override
  String get monthDec => 'ਦਸੰਬਰ';

  @override
  String get register => 'ਰਜਿਸਟਰ ਕਰੋ';

  @override
  String get newToResonate => 'ਰੇਜ਼ੋਨੇਟ ਲਈ ਨਵੇਂ ਹੋ?';

  @override
  String get alreadyHaveAccount => 'ਪਹਿਲਾਂ ਤੋਂ ਅਕਾਊਂਟ ਹੈ?';

  @override
  String get checking => 'ਚੈੱਕ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get forgotPasswordMessage => 'ਪਾਸਵਰਡ ਭੁੱਲ ਗਏ?';

  @override
  String get usernameUnavailable => 'ਯੂਜ਼ਰਨੇਮ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get usernameInvalidOrTaken =>
      'ਯੂਜ਼ਰਨੇਮ ਗਲਤ ਜਾਂ ਪਹਿਲਾਂ ਤੋਂ ਲਿਆ ਹੋਇਆ ਹੈ';

  @override
  String get otpResentMessage => 'OTP ਮੁੜ ਭੇਜਿਆ ਗਿਆ';

  @override
  String get connectionError => 'ਕਨੈਕਸ਼ਨ ਵਿੱਚ ਗਲਤੀ';

  @override
  String get seconds => 'ਸਕਿੰਟ';

  @override
  String get unsavedChangesWarning => 'ਅਸੁਰੱਖਿਅਤ ਤਬਦੀਲੀਆਂ ਚੇਤਾਵਨੀ';

  @override
  String get deleteAccountPermanent => 'ਅਕਾਊਂਟ ਸਥਾਈ ਤੌਰ \'ਤੇ ਹਟਾਓ';

  @override
  String get deleteAccountFailed =>
      'ਤੁਹਾਡਾ ਅਕਾਊਂਟ ਹਟਾਇਆ ਨਹੀਂ ਜਾ ਸਕਿਆ। ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get giveGreatName => 'ਵਧੀਆ ਨਾਮ ਦਿਓ';

  @override
  String get joinCommunityDescription =>
      'ਰੇਜ਼ੋਨੇਟ ਕਮਿਊਨਿਟੀ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ ਅਤੇ ਵਧੋ!';

  @override
  String get resonateDescription =>
      'ਰੇਜ਼ੋਨੇਟ ਇੱਕ ਸੋਸ਼ਲ ਮੀਡੀਆ ਪਲੇਟਫਾਰਮ ਹੈ, ਜਿੱਥੇ ਹਰ ਆਵਾਜ਼ ਦੀ ਕਦਰ ਕੀਤੀ ਜਾਂਦੀ ਹੈ। ਆਪਣੇ ਵਿਚਾਰ, ਕਹਾਣੀਆਂ ਅਤੇ ਤਜ਼ਰਬੇ ਹੋਰਾਂ ਨਾਲ ਸਾਂਝੇ ਕਰੋ। ਆਪਣੀ ਆਡੀਓ ਯਾਤਰਾ ਹੁਣ ਸ਼ੁਰੂ ਕਰੋ। ਵੱਖ-ਵੱਖ ਚਰਚਾਵਾਂ ਅਤੇ ਵਿਸ਼ਿਆਂ ਵਿੱਚ ਡੁੱਬੋ। ਉਹ ਰੂਮ ਲੱਭੋ ਜੋ ਤੁਹਾਡੇ ਨਾਲ ਗੂੰਝਦੇ ਹਨ ਅਤੇ ਕਮਿਊਨਿਟੀ ਦਾ ਹਿੱਸਾ ਬਣੋ। ਗੱਲਬਾਤ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ! ਰੂਮ ਖੋਜੋ, ਦੋਸਤਾਂ ਨਾਲ ਜੁੜੋ, ਅਤੇ ਦੁਨੀਆਂ ਨਾਲ ਆਪਣੀ ਆਵਾਜ਼ ਸਾਂਝੀ ਕਰੋ।';

  @override
  String get resonateFullDescription => 'ਰੇਜ਼ੋਨੇਟ - ਗੱਲਾਂ ਦੀ ਦੁਨੀਆ!';

  @override
  String get stable => 'ਸਥਿਰ';

  @override
  String get usernameCharacterLimit => 'ਯੂਜ਼ਰਨੇਮ ਅੱਖਰ ਸੀਮਾ';

  @override
  String get submit => 'ਸਬਮਿਟ ਕਰੋ';

  @override
  String get rateYourExperience => 'ਆਪਣੇ ਅਨੁਭਵ ਨੂੰ ਰੇਟ ਕਰੋ';

  @override
  String get anonymous => 'ਅਗਿਆਤ';

  @override
  String get noSearchResults => 'ਕੋਈ ਖੋਜ ਨਤੀਜੇ ਨਹੀਂ';

  @override
  String get searchRooms => 'ਰੂਮ ਖੋਜੋ';

  @override
  String get searchingRooms => 'ਰੂਮ ਖੋਜੇ ਜਾ ਰਹੇ ਹਨ...';

  @override
  String get clearSearch => 'ਖੋਜ ਸਾਫ਼ ਕਰੋ';

  @override
  String get searchError => 'ਖੋਜ ਵਿੱਚ ਗਲਤੀ';

  @override
  String get searchRoomsError => 'ਰੂਮ ਖੋਜਣ ਵਿੱਚ ਗਲਤੀ';

  @override
  String get searchUpcomingRoomsError => 'ਆਉਣ ਵਾਲੇ ਰੂਮ ਖੋਜਣ ਵਿੱਚ ਗਲਤੀ';

  @override
  String get search => 'ਖੋਜੋ';

  @override
  String get clear => 'ਸਾਫ਼ ਕਰੋ';

  @override
  String shareRoomMessage(
    String roomName,
    String roomDescription,
    int participants,
    String link,
  ) {
    return 'ਇਸ ਸ਼ਾਨਦਾਰ ਰੂਮ ਨੂੰ ਦੇਖੋ: $roomName!\n\n📖 ਵੇਰਵਾ: $roomDescription\n👥 ਹੁਣੇ $participants ਲੋਕ ਜੁੜ ਚੁੱਕੇ ਹਨ!\n\n🔗 $link';
  }

  @override
  String participantsCount(int count) {
    return '$count ਭਾਗੀਦਾਰ';
  }

  @override
  String get join => 'ਸ਼ਾਮਲ ਹੋਵੋ';

  @override
  String get returnToRoom => 'ਵਾਪਸ ਜਾਓ';

  @override
  String get invalidTags => 'ਅਵੈਧ ਟੈਗ';

  @override
  String get cropImage => 'ਚਿੱਤਰ ਕੱਟੋ';

  @override
  String get profileSavedSuccessfully => 'ਪ੍ਰੋਫਾਈਲ ਸਫਲਤਾਪੂਰਵਕ ਸੰਭਾਲੀ ਗਈ';

  @override
  String get profileUpdatedSuccessfully => 'ਪ੍ਰੋਫਾਈਲ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਡੇਟ ਹੋਈ';

  @override
  String get profileUpToDate => 'ਪ੍ਰੋਫਾਈਲ ਅੱਪ-ਟੂ-ਡੇਟ ਹੈ';

  @override
  String get noChangesToSave => 'ਸੰਭਾਲਣ ਲਈ ਕੋਈ ਤਬਦੀਲੀਆਂ ਨਹੀਂ';

  @override
  String get connectionFailed => 'ਕਨੈਕਸ਼ਨ ਅਸਫਲ';

  @override
  String get unableToJoinRoom => 'ਰੂਮ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਣ ਵਿੱਚ ਅਸਮਰਥ';

  @override
  String get connectionLost => 'ਕਨੈਕਸ਼ਨ ਖਤਮ ਹੋ ਗਿਆ';

  @override
  String get unableToReconnect => 'ਮੁੜ-ਕਨੈਕਟ ਕਰਨ ਵਿੱਚ ਅਸਮਰਥ';

  @override
  String get invalidFormat => 'ਅਵੈਧ ਫਾਰਮੈਟ';

  @override
  String get usernameAlphanumeric => 'ਯੂਜ਼ਰਨੇਮ ਅਲਫਾ-ਨਿਊਮੈਰਿਕ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get userProfileCreatedSuccessfully =>
      'ਯੂਜ਼ਰ ਪ੍ਰੋਫਾਈਲ ਸਫਲਤਾਪੂਰਵਕ ਬਣਾਈ ਗਈ';

  @override
  String get emailVerificationMessage => 'ਈਮੇਲ ਵੈਰੀਫਿਕੇਸ਼ਨ ਸੁਨੇਹਾ';

  @override
  String addNewChaptersToStory(String storyName) {
    return '$storyName ਵਿੱਚ ਨਵੇਂ ਅਧਿਆਇ ਜੋੜੋ';
  }

  @override
  String get currentChapters => 'ਮੌਜੂਦਾ ਅਧਿਆਇ';

  @override
  String get sourceCodeOnGitHub => 'ਗਿਥੁਬ ਤੇ ਸਰੋਤ ਕੋਡ';

  @override
  String get createAChapter => 'ਅਧਿਆਇ ਬਣਾਓ';

  @override
  String get chapterTitle => 'ਅਧਿਆਇ ਸਿਰਲੇਖ';

  @override
  String get aboutRequired => '\'ਬਾਰੇ\' ਲਾਜ਼ਮੀ ਹੈ';

  @override
  String get changeCoverImage => 'ਕਵਰ ਚਿੱਤਰ ਬਦਲੋ';

  @override
  String get uploadAudioFile => 'ਆਡੀਓ ਫਾਈਲ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get uploadLyricsFile => 'ਲਿਰਿਕਸ ਫਾਈਲ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get createChapter => 'ਅਧਿਆਇ ਬਣਾਓ';

  @override
  String audioFileSelected(String fileName) {
    return 'ਆਡੀਓ ਫਾਈਲ ਚੁਣੀ ਗਈ';
  }

  @override
  String lyricsFileSelected(String fileName) {
    return 'ਲਿਰਿਕਸ ਫਾਈਲ ਚੁਣੀ ਗਈ';
  }

  @override
  String get fillAllRequiredFields => 'ਸਾਰੇ ਲਾਜ਼ਮੀ ਖੇਤਰ ਭਰੋ';

  @override
  String get scheduled => 'ਨਿਰਧਾਰਤ';

  @override
  String get ok => 'ਠੀਕ ਹੈ';

  @override
  String get roomDescriptionOptional => 'ਰੂਮ ਵਰਣਨ ਵਿਕਲਪਿਕ ਹੈ';

  @override
  String get deleteAccount => 'ਅਕਾਊਂਟ ਹਟਾਓ';

  @override
  String get createYourStory => 'ਆਪਣੀ ਕਹਾਣੀ ਬਣਾਓ';

  @override
  String get titleRequired => 'ਸਿਰਲੇਖ ਲਾਜ਼ਮੀ ਹੈ';

  @override
  String get category => 'ਸ਼੍ਰੇਣੀ';

  @override
  String get addChapter => 'ਅਧਿਆਇ ਜੋੜੋ';

  @override
  String get createStory => 'ਕਹਾਣੀ ਬਣਾਓ';

  @override
  String get fillAllRequiredFieldsAndChapter =>
      'ਸਾਰੇ ਲਾਜ਼ਮੀ ਖੇਤਰ ਅਤੇ ਅਧਿਆਇ ਭਰੋ';

  @override
  String get toConfirmType => 'ਪੁਸ਼ਟੀ ਕਰਨ ਲਈ ਟਾਈਪ ਕਰੋ';

  @override
  String get inTheBoxBelow => 'ਹੇਠਾਂ ਵਾਲੇ ਬਾਕਸ ਵਿੱਚ';

  @override
  String get iUnderstandDeleteMyAccount =>
      'ਮੈਂ ਸਮਝਦਾ ਹਾਂ ਕਿ ਮੇਰਾ ਅਕਾਊਂਟ ਹਟਾ ਦਿੱਤਾ ਜਾਵੇਗਾ';

  @override
  String get whatDoYouWantToListenTo => 'ਤੁਸੀਂ ਕੀ ਸੁਣਨਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get categories => 'ਸ਼੍ਰੇਣੀਆਂ';

  @override
  String get stories => 'ਕਹਾਣੀਆਂ';

  @override
  String get someSuggestions => 'ਕੁਝ ਸੁਝਾਵ';

  @override
  String get getStarted => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get skip => 'ਛੱਡੋ';

  @override
  String get welcomeToResonate => 'ਰੇਜ਼ੋਨੇਟ ਵਿੱਚ ਤੁਹਾਡਾ ਸੁਆਗਤ ਹੈ';

  @override
  String get exploreDiverseConversations => 'ਵੱਖ-ਵੱਖ ਗੱਲਬਾਤਾਂ ਦੀ ਖੋਜ ਕਰੋ';

  @override
  String get yourVoiceMatters => 'ਤੁਹਾਡੀ ਆਵਾਜ਼ ਮਹੱਤਵਪੂਰਨ ਹੈ';

  @override
  String get joinConversationExploreRooms => 'ਗੱਲਬਾਤ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ, ਰੂਮ ਖੋਜੋ';

  @override
  String get diveIntoDiverseDiscussions => 'ਵੱਖ-ਵੱਖ ਚਰਚਾਵਾਂ ਵਿੱਚ ਡੁੱਬੋ';

  @override
  String get atResonateEveryVoiceValued =>
      'ਰੇਜ਼ੋਨੇਟ \'ਤੇ ਹਰ ਆवਾਜ਼ ਦੀ ਕਦਰ ਕੀਤੀ ਜਾਂਦੀ ਹੈ';

  @override
  String get notifications => 'ਨੋਟੀਫਿਕੇਸ਼ਨ';

  @override
  String taggedYouInUpcomingRoom(String username, String subject) {
    return '$username ਨੇ ਤੁਹਾਨੂੰ ਇੱਕ ਆਉਣ ਵਾਲੇ ਰੂਮ ਵਿੱਚ ਟੈਗ ਕੀਤਾ: $subject';
  }

  @override
  String taggedYouInRoom(String username, String subject) {
    return '$username ਨੇ ਤੁਹਾਨੂੰ ਇੱਕ ਰੂਮ ਵਿੱਚ ਟੈਗ ਕੀਤਾ: $subject';
  }

  @override
  String likedYourStory(String username, String subject) {
    return '$username ਨੇ ਤੁਹਾਡੀ ਕਹਾਣੀ ਨੂੰ ਪਸੰਦ ਕੀਤਾ: $subject';
  }

  @override
  String subscribedToYourRoom(String username, String subject) {
    return '$username ਨੇ ਤੁਹਾਡੇ ਰੂਮ ਨੂੰ ਸਬਸਕ੍ਰਾਈਬ ਕੀਤਾ: $subject';
  }

  @override
  String startedFollowingYou(String username) {
    return '$username ਨੇ ਤੁਹਾਨੂੰ ਫਾਲੋ ਕਰਨਾ ਸ਼ੁਰੂ ਕੀਤਾ';
  }

  @override
  String get youHaveNewNotification => 'ਤੁਹਾਨੂੰ ਨਵੀਂ ਨੋਟੀਫਿਕੇਸ਼ਨ ਮਿਲੀ ਹੈ';

  @override
  String get hangOnGoodThingsTakeTime =>
      'ਇੰਤਜ਼ਾਰ ਕਰੋ, ਚੰਗੀਆਂ ਚੀਜ਼ਾਂ ਸਮਾਂ ਲੈਂਦੀਆਂ ਹਨ';

  @override
  String get resonateOpenSourceProject => 'ਰੇਜ਼ੋਨੇਟ ਖੁੱਲਾ ਸਰੋਤ ਪ੍ਰੋਜੈਕਟ ਹੈ';

  @override
  String get end => 'ਅੰਤ';

  @override
  String get saveChanges => 'ਤਬਦੀਲੀਆਂ ਸੰਭਾਲੋ';

  @override
  String get discard => 'ਅਣਡਿੱਠਾ ਕਰੋ';

  @override
  String get save => 'ਸੰਭਾਲੋ';

  @override
  String get changeProfilePicture => 'ਪ੍ਰੋਫਾਈਲ ਚਿੱਤਰ ਬਦਲੋ';

  @override
  String get camera => 'ਕੈਮਰਾ';

  @override
  String get gallery => 'ਗੈਲਰੀ';

  @override
  String get remove => 'ਹਟਾਓ';

  @override
  String created(String date) {
    return 'ਬਣਾਇਆ ਗਿਆ: $date';
  }

  @override
  String get chapters => 'ਅਧਿਆਇ';

  @override
  String get deleteStory => 'ਕਹਾਣੀ ਹਟਾਓ';

  @override
  String createdBy(String creatorName) {
    return '$creatorName ਦੁਆਰਾ ਬਣਾਇਆ ਗਿਆ';
  }

  @override
  String get start => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get unsubscribe => 'ਅਣ-ਸਬਸਕ੍ਰਾਈਬ ਕਰੋ';

  @override
  String get subscribe => 'ਸਬਸਕ੍ਰਾਈਬ ਕਰੋ';

  @override
  String storyCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'drama': 'ਨਾਟਕ',
      'comedy': 'ਹਾਸਿਆਸਪਦ',
      'horror': 'ਭਿਆਨਕ',
      'romance': 'ਰੋਮਾਂਟਿਕ',
      'thriller': 'ਥ੍ਰਿਲਰ',
      'spiritual': 'ਆਧਿਆਤਮਿਕ',
      'other': 'ਹੋਰ',
    });
    return '$_temp0';
  }

  @override
  String chooseTheme(String category) {
    return 'ਥੀਮ ਚੁਣੋ';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮਿੰਟ ਪਹਿਲਾਂ',
      one: '1 ਮਿੰਟ ਪਹਿਲਾਂ',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਘੰਟੇ ਪਹਿਲਾਂ',
      one: '1 ਘੰਟਾ ਪਹਿਲਾਂ',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦਿਨ ਪਹਿਲਾਂ',
      one: '1 ਦਿਨ ਪਹਿਲਾਂ',
    );
    return '$_temp0';
  }

  @override
  String get by => 'ਦੁਆਰਾ';

  @override
  String get likes => 'ਪਸੰਦ';

  @override
  String get lengthMinutes => 'ਮਿੰਟ ਲੰਬਾਈ';

  @override
  String get requiredField => 'ਲਾਜ਼ਮੀ ਖੇਤਰ';

  @override
  String get onlineUsers => 'ਆਨਲਾਈਨ ਯੂਜ਼ਰ';

  @override
  String get noOnlineUsers => 'ਕੋਈ ਆਨਲਾਈਨ ਯੂਜ਼ਰ ਨਹੀਂ';

  @override
  String get chooseUser => 'ਯੂਜ਼ਰ ਚੁਣੋ';

  @override
  String get quickMatch => 'ਤੁਰੰਤ ਮੇਲ';

  @override
  String get story => 'ਕਹਾਣੀ';

  @override
  String get user => 'ਯੂਜ਼ਰ';

  @override
  String get following => 'ਫਾਲੋ ਕਰ ਰਹੇ ਹੋ';

  @override
  String get followers => 'ਫਾਲੋਅਰ';

  @override
  String get stars => 'ਸਿਤਾਰੇ';

  @override
  String get friendRequests => 'ਦੋਸਤ ਅਰਜ਼ੀਆਂ';

  @override
  String get friendRequestSent => 'ਦੋਸਤ ਅਰਜ਼ੀ ਭੇਜੀ ਗਈ';

  @override
  String friendRequestSentTo(String username) {
    return 'ਤੁਹਾਡੀ ਦੋਸਤ ਅਰਜ਼ੀ $username ਨੂੰ ਭੇਜੀ ਗਈ ਹੈ';
  }

  @override
  String get friendRequestCancelled => 'ਦੋਸਤ ਅਰਜ਼ੀ ਰੱਦ ਕੀਤੀ ਗਈ';

  @override
  String friendRequestCancelledTo(String username) {
    return 'ਤੁਹਾਡੀ $username ਨੂੰ ਭੇਜੀ ਦੋਸਤ ਅਰਜ਼ੀ ਰੱਦ ਕਰ ਦਿੱਤੀ ਗਈ ਹੈ';
  }

  @override
  String get requested => 'ਅਰਜ਼ੀ ਕੀਤੀ';

  @override
  String get friends => 'ਦੋਸਤ';

  @override
  String get addFriend => 'ਦੋਸਤ ਜੋੜੋ';

  @override
  String get friendRequestAccepted => 'ਦੋਸਤ ਅਰਜ਼ੀ ਮਨਜ਼ੂਰ ਹੋਈ';

  @override
  String friendRequestAcceptedTo(String username) {
    return 'ਤੁਸੀਂ $username ਦੀ ਦੋਸਤ ਅਰਜ਼ੀ ਮਨਜ਼ੂਰ ਕਰ ਲਈ ਹੈ';
  }

  @override
  String get friendRequestDeclined => 'ਦੋਸਤ ਅਰਜ਼ੀ ਅਸਵੀਕਾਰ ਕੀਤੀ ਗਈ';

  @override
  String friendRequestDeclinedTo(String username) {
    return 'ਤੁਸੀਂ $username ਦੀ ਦੋਸਤ ਅਰਜ਼ੀ ਅਸਵੀਕਾਰ ਕਰ ਦਿੱਤੀ ਹੈ';
  }

  @override
  String get accept => 'ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String get callDeclined => 'ਕਾਲ ਅਸਵੀਕਾਰ ਕੀਤੀ ਗਈ';

  @override
  String callDeclinedTo(String username) {
    return '$username ਨੇ ਕਾਲ ਅਸਵੀਕਾਰ ਕਰ ਦਿੱਤੀ';
  }

  @override
  String get checkForUpdates => 'ਅੱਪਡੇਟ ਲਈ ਚੈੱਕ ਕਰੋ';

  @override
  String get updateNow => 'ਹੁਣ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get updateLater => 'ਬਾਅਦ ਵਿੱਚ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get updateSuccessful => 'ਅੱਪਡੇਟ ਸਫਲ';

  @override
  String get updateSuccessfulMessage => 'ਅੱਪਡੇਟ ਸਫਲਤਾਪੂਰਵਕ ਹੋ ਗਿਆ';

  @override
  String get updateCancelled => 'ਅੱਪਡੇਟ ਰੱਦ ਕੀਤਾ ਗਿਆ';

  @override
  String get updateCancelledMessage => 'ਅੱਪਡੇਟ ਰੱਦ ਹੋ ਗਿਆ';

  @override
  String get updateFailed => 'ਅੱਪਡੇਟ ਅਸਫਲ';

  @override
  String get updateFailedMessage => 'ਅੱਪਡੇਟ ਅਸਫਲ ਹੋ ਗਿਆ';

  @override
  String get updateError => 'ਅੱਪਡੇਟ ਵਿੱਚ ਗਲਤੀ';

  @override
  String get updateErrorMessage => 'ਅੱਪਡੇਟ ਵਿੱਚ ਗਲਤੀ ਆਈ';

  @override
  String get platformNotSupported => 'ਪਲੇਟਫਾਰਮ ਸਹਾਇਕ ਨਹੀਂ ਹੈ';

  @override
  String get platformNotSupportedMessage => 'ਇਹ ਪਲੇਟਫਾਰਮ ਸਹਾਇਕ ਨਹੀਂ ਹੈ';

  @override
  String get updateCheckFailed => 'ਅੱਪਡੇਟ ਚੈੱਕ ਅਸਫਲ';

  @override
  String get updateCheckFailedMessage => 'ਅੱਪਡੇਟ ਚੈੱਕ ਕਰਨ ਵਿੱਚ ਅਸਫਲਤਾ';

  @override
  String get upToDateTitle => 'ਅੱਪ-ਟੂ-ਡੇਟ';

  @override
  String get upToDateMessage => 'ਐਪ ਅੱਪ-ਟੂ-ਡੇਟ ਹੈ';

  @override
  String get updateAvailableTitle => 'ਅੱਪਡੇਟ ਉਪਲਬਧ';

  @override
  String get updateAvailableMessage => 'ਨਵਾਂ ਅੱਪਡੇਟ ਉਪਲਬਧ ਹੈ';

  @override
  String get updateFeaturesImprovement => 'ਅੱਪਡੇਟ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਅਤੇ ਸੁਧਾਰ';

  @override
  String get failedToRemoveRoom => 'ਰੂਮ ਹਟਾਉਣ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get failedToCreateRoom => 'ਰੂਮ ਬਣਾਉਣ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get roomChat => 'ਰੂਮ ਚੈਟ';

  @override
  String get failedToResend => 'ਮੁੜ ਭੇਜਣ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get edited => ' (ਸੰਪਾਦਿਤ)';

  @override
  String get failedToSendTapRetry =>
      'ਭੇਜਣ ਵਿੱਚ ਅਸਫਲ। ਮੁੜ ਕੋਸ਼ਿਸ਼ ਲਈ ਸੁਨੇਹੇ ਉੱਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get saySomething => 'ਕੁਝ ਕਹੋ';

  @override
  String get tapToRetry => 'ਮੁੜ ਕੋਸ਼ਿਸ਼ ਲਈ ਟੈਪ ਕਰੋ';

  @override
  String get retry => 'ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get roomRemovedSuccessfully => 'ਰੂਮ ਸਫਲਤਾਪੂਰਵਕ ਹਟਾਇਆ ਗਿਆ';

  @override
  String get alert => 'ਚੇਤਾਵਨੀ';

  @override
  String get removedFromRoom => 'ਰੂਮ ਤੋਂ ਹਟਾਇਆ ਗਿਆ';

  @override
  String get roomEnded => 'ਰੂਮ ਖ਼ਤਮ ਹੋਇਆ';

  @override
  String get roomEndedMessage => 'ਇਹ ਰੂਮ ਖ਼ਤਮ ਹੋ ਚੁੱਕਾ ਹੈ';

  @override
  String reportType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'harassment': 'ਪਰੇਸ਼ਾਨੀ / ਨਫ਼ਰਤ ਭਰਿਆ ਭਾਸ਼ਣ',
      'abuse': 'ਅਪਮਾਨਜਨਕ ਸਮੱਗਰੀ / ਹਿੰਸਾ',
      'spam': 'ਸਪੈਮ / ਘੁਟਾਲੇ / ਧੋਖਾਧੜੀ',
      'impersonation': 'ਰੂਪ ਬਦਲਣਾ / ਜਾਅਲੀ ਖਾਤੇ',
      'illegal': 'ਗੈਰ-ਕਾਨੂੰਨੀ ਗਤੀਵਿਧੀਆਂ',
      'selfharm': 'ਆਤਮ-ਹੱਤਿਆ / ਖੁਦਕੁਸ਼ੀ / ਮਾਨਸਿਕ ਸਿਹਤ',
      'misuse': 'ਪਲੇਟਫਾਰਮ ਦੀ ਦੁਰਵਰਤੋਂ',
      'other': 'ਹੋਰ',
    });
    return '$_temp0';
  }

  @override
  String get userBlockedFromResonate => 'ਰੇਜ਼ੋਨੇਟ ਤੋਂ ਯੂਜ਼ਰ ਬਲੌਕ ਕੀਤਾ ਗਿਆ';

  @override
  String get reportParticipant => 'ਭਾਗੀਦਾਰ ਦੀ ਰਿਪੋਰਟ ਕਰੋ';

  @override
  String get selectReportType => 'ਰਿਪੋਰਟ ਕਿਸਮ ਚੁਣੋ';

  @override
  String get reportSubmitted => 'ਰਿਪੋਰਟ ਜਮ੍ਹਾਂ ਹੋਈ';

  @override
  String get reportFailed => 'ਰਿਪੋਰਟ ਅਸਫਲ';

  @override
  String get additionalDetailsOptional => 'ਵਾਧੂ ਵੇਰਵੇ ਵਿਕਲਪਿਕ ਹਨ';

  @override
  String get submitReport => 'ਰਿਪੋਰਟ ਜਮ੍ਹਾਂ ਕਰੋ';

  @override
  String get actionBlocked => 'ਕਾਰਵਾਈ ਰੋਕੀ ਗਈ';

  @override
  String get cannotStopRecording => 'ਰਿਕਾਰਡਿੰਗ ਰੋਕੀ ਨਹੀਂ ਜਾ ਸਕਦੀ';

  @override
  String get liveChapter => 'ਲਾਈਵ ਅਧਿਆਇ';

  @override
  String get viewOrEditLyrics => 'ਲਿਰਿਕਸ ਵੇਖੋ ਜਾਂ ਐਡਿਟ ਕਰੋ';

  @override
  String get close => 'ਬੰਦ ਕਰੋ';

  @override
  String get verifyChapterDetails => 'ਅਧਿਆਇ ਵੇਰਵੇ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get author => 'ਲੇਖਕ';

  @override
  String get startLiveChapter => 'ਲਾਈਵ ਅਧਿਆਇ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get fillAllFields => 'ਸਾਰੇ ਖੇਤਰ ਭਰੋ';

  @override
  String get noRecordingError =>
      'ਤੁਸੀਂ ਇਸ ਅਧਿਆਇ ਲਈ ਕੁਝ ਵੀ ਰਿਕਾਰਡ ਨਹੀਂ ਕੀਤਾ। ਕਿਰਪਾ ਕਰਕੇ ਰੂਮ ਬੰਦ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਰਿਕਾਰਡ ਕਰੋ';

  @override
  String get audioOutput => 'ਆਡੀਓ ਆਊਟਪੁੱਟ';

  @override
  String get selectPreferredSpeaker => 'ਆਪਣਾ ਪਸੰਦੀਦਾ ਸਪੀਕਰ ਚੁਣੋ';

  @override
  String get done => 'ਹੋ ਗਿਆ';

  @override
  String get deleteMessageTitle => 'ਸੁਨੇਹਾ ਹਟਾਓ';

  @override
  String get deleteMessageContent =>
      'ਕੀ ਤੁਸੀਂ ਯਕੀਨਨ ਇਸ ਸੁਨੇਹੇ ਨੂੰ ਹਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get thisMessageWasDeleted => 'ਇਹ ਸੁਨੇਹਾ ਹਟਾ ਦਿੱਤਾ ਗਿਆ ਹੈ';

  @override
  String get failedToDeleteMessage => 'ਸੁਨੇਹਾ ਹਟਾਉਣ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get noFriendsYet => 'ਅਜੇ ਕੋਈ ਦੋਸਤ ਨਹੀਂ';

  @override
  String get noFriendsDescription =>
      'ਤੁਹਾਡੀ ਦੋਸਤਾਂ ਦੀ ਸੂਚੀ ਖਾਲੀ ਹੈ। ਲੋਕਾਂ ਨਾਲ ਜੁੜਨਾ ਸ਼ੁਰੂ ਕਰੋ ਅਤੇ ਆਪਣਾ ਨੈੱਟਵਰਕ ਵਧਾਓ!';

  @override
  String get findFriends => 'ਦੋਸਤ ਲੱਭੋ';

  @override
  String get inviteFriend => 'ਦੋਸਤ ਨੂੰ ਸੱਦਾ ਦਿਓ';

  @override
  String get noFriendRequestsYet => 'ਕੋਈ ਦੋਸਤੀ ਬੇਨਤੀ ਨਹੀਂ';

  @override
  String get noFriendRequestsDescription =>
      'ਤੁਹਾਡੇ ਕੋਲ ਕੋਈ ਬਕਾਇਆ ਦੋਸਤੀ ਬੇਨਤੀ ਨਹੀਂ ਹੈ। ਜੁੜਨ ਲਈ ਆਪਣੇ ਦੋਸਤਾਂ ਨੂੰ ਸੱਦਾ ਦਿਓ!';

  @override
  String inviteToResonate(String url) {
    return 'ਹੈਲੋ! ਰੇਜ਼ੋਨੇਟ \'ਤੇ ਮੇਰੇ ਨਾਲ ਜੁੜੋ - ਇੱਕ ਸੋਸ਼ਲ ਆਡੀਓ ਪਲੇਟਫਾਰਮ ਜਿੱਥੇ ਹਰ ਆਵਾਜ਼ ਦੀ ਕਦਰ ਕੀਤੀ ਜਾਂਦੀ ਹੈ। ਹੁਣੇ ਡਾਊਨਲੋਡ ਕਰੋ: $url';
  }

  @override
  String get usernameInvalidFormat =>
      'ਯੂਜ਼ਰਨੇਮ ਵਿੱਚ ਸਿਰਫ਼ ਅੱਖਰ, ਨੰਬਰ ਅਤੇ ਅੰਡਰਸਕੋਰ ਹੋ ਸਕਦੇ ਹਨ';

  @override
  String get usernameAlreadyTaken => 'ਇਹ ਯੂਜ਼ਰਨੇਮ ਪਹਿਲਾਂ ਹੀ ਲਿਆ ਗਿਆ ਹੈ';

  @override
  String get poll => 'ਪੋਲ';

  @override
  String get createPoll => 'ਪੋਲ ਬਣਾਓ';

  @override
  String get pollQuestionLabel => 'ਸਵਾਲ';

  @override
  String get pollQuestionHint => 'ਕੋਈ ਸਵਾਲ ਪੁੱਛੋ…';

  @override
  String pollOptionHint(int number) {
    return 'ਵਿਕਲਪ $number';
  }

  @override
  String get addPollOption => 'ਵਿਕਲਪ ਜੋੜੋ';

  @override
  String get removePollOption => 'ਵਿਕਲਪ ਹਟਾਓ';

  @override
  String pollVotesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਵੋਟਾਂ',
      one: '1 ਵੋਟ',
      zero: 'ਹਾਲੇ ਕੋਈ ਵੋਟ ਨਹੀਂ',
    );
    return '$_temp0';
  }

  @override
  String get endPoll => 'ਪੋਲ ਬੰਦ ਕਰੋ';

  @override
  String get endPollConfirmTitle => 'ਇਹ ਪੋਲ ਬੰਦ ਕਰਨੀ ਹੈ?';

  @override
  String get endPollConfirmContent =>
      'ਸਾਰਿਆਂ ਲਈ ਵੋਟਿੰਗ ਬੰਦ ਹੋ ਜਾਵੇਗੀ। ਇਹ ਵਾਪਸ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਦਾ।';

  @override
  String get pollFinalResults => 'ਅੰਤਿਮ ਨਤੀਜੇ';

  @override
  String get pollEnterQuestion => 'ਕਿਰਪਾ ਕਰਕੇ ਇੱਕ ਸਵਾਲ ਦਰਜ ਕਰੋ';

  @override
  String get pollNeedTwoOptions => 'ਕਿਰਪਾ ਕਰਕੇ ਘੱਟੋ-ਘੱਟ 2 ਵਿਕਲਪ ਦਿਓ';

  @override
  String get pollUnavailable => 'ਇਹ ਪੋਲ ਹੁਣ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get failedToCreatePoll => 'ਪੋਲ ਬਣਾਉਣ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get failedToVote => 'ਤੁਹਾਡੀ ਵੋਟ ਦਰਜ ਨਹੀਂ ਹੋ ਸਕੀ';

  @override
  String get failedToEndPoll => 'ਪੋਲ ਬੰਦ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ';

  @override
  String get activityStatus => 'ਸਰਗਰਮੀ ਸਥਿਤੀ';

  @override
  String get activityStatusSubtitle => 'ਚੁਣੋ ਕਿ ਤੁਹਾਡੇ ਤੱਕ ਕੌਣ ਪਹੁੰਚ ਸਕਦਾ ਹੈ';

  @override
  String get activityOnline => 'ਆਨਲਾਈਨ';

  @override
  String get activityOnlineDescription => 'ਕਾਲਾਂ ਲਈ ਉਪਲਬਧ';

  @override
  String get activityDnd => 'ਪਰੇਸ਼ਾਨ ਨਾ ਕਰੋ';

  @override
  String get activityDndDescription => 'ਆਉਣ ਵਾਲੀਆਂ ਕਾਲਾਂ ਬਲਾਕ ਹਨ';

  @override
  String get activityInRoom => 'ਸੈਸ਼ਨ ਵਿੱਚ';

  @override
  String get activityInRoomDescription => 'ਲਾਈਵ ਸੈਸ਼ਨ ਵਿੱਚ ਹੋ, ਕਾਲਾਂ ਬਲਾਕ ਹਨ';

  @override
  String get activityInvisible => 'ਅਦਿੱਖ';

  @override
  String get activityInvisibleDescription =>
      'ਤੁਸੀਂ ਆਫ਼ਲਾਈਨ ਦਿਖਦੇ ਹੋ, ਪਰ ਕਾਲਾਂ ਫਿਰ ਵੀ ਪਹੁੰਚਦੀਆਂ ਹਨ';

  @override
  String get activityOffline => 'ਆਫ਼ਲਾਈਨ';

  @override
  String get activityOfflineDescription => 'ਇਸ ਵੇਲੇ ਐਪ ਵਿੱਚ ਨਹੀਂ';

  @override
  String get activityStatusUpdateFailed => 'ਤੁਹਾਡੀ ਉਪਲਬਧਤਾ ਅੱਪਡੇਟ ਨਹੀਂ ਹੋ ਸਕੀ';

  @override
  String get callBlocked => 'ਇਸ ਵੇਲੇ ਕਾਲ ਨਹੀਂ ਕਰ ਸਕਦੇ';

  @override
  String callBlockedDnd(String username) {
    return '$username ਨੇ \'ਪਰੇਸ਼ਾਨ ਨਾ ਕਰੋ\' ਚਾਲੂ ਕੀਤਾ ਹੋਇਆ ਹੈ।';
  }

  @override
  String get achievements => 'ਪ੍ਰਾਪਤੀਆਂ';

  @override
  String get achievementsSubtitle => 'ਤੁਸੀਂ ਕੀ ਹਾਸਲ ਕੀਤਾ, ਅਤੇ ਅੱਗੇ ਕੀ ਹੈ।';

  @override
  String get creatorAchievementsSubtitle =>
      'ਇਹ ਯੂਜ਼ਰ ਰੇਜ਼ੋਨੇਟ ਉੱਤੇ ਕਿੰਨਾ ਸਰਗਰਮ ਰਿਹਾ ਹੈ।';

  @override
  String get noBadgesYet =>
      'ਹਾਲੇ ਕੋਈ ਬੈਜ ਨਹੀਂ। ਬੈਜ ਹਾਸਲ ਕਰਨ ਲਈ ਰੂਮ ਹੋਸਟ ਕਰੋ, ਮਾਡਰੇਟ ਕਰੋ ਅਤੇ ਹਿੱਸਾ ਲਓ।';

  @override
  String get badgeLocked => 'ਤਾਲਾਬੰਦ';

  @override
  String badgeProgress(int current, int target) {
    return '$target ਵਿੱਚੋਂ $current';
  }

  @override
  String get badgeUnlocked => 'ਬੈਜ ਖੁੱਲ੍ਹਿਆ';

  @override
  String badgeUnlockedMessage(String badge) {
    return 'ਤੁਸੀਂ $badge ਹਾਸਲ ਕੀਤਾ।';
  }

  @override
  String get badgeCategoryHosting => 'ਹੋਸਟਿੰਗ';

  @override
  String get badgeCategoryModeration => 'ਮਾਡਰੇਸ਼ਨ';

  @override
  String get badgeCategoryEcho => 'ਭਾਗੀਦਾਰੀ';

  @override
  String get badgeCategoryRhythm => 'ਨਿਰੰਤਰਤਾ';

  @override
  String get badgeCategoryCore => 'ਲੰਮਾ ਸਾਥ';

  @override
  String get badgeWelcomer => 'ਸੁਆਗਤੀ';

  @override
  String get badgeIcon => 'ਪ੍ਰਤੀਕ';

  @override
  String get badgeMaestro => 'ਉਸਤਾਦ';

  @override
  String get badgeGuard => 'ਰਾਖਾ';

  @override
  String get badgeSentinel => 'ਪਹਿਰੇਦਾਰ';

  @override
  String get badgeWarden => 'ਸਰਪ੍ਰਸਤ';

  @override
  String get badgeEcho => 'ਗੂੰਜ';

  @override
  String get badgeRhythm => 'ਤਾਲ';

  @override
  String get badgeCore => 'ਨੀਂਹ';

  @override
  String badgeHostingDescription(int count) {
    return 'ਪੰਜ ਤੋਂ ਵੱਧ ਲੋਕਾਂ ਵਾਲੇ $count ਰੂਮ ਹੋਸਟ ਕੀਤੇ।';
  }

  @override
  String badgeModerationDescription(int count) {
    return 'ਪੰਜ ਤੋਂ ਵੱਧ ਲੋਕਾਂ ਵਾਲੇ $count ਰੂਮ ਮਾਡਰੇਟ ਕੀਤੇ।';
  }

  @override
  String badgeEchoDescription(int count) {
    return 'ਚੈਟ, ਪੋਲ ਅਤੇ ਵੋਟਾਂ ਰਾਹੀਂ $count ਵਾਰ ਹਿੱਸਾ ਲਿਆ।';
  }

  @override
  String badgeRhythmDescription(int count) {
    return 'ਲਗਾਤਾਰ $count ਦਿਨ ਹਾਜ਼ਰ ਰਹੇ।';
  }

  @override
  String badgeCoreDescription(int count) {
    return '$count ਵੱਖ-ਵੱਖ ਦਿਨਾਂ ਉੱਤੇ ਸਰਗਰਮ ਰਹੇ।';
  }

  @override
  String get statRoomsHosted => 'ਹੋਸਟ ਕੀਤੇ ਰੂਮ';

  @override
  String get statRoomsModerated => 'ਮਾਡਰੇਟ ਕੀਤੇ ਰੂਮ';

  @override
  String get statInteractions => 'ਸਰਗਰਮੀਆਂ';

  @override
  String get statActiveDays => 'ਸਰਗਰਮ ਦਿਨ';

  @override
  String get statStreak => 'ਦਿਨਾਂ ਦੀ ਲੜੀ';

  @override
  String statStreakBest(int count) {
    return 'ਸਭ ਤੋਂ ਵਧੀਆ $count';
  }

  @override
  String get showOnProfile => 'ਆਪਣੀ ਪ੍ਰੋਫਾਈਲ ਉੱਤੇ ਦਿਖਾਓ';

  @override
  String get showOnProfileHint =>
      'ਆਪਣੇ ਨਾਂ ਦੇ ਨਾਲ ਦਿਖਾਉਣ ਲਈ ਦੋ ਬੈਜ ਤੱਕ ਚੁਣੋ, ਅਤੇ ਅਵਤਾਰ ਉੱਤੇ ਪਾਉਣ ਲਈ ਇੱਕ।';

  @override
  String get badgeShownAsPill => 'ਤੁਹਾਡੇ ਨਾਂ ਦੇ ਨਾਲ';

  @override
  String get badgeShownOnAvatar => 'ਤੁਹਾਡੇ ਅਵਤਾਰ ਉੱਤੇ';

  @override
  String get badgePillLimitReached =>
      'ਤੁਸੀਂ ਆਪਣੇ ਨਾਂ ਦੇ ਨਾਲ ਦੋ ਬੈਜ ਦਿਖਾ ਸਕਦੇ ਹੋ।';

  @override
  String get badgeShowcaseFailed => 'ਤੁਹਾਡੇ ਬੈਜ ਅੱਪਡੇਟ ਨਹੀਂ ਹੋ ਸਕੇ।';

  @override
  String get interests => 'ਰੁਚੀਆਂ';

  @override
  String interestsHint(int count) {
    return '$count ਤੱਕ ਰੁਚੀਆਂ ਚੁਣੋ ਤਾਂ ਜੋ ਇੱਕੋ ਜਿਹੀ ਪਸੰਦ ਵਾਲੇ ਲੋਕ ਤੁਹਾਨੂੰ ਲੱਭ ਸਕਣ।';
  }

  @override
  String get interestsOptionalHint =>
      'ਇਹ ਵਿਕਲਪਿਕ ਹੈ — ਇਸਨੂੰ ਖਾਲੀ ਛੱਡੋ ਤਾਂ ਜੋ ਤੁਹਾਡੀ ਪ੍ਰੋਫਾਈਲ ਰੁਚੀ ਖੋਜ ਤੋਂ ਬਾਹਰ ਰਹੇ।';

  @override
  String get interestsOptional => 'ਰੁਚੀਆਂ (ਵਿਕਲਪਿਕ)';

  @override
  String interestLabel(String interest) {
    String _temp0 = intl.Intl.selectLogic(interest, {
      'ai': 'ਏਆਈ',
      'music': 'ਸੰਗੀਤ',
      'fitness': 'ਤੰਦਰੁਸਤੀ',
      'anime': 'ਐਨੀਮੇ',
      'gaming': 'ਗੇਮਿੰਗ',
      'technology': 'ਤਕਨਾਲੋਜੀ',
      'movies': 'ਫ਼ਿਲਮਾਂ',
      'books': 'ਕਿਤਾਬਾਂ',
      'art': 'ਕਲਾ',
      'travel': 'ਸਫ਼ਰ',
      'food': 'ਖਾਣਾ',
      'sports': 'ਖੇਡਾਂ',
      'business': 'ਕਾਰੋਬਾਰ',
      'science': 'ਵਿਗਿਆਨ',
      'comedy': 'ਕਾਮੇਡੀ',
      'wellness': 'ਸਿਹਤ',
      'other': 'ਹੋਰ',
    });
    return '$_temp0';
  }

  @override
  String interestLimitReached(int count) {
    return 'ਤੁਸੀਂ $count ਤੱਕ ਰੁਚੀਆਂ ਚੁਣ ਸਕਦੇ ਹੋ।';
  }

  @override
  String get interestsUpdated => 'ਤੁਹਾਡੀਆਂ ਰੁਚੀਆਂ ਅੱਪਡੇਟ ਹੋ ਗਈਆਂ।';

  @override
  String get interestsUpdateFailed => 'ਤੁਹਾਡੀਆਂ ਰੁਚੀਆਂ ਅੱਪਡੇਟ ਨਹੀਂ ਹੋ ਸਕੀਆਂ।';

  @override
  String get filterByInterest => 'ਰੁਚੀ ਅਨੁਸਾਰ ਛਾਂਟੋ';

  @override
  String get interestFilterHint =>
      'ਇੱਕੋ ਜਿਹੀਆਂ ਰੁਚੀਆਂ ਵਾਲੇ ਲੋਕ ਲੱਭਣ ਲਈ ਇੱਕ ਜਾਂ ਵੱਧ ਰੁਚੀਆਂ ਚੁਣੋ।';

  @override
  String get noProfilesForInterests =>
      'ਹਾਲੇ ਉਨ੍ਹਾਂ ਰੁਚੀਆਂ ਨਾਲ ਮੇਲ ਖਾਂਦੀ ਕੋਈ ਪ੍ਰੋਫਾਈਲ ਨਹੀਂ।';

  @override
  String get interestFilterFailed =>
      'ਮੇਲ ਖਾਂਦੀਆਂ ਪ੍ਰੋਫਾਈਲਾਂ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀਆਂ।';

  @override
  String get profiles => 'ਪ੍ਰੋਫਾਈਲਾਂ';

  @override
  String get storyTags => 'ਟੈਗ (ਵਿਕਲਪਿਕ)';

  @override
  String get storyTagsHint =>
      'ਆਪਣੇ ਟੈਗ ਜੋੜੋ, ਜਿਵੇਂ “ਟੈਕ ਟਾਕਸ”, ਤਾਂ ਜੋ ਸਰੋਤੇ ਇਹ ਕਹਾਣੀ ਲੱਭ ਸਕਣ।';

  @override
  String get addTag => 'ਟੈਗ ਜੋੜੋ';

  @override
  String tagLimitReached(int count) {
    return 'ਤੁਸੀਂ $count ਤੱਕ ਟੈਗ ਜੋੜ ਸਕਦੇ ਹੋ।';
  }

  @override
  String removeTag(String tag) {
    return 'ਟੈਗ $tag ਹਟਾਓ';
  }

  @override
  String callBlockedInRoom(String username) {
    return '$username ਇੱਕ ਲਾਈਵ ਸੈਸ਼ਨ ਵਿੱਚ ਹਨ।';
  }

  @override
  String get recordedChapters => 'ਰਿਕਾਰਡ ਕੀਤੇ ਅਧਿਆਇ';

  @override
  String get noRecordedChapters => 'ਹਾਲੇ ਕੁਝ ਰਿਕਾਰਡ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get noRecordedChaptersMessage =>
      'ਤੁਹਾਡੇ ਰਿਕਾਰਡ ਕੀਤੇ ਲਾਈਵ ਅਧਿਆਇ ਹਟਾਏ ਜਾਣ ਤੱਕ ਇਸੇ ਡਿਵਾਈਸ ਉੱਤੇ ਰਹਿੰਦੇ ਹਨ।';

  @override
  String get recordedChaptersLoadFailed =>
      'ਤੁਹਾਡੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀਆਂ';

  @override
  String get untitledRecording => 'ਬਿਨਾਂ ਸਿਰਲੇਖ ਰਿਕਾਰਡਿੰਗ';

  @override
  String get recordedOn => 'ਰਿਕਾਰਡ ਕੀਤਾ';

  @override
  String get recordingLength => 'ਮਿਆਦ';

  @override
  String get audioFile => 'ਫਾਈਲ';

  @override
  String get transcript => 'ਲਿਖਤ';

  @override
  String get noTranscript => 'ਇਸ ਰਿਕਾਰਡਿੰਗ ਲਈ ਕੋਈ ਲਿਖਤ ਨਹੀਂ ਬਣੀ।';

  @override
  String get deleteRecording => 'ਰਿਕਾਰਡਿੰਗ ਹਟਾਓ';

  @override
  String get deleteRecordingMessage =>
      'ਇਸ ਨਾਲ ਆਡੀਓ ਅਤੇ ਲਿਖਤ ਇਸ ਡਿਵਾਈਸ ਤੋਂ ਹਟ ਜਾਣਗੇ। ਇਹ ਵਾਪਸ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਦਾ।';

  @override
  String get recordingDeleted => 'ਰਿਕਾਰਡਿੰਗ ਹਟਾ ਦਿੱਤੀ ਗਈ';

  @override
  String get deleteRecordingFailed => 'ਰਿਕਾਰਡਿੰਗ ਹਟਾਈ ਨਹੀਂ ਜਾ ਸਕੀ';

  @override
  String get noListenersYet => 'ਹਾਲੇ ਕੋਈ ਲਿਸਨਰ ਨਹੀਂ';

  @override
  String get noParticipantsYet => 'ਹਾਲੇ ਕੋਈ ਭਾਗੀਦਾਰ ਨਹੀਂ';

  @override
  String get transcribing => 'ਰਿਕਾਰਡਿੰਗ ਦੀ ਲਿਖਤ ਬਣ ਰਹੀ ਹੈ…';

  @override
  String get transcriptionFailed =>
      'ਲਿਖਤ ਨਹੀਂ ਬਣ ਸਕੀ — ਤੁਸੀਂ ਲਿਰਿਕਸ ਆਪ ਟਾਈਪ ਕਰ ਸਕਦੇ ਹੋ।';

  @override
  String get playRecording => 'ਰਿਕਾਰਡਿੰਗ ਚਲਾਓ';

  @override
  String get pauseRecording => 'ਰਿਕਾਰਡਿੰਗ ਰੋਕੋ';

  @override
  String get playbackBlockedInSession => 'ਰਿਕਾਰਡਿੰਗ ਚਲਾਉਣ ਲਈ ਲਾਈਵ ਸੈਸ਼ਨ ਛੱਡੋ।';

  @override
  String fileTooLarge(String what, String size, String limit) {
    return 'ਤੁਹਾਡੀ $what $size ਹੈ। ਫਾਈਲਾਂ $limit ਤੋਂ ਛੋਟੀਆਂ ਹੋਣੀਆਂ ਚਾਹੀਦੀਆਂ ਹਨ।';
  }

  @override
  String uploadFailed(String what) {
    return '$what ਅੱਪਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀ। ਕਿਰਪਾ ਕਰਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String get earpiece => 'ਈਅਰਪੀਸ';

  @override
  String get headsetTakesPriority =>
      'ਜੁੜਿਆ ਹੋਇਆ ਹੈੱਡਸੈੱਟ ਜਦੋਂ ਤੱਕ ਲੱਗਾ ਜਾਂ ਜੋੜਿਆ ਰਹਿੰਦਾ ਹੈ, ਉਸਨੂੰ ਪਹਿਲ ਮਿਲਦੀ ਹੈ।';

  @override
  String get audioOutputNotSwitchable =>
      'ਇਸ ਡਿਵਾਈਸ ਉੱਤੇ ਆਡੀਓ ਆਉਟਪੁੱਟ ਬਦਲੀ ਨਹੀਂ ਜਾ ਸਕਦੀ।';

  @override
  String get loudspeaker => 'ਲਾਊਡਸਪੀਕਰ';

  @override
  String get callReliability => 'ਕਾਲ ਭਰੋਸੇਯੋਗਤਾ';

  @override
  String get eulaTitle => 'End User License Agreement';

  @override
  String get eulaBody =>
      'Welcome to Resonate. Please read this End User License Agreement (\"Agreement\") carefully before using the app. By tapping \"Agree\" you accept these terms. If you do not agree, tap \"Decline\" and you will be signed out.\n\n1. Acceptance of Terms\nResonate is a social voice platform that lets you join and host live audio rooms, publish stories, chat, and connect with other people. By using Resonate you agree to be bound by this Agreement and to comply with all applicable laws.\n\n2. Eligibility\nYou must be at least 18 years old, or the minimum age of digital consent in your country, to use Resonate. If you are under the age of majority, you must have your parent or guardian\'s permission to use the app.\n\n3. User-Generated Content\nResonate carries audio, text, and other content created by its users. You are solely responsible for the content you create, speak, publish, or share, and for your conduct while using the app.\n\n4. Zero Tolerance for Objectionable Content and Abuse\nThere is no tolerance for objectionable content or abusive behaviour. You agree not to create, post, stream, or share content that is unlawful, hateful, harassing, threatening, defamatory, obscene, sexually explicit, or that infringes the rights of others. You agree not to harass, bully, impersonate, or abuse any other user.\n\n5. Reporting and Moderation\nYou can report objectionable content and block abusive users from within the app. We review reports and may remove content and restrict, suspend, or terminate the accounts of users who violate this Agreement, without prior notice.\n\n6. Enforcement\nWe reserve the right to remove any content and to suspend or permanently terminate any account that breaches this Agreement or applicable law. Users who are removed for abuse may be ejected and barred from the platform.\n\n7. Privacy\nYour use of Resonate is also governed by our handling of your data as described in our privacy practices. You consent to the collection and use of information necessary to operate the service.\n\n8. Disclaimer and Limitation of Liability\nResonate is provided \"as is\" without warranties of any kind. To the maximum extent permitted by law, we are not liable for any content shared by users or for any damages arising from your use of the app.\n\n9. Changes to this Agreement\nWe may update this Agreement from time to time. Continued use of Resonate after an update means you accept the revised terms.\n\n10. Termination\nYou may stop using Resonate at any time. We may terminate or suspend your access if you breach this Agreement.\n\nBy tapping \"Agree\" you confirm that you have read, understood, and accepted this End User License Agreement.';

  @override
  String get eulaAgree => 'Agree';

  @override
  String get eulaDecline => 'Decline';

  @override
  String get sleepTimer => 'Zen-Sleep Timer';

  @override
  String get sleepTimerSubtitle => 'Stop playback after a set time';

  @override
  String get sleepTimerDuration => 'Duration';

  @override
  String get sleepTimerEndOfChapter => 'End of Chapter';

  @override
  String get sleepTimerActive => 'Sleep timer active';

  @override
  String get sleepTimerFadeOut => 'Fading out…';

  @override
  String get sleepTimerFadingShort => 'Fading...';

  @override
  String get sleepTimer15mShort => '15m';

  @override
  String get sleepTimer30mShort => '30m';

  @override
  String get sleepTimer45mShort => '45m';

  @override
  String get sleepTimer60mShort => '60m';

  @override
  String sleepTimerLeft(String time) {
    return '$time left';
  }

  @override
  String sleepTimerDurationHours(int hours) {
    return '${hours}h';
  }

  @override
  String sleepTimerDurationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String sleepTimerDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String sleepTimerDurationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String sleepTimerDurationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get sleepTimerMinRange => '1 min';

  @override
  String get sleepTimerMaxRange => '8 hours';

  @override
  String get sleepTimerGentleFadeOut => 'Gentle fade-out';

  @override
  String sleepTimerGentleFadeOutDesc(int seconds) {
    return 'Lower volume during the last $seconds seconds';
  }

  @override
  String get sleepTimerStart => 'Start Timer';

  @override
  String get sleepTimerActiveSubtitle =>
      'Your chapter will pause when time runs out';

  @override
  String get sleepTimerRemaining => 'REMAINING';

  @override
  String sleepTimerFadeStartsAt(String time) {
    return 'Fade-out starts at $time';
  }

  @override
  String get sleepTimerFadeOff => 'Fade-out off';

  @override
  String get sleepTimerExtend5m => '+5 min';

  @override
  String get sleepTimerExtend10m => '+10 min';

  @override
  String get sleepTimerCancelTimer => 'Cancel Timer';

  @override
  String get sleepTimerCancelNote =>
      'Playback volume returns to normal when cancelled.';

  @override
  String get seekForward15Seconds => 'Seek forward 15 seconds';

  @override
  String get seekBackward15Seconds => 'Seek backward 15 seconds';

  @override
  String ratingValue(String rating) {
    return 'Rating: $rating/5.0';
  }
}
