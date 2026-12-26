// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oriya (`or`).
class AppLocalizationsOr extends AppLocalizations {
  AppLocalizationsOr([String locale = 'or']) : super(locale);

  @override
  String get title => 'ରେଜୋନେଟ୍';

  @override
  String get roomDescription =>
      'ଦୟାକରି ଭଦ୍ର ଭାବେ କଥା ହୁଅନ୍ତୁ ଏବଂ ଅନ୍ୟମାନଙ୍କୁ ସମ୍ମାନ ଦିଅନ୍ତୁ। ଖରାପ ଭାଷା ବ୍ୟବହାର କରନ୍ତୁ ନାହିଁ।';

  @override
  String get hidePassword => 'ପାସୱାର୍ଡ ଲୁଚାନ୍ତୁ';

  @override
  String get showPassword => 'ପାସୱାର୍ଡ ଦେଖାନ୍ତୁ';

  @override
  String get passwordEmpty => 'ପାସୱାର୍ଡ ଖାଲି ରଖନ୍ତୁ ନାହିଁ';

  @override
  String get password => 'ପାସୱାର୍ଡ';

  @override
  String get confirmPassword => 'ପାସୱାର୍ଡ କନଫର୍ମ କରନ୍ତୁ';

  @override
  String get passwordsNotMatch => 'ପାସୱାର୍ଡ ମେଳ ଖାଉନାହିଁ';

  @override
  String get userCreatedStories => 'ୟୁଜରଙ୍କ ଦ୍ୱାରା ତିଆରି କାହାଣୀ';

  @override
  String get yourStories => 'ଆପଣଙ୍କ କାହାଣୀ';

  @override
  String get userNoStories => 'ୟୁଜର କୌଣସି କାହାଣୀ ତିଆରି କରିନାହାନ୍ତି';

  @override
  String get youNoStories => 'ଆପଣ କୌଣସି କାହାଣୀ ତିଆରି କରିନାହାନ୍ତି';

  @override
  String get follow => 'ଫଲୋ କରନ୍ତୁ';

  @override
  String get editProfile => 'ପ୍ରୋଫାଇଲ ଏଡିଟ୍ କରନ୍ତୁ';

  @override
  String get verifyEmail => 'ଇମେଲ୍ ଭେରିଫାଇ କରନ୍ତୁ';

  @override
  String get verified => 'ଭେରିଫାଇଡ୍';

  @override
  String get profile => 'ପ୍ରୋଫାଇଲ';

  @override
  String get userLikedStories => 'ୟୁଜର ପସନ୍ଦ କରିଥିବା କାହାଣୀ';

  @override
  String get yourLikedStories => 'ଆପଣ ପସନ୍ଦ କରିଥିବା କାହାଣୀ';

  @override
  String get userNoLikedStories => 'ୟୁଜର କୌଣସି କାହାଣୀ ପସନ୍ଦ କରିନାହାନ୍ତି';

  @override
  String get youNoLikedStories => 'ଆପଣ କୌଣସି କାହାଣୀ ପସନ୍ଦ କରିନାହାନ୍ତି';

  @override
  String get live => 'ଲାଇଭ';

  @override
  String get upcoming => 'ଆସୁଥିବା';

  @override
  String noAvailableRoom(String isRoom) {
    String _temp0 = intl.Intl.selectLogic(isRoom, {
      'true': 'କୌଣସି ରୁମ୍ ଉପଲବ୍ଧ ନାହିଁ',
      'false': 'କୌଣସି ଆଗାମୀ ରୁମ୍ ଉପଲବ୍ଧ ନାହିଁ',
      'other': 'ରୁମ୍ ବିଷୟରେ କୌଣସି ସୂଚନା ଉପଲବ୍ଧ ନାହିଁ',
    });
    return '$_temp0\nତଳେ ଗୋଟିଏ ଯୋଡି ଆରମ୍ଭ କରନ୍ତୁ!';
  }

  @override
  String get user1 => 'ୟୁଜର ୧';

  @override
  String get user2 => 'ୟୁଜର ୨';

  @override
  String get you => 'ଆପଣ';

  @override
  String get areYouSure => 'ଆପଣ ନିଶ୍ଚିତ କି?';

  @override
  String get loggingOut => 'ଆପଣ ରେଜୋନେଟ୍ ଆପ୍‌ରୁ ଲଗ୍ ଆଉଟ୍ ହେଉଛନ୍ତି।';

  @override
  String get yes => 'ହଁ';

  @override
  String get no => 'ନା';

  @override
  String get incorrectEmailOrPassword => 'ଇମେଲ୍ କିମ୍ବା ପାସୱାର୍ଡ ଭୁଲ୍ ଅଛି';

  @override
  String get passwordShort => 'ପାସୱାର୍ଡ ଅତି କମରେ ୮ଟି ଅକ୍ଷର ହେବା ଦରକାର';

  @override
  String get tryAgain => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ!';

  @override
  String get success => 'ସଫଳ';

  @override
  String get passwordResetSent => 'ପାସୱାର୍ଡ ରିସେଟ୍ କରିବା ପାଇଁ ଇମେଲ୍ ପଠାଯାଇଛି!';

  @override
  String get error => 'ଭୁଲ୍';

  @override
  String get resetPassword => 'ପାସୱାର୍ଡ ରିସେଟ କରନ୍ତୁ';

  @override
  String get enterNewPassword => 'ନୂଆ ପାସୱାର୍ଡ ଦିଅନ୍ତୁ';

  @override
  String get newPassword => 'ନୂଆ ପାସୱାର୍ଡ';

  @override
  String get setNewPassword => 'ନୂଆ ପାସୱାର୍ଡ ସେଟ କରନ୍ତୁ';

  @override
  String get emailChanged => 'ଇମେଲ୍ ବଦଳାଯାଇଛି';

  @override
  String get emailChangeSuccess => 'ଇମେଲ୍ ସଫଳତାର ସହ ବଦଳାଯାଇଛି!';

  @override
  String get failed => 'ହୋଇପାରିଲା ନାହିଁ';

  @override
  String get emailChangeFailed => 'ଇମେଲ ପରିବର୍ତ୍ତନ ବିଫଳ ହୋଇଛି';

  @override
  String get oops => 'ଓଃ!';

  @override
  String get emailExists => 'ଏହି ଇମେଲ୍ ଆଗରୁ ବ୍ୟବହାର ହୋଇଛି';

  @override
  String get changeEmail => 'ଇମେଲ୍ ବଦଳାନ୍ତୁ';

  @override
  String get enterValidEmail => 'ଦୟାକରି ସଠିକ୍ ଇମେଲ୍ ଦିଅନ୍ତୁ';

  @override
  String get newEmail => 'ନୂଆ ଇମେଲ';

  @override
  String get currentPassword => 'ବର୍ତ୍ତମାନ ପାସୱାର୍ଡ';

  @override
  String get emailChangeInfo =>
      'ସୁରକ୍ଷା ପାଇଁ, ଇମେଲ୍ ବଦଳାଇବା ସମୟରେ ପାସୱାର୍ଡ ଦେବା ଜରୁରୀ। ଏହା ପରେ ନୂଆ ଇମେଲ୍ ବ୍ୟବହାର କରି ଲଗ୍-ଇନ୍ କରିବେ।';

  @override
  String get oauthUsersMessage =>
      '((କେବଳ Google କିମ୍ବା Github ମାଧ୍ୟମରେ ଆସିଥିବା ୟୁଜରଙ୍କ ପାଇଁ))';

  @override
  String get oauthUsersEmailChangeInfo =>
      'ଇମେଲ୍ ବଦଳାଇବା ପାଇଁ ଏକ ନୂଆ ପାସୱାର୍ଡ ଦିଅନ୍ତୁ। ଏହାକୁ ମନେ ରଖନ୍ତୁ, ପରେ ଏହା କାମରେ ଆସିବ।';

  @override
  String get resonateTagline => 'କଥାବାର୍ତ୍ତାର ଏକ ନୂଆ ଦୁନିଆକୁ ଆସନ୍ତୁ।';

  @override
  String get signInWithEmail => 'ଇମେଲ୍ ଦ୍ୱାରା ସାଇନ୍ ଇନ୍ କରନ୍ତୁ';

  @override
  String get or => 'କିମ୍ବା';

  @override
  String get continueWith => 'ଏହା ସହ ଆଗକୁ ବଢନ୍ତୁ';

  @override
  String get continueWithGoogle => 'Google ସହ ଆଗକୁ ବଢନ୍ତୁ';

  @override
  String get continueWithGitHub => 'GitHub ସହ ଆଗକୁ ବଢନ୍ତୁ';

  @override
  String get resonateLogo => 'Resonate ଲୋଗୋ';

  @override
  String get iAlreadyHaveAnAccount => 'ମୋର ଆଗରୁ ଆକାଉଣ୍ଟ ଅଛି';

  @override
  String get createNewAccount => 'ନୂଆ ଆକାଉଣ୍ଟ ତିଆରି କରନ୍ତୁ';

  @override
  String get userProfile => 'ୟୁଜର ପ୍ରୋଫାଇଲ';

  @override
  String get passwordIsStrong => 'ପାସୱାର୍ଡ ଶକ୍ତିଶାଳୀ ଅଛି';

  @override
  String get admin => 'ଆଡ୍‌ମିନ';

  @override
  String get moderator => 'ମଡ଼େରାଟର';

  @override
  String get speaker => 'ସ୍ପିକର (ବକ୍ତା)';

  @override
  String get listener => 'ଲିସନର (ଶ୍ରୋତା)';

  @override
  String get removeModerator => 'ମଡ଼େରାଟର ସରାନ୍ତୁ';

  @override
  String get kickOut => 'ବାହାର କରନ୍ତୁ';

  @override
  String get addModerator => 'ମଡ଼େରାଟର ଯୋଗ କରନ୍ତୁ';

  @override
  String get addSpeaker => 'ବକ୍ତା ଯୋଗ କରନ୍ତୁ';

  @override
  String get makeListener => 'ଶ୍ରୋତା କରନ୍ତୁ';

  @override
  String get pairChat => 'ଯୋଡ଼ି ଚାଟ';

  @override
  String get chooseIdentity => 'ପରିଚୟ ବାଛନ୍ତୁ';

  @override
  String get selectLanguage => 'ଭାଷା ବାଛନ୍ତୁ';

  @override
  String get noConnection => 'ସଂଯୋଗ ନାହିଁ';

  @override
  String get loadingDialog => 'ଲୋଡ଼ିଂ ଡ଼ାୟଲଗ';

  @override
  String get createAccount => 'ଖାତା ତିଆରି କରନ୍ତୁ';

  @override
  String get enterValidEmailAddress => 'ବୈଧ ଇମେଲ ଠିକଣା ପ୍ରବେଶ କରନ୍ତୁ';

  @override
  String get email => 'ଇମେଲ';

  @override
  String get passwordRequirements => 'ପାସୱାର୍ଡ ଅନ୍ତତଃ ୮ ଅକ୍ଷରର ହେବା ଉଚିତ';

  @override
  String get includeNumericDigit => 'ଅନ୍ତତଃ ୧ ଟି ସଂଖ୍ୟା ଅନ୍ତର୍ଭୁକ୍ତ କରନ୍ତୁ';

  @override
  String get includeUppercase => 'ଅନ୍ତତଃ ୧ ଟି ବଡ଼ ଅକ୍ଷର ଅନ୍ତର୍ଭୁକ୍ତ କରନ୍ତୁ';

  @override
  String get includeLowercase => 'ଅନ୍ତତଃ ୧ ଟି ଛୋଟ ଅକ୍ଷର ଅନ୍ତର୍ଭୁକ୍ତ କରନ୍ତୁ';

  @override
  String get includeSymbol => 'ଅନ୍ତତଃ ୧ ଟି ଚିହ୍ନ ଅନ୍ତର୍ଭୁକ୍ତ କରନ୍ତୁ';

  @override
  String get signedUpSuccessfully => 'ସଫଳଭାବରେ ସାଇନ ଅପ ହୋଇଛି';

  @override
  String get newAccountCreated => 'ଆପଣ ସଫଳଭାବରେ ଏକ ନୂଆ ଖାତା ତିଆରି କରିଛନ୍ତି';

  @override
  String get signUp => 'ସାଇନ ଅପ';

  @override
  String get login => 'ଲଗଇନ';

  @override
  String get settings => 'ସେଟିଂ';

  @override
  String get accountSettings => 'ଖାତା ସେଟିଂ';

  @override
  String get account => 'ଖାତା';

  @override
  String get appSettings => 'ଆପ ସେଟିଂ';

  @override
  String get themes => 'ଥିମ';

  @override
  String get about => 'ବିଷୟରେ';

  @override
  String get other => 'ଅନ୍ୟ';

  @override
  String get contribute => 'ଯୋଗଦାନ କରନ୍ତୁ';

  @override
  String get appPreferences => 'ଆପ ପସନ୍ଦ';

  @override
  String get features => 'ସୁବିଧାଗୁଡ଼ିକ';

  @override
  String get featuresDescription =>
      'ଯେଉଁ ସୁବିଧା ଆପଣ ବ୍ୟବହାର କରନ୍ତି ନାହିଁ, ସେଗୁଡ଼ିକ ବନ୍ଦ କରନ୍ତୁ। ପୁଣି ଚାଲୁ ନକରିବା ପର୍ଯ୍ୟନ୍ତ ସେଗୁଡ଼ିକ ଏହି ଡିଭାଇସରେ ଲୁଚି ରହିବ।';

  @override
  String get pairChatFeatureDescription =>
      'ଅନିୟମିତ ଭାବେ କିମ୍ବା ନିଜେ ବାଛିଥିବା ଉପଯୋଗକର୍ତ୍ତାଙ୍କ ସହ ଏକ-ଏକ ଭଏସ୍ ଚାଟ୍।';

  @override
  String get liveChapterFeatureDescription =>
      'ଶ୍ରୋତାଙ୍କ ସହ ଲାଇଭରେ କାହାଣୀର ଅଧ୍ୟାୟ ରେକର୍ଡ କରନ୍ତୁ, ଏବଂ ଅନ୍ୟମାନେ ଆୟୋଜନ କରୁଥିବା ଅଧ୍ୟାୟରେ ଯୋଗ ଦିଅନ୍ତୁ।';

  @override
  String get transcriptionModel => 'ଟ୍ରାନ୍ସକ୍ରିପ୍ସନ ମଡ଼େଲ';

  @override
  String get transcriptionModelDescription =>
      'ଭଏସ ଟ୍ରାନ୍ସକ୍ରିପ୍ସନ ପାଇଁ AI ମଡ଼େଲ ବାଛନ୍ତୁ। ବଡ଼ ମଡ଼େଲ ଅଧିକ ସଠିକ ଅଟେ କିନ୍ତୁ ଧୀର ଏବଂ ଅଧିକ ଷ୍ଟୋରେଜ ଦରକାର କରେ।';

  @override
  String get whisperModelTiny => 'ଛୋଟ';

  @override
  String get whisperModelTinyDescription => 'ସବୁଠାରୁ ଦ୍ରୁତ, କମ ସଠିକ (~୩୯ MB)';

  @override
  String get whisperModelBase => 'ଆଧାର';

  @override
  String get whisperModelBaseDescription => 'ଗତି ଓ ସଠିକତାର ସନ୍ତୁଳନ (~୭୪ MB)';

  @override
  String get whisperModelSmall => 'ଲଘୁ';

  @override
  String get whisperModelSmallDescription => 'ଭଲ ସଠିକତା, ଧୀର (~୨୪୪ MB)';

  @override
  String get whisperModelMedium => 'ମଧ୍ୟମ';

  @override
  String get whisperModelMediumDescription => 'ଉଚ୍ଚ ସଠିକତା, ଧୀର (~୭୬୯ MB)';

  @override
  String get whisperModelLargeV1 => 'ବଡ଼ V1';

  @override
  String get whisperModelLargeV1Description =>
      'ସର୍ବାଧିକ ସଠିକ, ସବୁଠୁ ଧୀର (~୧.୫୫ GB)';

  @override
  String get whisperModelLargeV2 => 'ବଡ଼ V2';

  @override
  String get whisperModelLargeV2Description =>
      'ଉନ୍ନତ ବଡ଼ ମଡ଼େଲ ଅଧିକ ସଠିକତା ସହ (~୧.୫୫ GB)';

  @override
  String get modelDownloadInfo =>
      'ପ୍ରଥମ ବ୍ୟବହାର ସମୟରେ ମଡ଼େଲ ଡ଼ାଉନଲୋଡ ହୁଏ। ଆମେ Base, Small, ବା Medium ବ୍ୟବହାର ପରାମର୍ଶ ଦେଉ। ବଡ଼ ମଡ଼େଲ ପାଇଁ ଅତ୍ୟଧିକ ଶକ୍ତିଶାଳୀ ଡ଼ିଭାଇସ ଦରକାର।';

  @override
  String get logOut => 'ଲଗ ଆଉଟ';

  @override
  String get participants => 'ଅଂଶଗ୍ରହଣକାରୀ';

  @override
  String get delete => 'ଡ଼ିଲିଟ';

  @override
  String get leave => 'ଛାଡ଼ନ୍ତୁ';

  @override
  String get leaveButton => 'ଛାଡ଼ନ୍ତୁ';

  @override
  String get findingRandomPartner => 'ଆପଣଙ୍କ ପାଇଁ ଏକ ଯଦୃଚ୍ଛ ସଂଗୀ ଖୋଜାଯାଉଛି';

  @override
  String get quickFact => 'ଦ୍ରୁତ ତଥ୍ୟ';

  @override
  String get cancel => 'ବାତିଲ';

  @override
  String get hide => 'ହଟାନ୍ତୁ';

  @override
  String get removeRoom => 'ରୁମ ହଟାନ୍ତୁ';

  @override
  String get removeRoomFromList => 'ତାଲିକାରୁ ହଟାନ୍ତୁ';

  @override
  String get removeRoomConfirmation =>
      'ଆପଣ ଏହି ଆସନ୍ତା ରୁମକୁ ତାଲିକାରୁ ହଟାଇବାକୁ ନିଶ୍ଚିତ?';

  @override
  String get completeYourProfile => 'ଆପଣଙ୍କ ପ୍ରୋଫାଇଲ ସମ୍ପୂର୍ଣ କରନ୍ତୁ';

  @override
  String get uploadProfilePicture => 'ପ୍ରୋଫାଇଲ ଚିତ୍ର ଅପଲୋଡ କରନ୍ତୁ';

  @override
  String get enterValidName => 'ବୈଧ ନାମ ପ୍ରବେଶ କରନ୍ତୁ';

  @override
  String get name => 'ନାମ';

  @override
  String get username => 'ଉପଯୋଗକର୍ତ୍ତା ନାମ';

  @override
  String get enterValidDOB => 'ବୈଧ ଜନ୍ମ ତାରିଖ ପ୍ରବେଶ କରନ୍ତୁ';

  @override
  String get dateOfBirth => 'ଜନ୍ମ ତାରିଖ';

  @override
  String get forgotPassword => 'ପାସୱାର୍ଡ ଭୁଲିଗଲେ?';

  @override
  String get next => 'ପରବର୍ତ୍ତୀ';

  @override
  String get noStoriesExist => 'ଦେଖାଇବା ପାଇଁ କୌଣସି ଗଳ୍ପ ନାହିଁ';

  @override
  String get enterVerificationCode => 'ଆପଣଙ୍କ\nଯାଞ୍ଚ କୋଡ ପ୍ରବେଶ କରନ୍ତୁ';

  @override
  String get verificationCodeSent => 'ଆମେ ଏକ ୬-ଅଙ୍କ ଯାଞ୍ଚ କୋଡ ପଠାଇଛୁ\n';

  @override
  String get verificationComplete => 'ଯାଞ୍ଚ ସମ୍ପୂର୍ଣ';

  @override
  String get verificationCompleteMessage =>
      'ଅଭିନନ୍ଦନ, ଆପଣ ଆପଣଙ୍କ ଇମେଲ ଯାଞ୍ଚ କରିଛନ୍ତି';

  @override
  String get verificationFailed => 'ଯାଞ୍ଚ ବିଫଳ';

  @override
  String get otpMismatch => 'OTP ମେଳ ଖାଉ ନାହିଁ, ଦୟାକରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get otpResent => 'OTP ପୁଣି ପଠାଯାଇଛି';

  @override
  String get requestNewCode => 'ନୂଆ କୋଡ ଅନୁରୋଧ କରନ୍ତୁ';

  @override
  String get requestNewCodeIn => 'ଏଥିରେ ନୂଆ କୋଡ ଅନୁରୋଧ କରନ୍ତୁ';

  @override
  String get clickPictureCamera => 'କ୍ୟାମେରା ଦ୍ୱାରା ଫଟୋ ଉଠାନ୍ତୁ';

  @override
  String get pickImageGallery => 'ଗ୍ୟାଲେରିରୁ ଚିତ୍ର ବାଛନ୍ତୁ';

  @override
  String get deleteMyAccount => 'ମୋ ଖାତା ଡ଼ିଲିଟ କରନ୍ତୁ';

  @override
  String get createNewRoom => 'ନୂଆ ରୁମ ତିଆରି କରନ୍ତୁ';

  @override
  String get pleaseEnterScheduledDateTime =>
      'ଦୟାକରି ଯୋଜିତ ତାରିଖ-ସମୟ ପ୍ରବେଶ କରନ୍ତୁ';

  @override
  String get scheduleDateTimeLabel => 'ତାରିଖ ଓ ସମୟ ଯୋଜନା';

  @override
  String get enterTags => 'ଟ୍ୟାଗ ପ୍ରବେଶ କରନ୍ତୁ';

  @override
  String get joinCommunity => 'ସମୁଦାୟରେ ଯୋଗ ଦିଅନ୍ତୁ';

  @override
  String get followUsOnX => 'X ରେ ଆମକୁ ଅନୁସରଣ କରନ୍ତୁ';

  @override
  String get joinDiscordServer => 'Discord ସର୍ଭରରେ ଯୋଗ ଦିଅନ୍ତୁ';

  @override
  String get noLyrics => 'ଗୀତ ଶବ୍ଦ ନାହିଁ';

  @override
  String noStoriesInCategory(String categoryName) {
    return '$categoryName ବର୍ଗରେ ବର୍ତ୍ତମାନ କୌଣସି ଗଳ୍ପ ନାହିଁ';
  }

  @override
  String get newChapters => 'ନୂଆ ଅଧ୍ୟାୟ';

  @override
  String get helpToGrow => 'ବଢ଼ିବାରେ ସାହାଯ୍ୟ କରନ୍ତୁ';

  @override
  String get share => 'ଭାଗ କରନ୍ତୁ';

  @override
  String get rate => 'ରେଟ କରନ୍ତୁ';

  @override
  String get aboutResonate => 'Resonate ବିଷୟରେ';

  @override
  String get description => 'ବିବରଣୀ';

  @override
  String get confirm => 'ନିଶ୍ଚିତ କରନ୍ତୁ';

  @override
  String get classic => 'ଶ୍ରେଣୀ';

  @override
  String get time => 'ସମୟ';

  @override
  String get vintage => 'ପ୍ରାଚୀନ';

  @override
  String get amber => 'ଆମ୍ବର';

  @override
  String get forest => 'ଜଙ୍ଗଲ';

  @override
  String get cream => 'କ୍ରିମ୍';

  @override
  String get none => 'କିଛି ନାହିଁ';

  @override
  String checkOutGitHub(String url) {
    return 'ଆମର GitHub ରିପୋଜିଟୋରୀ ଦେଖନ୍ତୁ: $url';
  }

  @override
  String get aossie => 'AOSSIE';

  @override
  String get aossieLogo => 'AOSSIE ଲୋଗୋ';

  @override
  String get errorLoadPackageInfo => 'ପ୍ୟାକେଜ ତଥ୍ୟ ଲୋଡ ହୋଇ ପାରିଲା ନାହିଁ';

  @override
  String get searchFailed => 'ରୁମ ଖୋଜିବା ବିଫଳ। ଦୟାକରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get updateAvailable => 'ଅଦ୍ୟତନ ଉପଲବ୍ଧ';

  @override
  String get newVersionAvailable => 'ଏକ ନୂଆ ସଂସ୍କରଣ ଉପଲବ୍ଧ!';

  @override
  String get upToDate => 'ଅଦ୍ୟତନ';

  @override
  String get latestVersion => 'ଆପଣ ସର୍ବଶେଷ ସଂସ୍କରଣ ବ୍ୟବହାର କରୁଛନ୍ତି';

  @override
  String get profileCreatedSuccessfully => 'ପ୍ରୋଫାଇଲ ସଫଳଭାବରେ ତିଆରି ହୋଇଛି';

  @override
  String get invalidScheduledDateTime => 'ଅବୈଧ ଯୋଜିତ ତାରିଖ ଓ ସମୟ';

  @override
  String get scheduledDateTimePast =>
      'ଯୋଜିତ ତାରିଖ ଓ ସମୟ ଅତୀତରେ ହୋଇ ପାରିବ ନାହିଁ';

  @override
  String get joinRoom => 'ରୁମରେ ଯୋଗ ଦିଅନ୍ତୁ';

  @override
  String get unknownUser => 'ଅଜ୍ଞାତ';

  @override
  String get canceled => 'ବାତିଲ ହୋଇଛି';

  @override
  String get english => 'en';

  @override
  String get emailVerificationRequired => 'ଇମେଲ ଯାଞ୍ଚ ଆବଶ୍ୟକ';

  @override
  String get verify => 'ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get audioRoom => 'ଅଡ଼ିଓ ରୁମ';

  @override
  String toRoomAction(String action) {
    return 'ରୁମକୁ $action କରିବାକୁ';
  }

  @override
  String get mailSentMessage => 'ଇମେଲ ପଠାଯାଇଛି';

  @override
  String get disconnected => 'ବିଚ୍ଛିନ୍ନ';

  @override
  String get micOn => 'ମାଇକ';

  @override
  String get endChat => 'ଚାଟ ସମାପ୍ତ';

  @override
  String get monthJan => 'ଜାନୁ';

  @override
  String get monthFeb => 'ଫେବ୍ରୁ';

  @override
  String get monthMar => 'ମାର୍ଚ';

  @override
  String get monthApr => 'ଏପ୍ରିଲ';

  @override
  String get monthMay => 'ମଇ';

  @override
  String get monthJun => 'ଜୁନ';

  @override
  String get monthJul => 'ଜୁଲାଇ';

  @override
  String get monthAug => 'ଅଗ';

  @override
  String get monthSep => 'ସେପ୍ଟ';

  @override
  String get monthOct => 'ଅକ୍ଟୋ';

  @override
  String get monthNov => 'ନଭ';

  @override
  String get monthDec => 'ଡ଼ିସ';

  @override
  String get register => 'ନିବନ୍ଧନ';

  @override
  String get newToResonate => 'Resonate ରେ ନୂଆ? ';

  @override
  String get alreadyHaveAccount => 'ଆଗରୁ ଖାତା ଅଛି? ';

  @override
  String get checking => 'ଯାଞ୍ଚ ହେଉଛି...';

  @override
  String get forgotPasswordMessage =>
      'ଆପଣଙ୍କ ପାସୱାର୍ଡ ରିସେଟ କରିବାକୁ ନିବନ୍ଧିତ ଇମେଲ ଠିକଣା ଦିଅନ୍ତୁ।';

  @override
  String get usernameUnavailable => 'ଉପଯୋଗକର୍ତ୍ତା ନାମ ଅନୁପଲବ୍ଧ!';

  @override
  String get usernameInvalidOrTaken =>
      'ଏହି ଉପଯୋଗକର୍ତ୍ତା ନାମ ଅବୈଧ ଅଥବା ଆଗରୁ ନିଆ ହୋଇଛି।';

  @override
  String get otpResentMessage =>
      'ନୂଆ OTP ପାଇଁ ଦୟାକରି ଆପଣଙ୍କ ଇମେଲ ଯାଞ୍ଚ କରନ୍ତୁ।';

  @override
  String get connectionError =>
      'ସଂଯୋଗ ତ୍ରୁଟି ଅଛି। ଦୟାକରି ଇଣ୍ଟର୍ନେଟ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get seconds => 'ସେକେଣ୍ଡ।';

  @override
  String get unsavedChangesWarning =>
      'ଯଦି ଆପଣ ସଞ୍ଚୟ ନ କରି ଚାଲି ଯାଆନ୍ତି, ଅସଞ୍ଚୟ ପରିବର୍ତ୍ତନ ହଜିଯିବ।';

  @override
  String get deleteAccountPermanent =>
      'ଏହି କ୍ରିୟା ଆପଣଙ୍କ ଖାତା ସ୍ଥାୟୀ ଭାବରେ ଡ଼ିଲିଟ କରିବ। ଏହା ଅପ୍ରତ୍ୟାବର୍ତ୍ତନୀୟ ପ୍ରକ୍ରିୟା। ଆମେ ଆପଣଙ୍କ ଉପଯୋଗକର୍ତ୍ତା ନାମ, ଇମେଲ ଠିକଣା ଏବଂ ଖାତା ସଙ୍ଗେ ଜଡ଼ିତ ସମସ୍ତ ତଥ୍ୟ ଡ଼ିଲିଟ କରିବୁ। ଆପଣ ଏହାକୁ ଫେରାଇ ଆଣିପାରିବେ ନାହିଁ।';

  @override
  String get deleteAccountFailed =>
      'ଆପଣଙ୍କ ଖାତା ବିଲୋପ ହୋଇପାରିଲା ନାହିଁ। ଦୟାକରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get giveGreatName => 'ଏକ ସୁନ୍ଦର ନାମ ଦିଅନ୍ତୁ..';

  @override
  String get joinCommunityDescription =>
      'ସମୁଦାୟରେ ଯୋଗ ଦେଇ ଆପଣ ସନ୍ଦେହ ଦୂର କରିପାରିବେ, ନୂଆ ଫିଚର ପ୍ରସ୍ତାବ ଦେଇ ପାରିବେ, ସମସ୍ୟା ଜଣାଇ ପାରିବେ ଏବଂ ଆହୁରି ଅଧିକ କରିପାରିବେ।';

  @override
  String get resonateDescription =>
      'Resonate ଏକ ସୋସିଆଲ ମିଡ଼ିଆ ପ୍ଲାଟଫର୍ମ ଯେଉଁଠି ପ୍ରତ୍ୟେକ ସ୍ୱର ମୂଲ୍ୟବାନ। ଆପଣଙ୍କ ଭାବ, ଗଳ୍ପ ଓ ଅଭିଜ୍ଞତା ଅନ୍ୟଙ୍କ ସାଥୀ ବାଣ୍ଟନ୍ତୁ। ଏବେ ଆପଣଙ୍କ ଅଡ଼ିଓ ଯାତ୍ରା ଆରମ୍ଭ କରନ୍ତୁ। ବିଭିନ୍ନ ଆଲୋଚନା ଓ ବିଷୟରେ ଅଂଶ ନିଅନ୍ତୁ। ଆପଣଙ୍କ ସଙ୍ଗ ମିଳୁଥିବା ରୁମ ଖୋଜନ୍ତୁ ଏବଂ ସମୁଦାୟର ଭାଗ ହୁଅନ୍ତୁ। ବାର୍ତ୍ତାଳାପରେ ଯୋଗ ଦିଅନ୍ତୁ!';

  @override
  String get resonateFullDescription =>
      'Resonate ହେଉଛି ଏକ ଶକ୍ତିଶାଳୀ ଭଏସ୍-ଆଧାରିତ ସୋସିଆଲ ମିଡ଼ିଆ ପ୍ଲାଟଫର୍ମ ଯେଉଁଠି ପ୍ରତ୍ୟେକ ସ୍ୱର ଗୁରୁତ୍ୱ ରଖେ। \nରିଅଲ-ଟାଇମ ଅଡ଼ିଓ ବାର୍ତ୍ତାଳାପରେ ଯୋଗ ଦିଅନ୍ତୁ, ବିଭିନ୍ନ ଆଲୋଚନାରେ ଭାଗ ନିଅନ୍ତୁ ଓ ସମ ଭାବାପ୍ରବଣ ଲୋକଙ୍କ ସଙ୍ଗ ଯୋଡ଼ିହୁଅନ୍ତୁ। ଆମ ପ୍ଲାଟଫର୍ମ ଦ୍ୱାରା:\n- ବିଷୟ-ଆଧାରିତ ଆଲୋଚନା ସହ ଲାଇଭ ଅଡ଼ିଓ ରୁମ\n- ଭଏସ ଦ୍ୱାରା ସୁନ୍ଦର ସୋସିଆଲ ନେଟୱର୍କ\n- ସମୁଦାୟ-ଚାଳିତ ବିଷୟ ପ୍ରଶାସନ\n- ଏକାଧିକ ପ୍ଲାଟଫର୍ମ ଅନୁକୂଳ\n- ଏଣ୍ଡ-ଟୁ-ଏଣ୍ଡ ଏନ୍‌କ୍ରିପ୍ଟ ବ୍ୟକ୍ତିଗତ ବାର୍ତ୍ତାଳାପ\n\nAOSSIE ଓପନ ସୋର୍ସ ସମୁଦାୟ ଦ୍ୱାରା ପ୍ରସ୍ତୁତ, ଆମେ ଉପଯୋଗକର୍ତ୍ତାଙ୍କ ଗୋପନୀୟତା ଓ ସମୁଦାୟ-ଚାଳିତ ବିକାଶକୁ ଅଗ୍ରାଧିକାର ଦେଉ। ସୋସିଆଲ ଅଡ଼ିଓର ଭବିଷ୍ୟତ ଗଢ଼ିବାରେ ଆମ ସହ ଯୋଗ ଦିଅନ୍ତୁ!';

  @override
  String get stable => 'ସ୍ଥାୟୀ';

  @override
  String get usernameCharacterLimit =>
      'ଉପଯୋଗକର୍ତ୍ତା ନାମ ୫ ଅକ୍ଷରରୁ ଅଧିକ ହେବା ଉଚିତ।';

  @override
  String get submit => 'ଜମା ଦିଅନ୍ତୁ';

  @override
  String get rateYourExperience => 'ଆପଣଙ୍କ ଅନୁଭୂତିକୁ ମୂଲ୍ୟାଙ୍କନ କରନ୍ତୁ';

  @override
  String get anonymous => 'ଗୁପ୍ତ';

  @override
  String get noSearchResults => 'କୌଣସି ଖୋଜ ଫଳ ନାହିଁ';

  @override
  String get searchRooms => 'ରୁମ ଖୋଜନ୍ତୁ...';

  @override
  String get searchingRooms => 'ରୁମ ଖୋଜାଯାଉଛି...';

  @override
  String get clearSearch => 'ଖୋଜ ସଫା କରନ୍ତୁ';

  @override
  String get searchError => 'ଖୋଜ ତ୍ରୁଟି';

  @override
  String get searchRoomsError => 'ରୁମ ଖୋଜିବା ବିଫଳ। ଦୟାକରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get searchUpcomingRoomsError =>
      'ଆସନ୍ତା ରୁମ ଖୋଜିବା ବିଫଳ। ଦୟାକରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get search => 'ଖୋଜ';

  @override
  String get clear => 'ସଫା';

  @override
  String shareRoomMessage(
    String roomName,
    String roomDescription,
    int participants,
    String link,
  ) {
    return '🚀 ଏହି ଅସାଧାରଣ ରୁମ ଦେଖନ୍ତୁ: $roomName!\n\n📖 ବିବରଣୀ: $roomDescription\n👥 ଏବେ $participants ଅଂଶଗ୍ରହଣକାରୀଙ୍କ ସହ ଯୋଗ ଦିଅନ୍ତୁ!\n\n🔗 $link';
  }

  @override
  String participantsCount(int count) {
    return '$count ଅଂଶଗ୍ରହଣକାରୀ';
  }

  @override
  String get join => 'ଯୋଗ ଦିଅନ୍ତୁ';

  @override
  String get returnToRoom => 'ଫେରନ୍ତୁ';

  @override
  String get invalidTags => 'ଅବୈଧ ଟ୍ୟାଗ:';

  @override
  String get cropImage => 'ଚିତ୍ର ଛାଣନ୍ତୁ';

  @override
  String get profileSavedSuccessfully => 'ପ୍ରୋଫାଇଲ ଅଦ୍ୟତନ ହୋଇଛି';

  @override
  String get profileUpdatedSuccessfully =>
      'ସମସ୍ତ ପରିବର୍ତ୍ତନ ସଫଳଭାବରେ ସଞ୍ଚୟ ହୋଇଛି।';

  @override
  String get profileUpToDate => 'ପ୍ରୋଫାଇଲ ଅଦ୍ୟତନ ଅଛି';

  @override
  String get noChangesToSave =>
      'କୌଣସି ନୂଆ ପରିବର୍ତ୍ତନ ହୋଇନାହିଁ, ସଞ୍ଚୟ କରିବାର କିଛି ନାହିଁ।';

  @override
  String get connectionFailed => 'ସଂଯୋଗ ବିଫଳ';

  @override
  String get unableToJoinRoom =>
      'ରୁମରେ ଯୋଗ ଦେଇ ହେଉ ନାହିଁ। ଦୟାକରି ନେଟୱର୍କ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get connectionLost => 'ସଂଯୋଗ ହଜିଗଲା';

  @override
  String get unableToReconnect =>
      'ରୁମ ସହ ପୁଣି ସଂଯୁକ୍ତ ହୋଇ ପାରୁ ନାହିଁ। ଦୟାକରି ପୁଣି ଯୋଗ ଦେବାର ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get invalidFormat => 'ଅବୈଧ ଫର୍ମାଟ!';

  @override
  String get usernameAlphanumeric =>
      'ଉପଯୋଗକର୍ତ୍ତା ନାମ ଅଲ୍‌ଫାନ୍ୟୁମେରିକ ହେବ ଏବଂ ବିଶେଷ ଅକ୍ଷର ଧାରଣ କରିବ ନାହିଁ।';

  @override
  String get userProfileCreatedSuccessfully =>
      'ଆପଣଙ୍କ ଉପଯୋଗକର୍ତ୍ତା ପ୍ରୋଫାଇଲ ସଫଳଭାବରେ ତିଆରି ହୋଇଛି।';

  @override
  String get emailVerificationMessage =>
      'ଆଗକୁ ଯାଇବା ପାଇଁ, ଆପଣଙ୍କ ଇମେଲ ଠିକଣା ଯାଞ୍ଚ କରନ୍ତୁ।';

  @override
  String addNewChaptersToStory(String storyName) {
    return '$storyName ରେ ନୂଆ ଅଧ୍ୟାୟ ଯୋଗ କରନ୍ତୁ';
  }

  @override
  String get currentChapters => 'ବର୍ତ୍ତମାନ ଅଧ୍ୟାୟ';

  @override
  String get sourceCodeOnGitHub => 'GitHub ରେ ସୋର୍ସ କୋଡ';

  @override
  String get createAChapter => 'ଏକ ଅଧ୍ୟାୟ ତିଆରି କରନ୍ତୁ';

  @override
  String get chapterTitle => 'ଅଧ୍ୟାୟ ଶୀର୍ଷକ *';

  @override
  String get aboutRequired => 'ବିଷୟରେ *';

  @override
  String get changeCoverImage => 'ଆବରଣ ଚିତ୍ର ବଦଳାନ୍ତୁ';

  @override
  String get uploadAudioFile => 'ଅଡ଼ିଓ ଫାଇଲ ଅପଲୋଡ କରନ୍ତୁ';

  @override
  String get uploadLyricsFile => 'ଗୀତ ଶବ୍ଦ ଫାଇଲ ଅପଲୋଡ କରନ୍ତୁ';

  @override
  String get createChapter => 'ଅଧ୍ୟାୟ ତିଆରି କରନ୍ତୁ';

  @override
  String audioFileSelected(String fileName) {
    return 'ଅଡ଼ିଓ ଫାଇଲ ବାଛ ହୋଇଛି: $fileName';
  }

  @override
  String lyricsFileSelected(String fileName) {
    return 'ଗୀତ ଶବ୍ଦ ଫାଇଲ ବାଛ ହୋଇଛି: $fileName';
  }

  @override
  String get fillAllRequiredFields =>
      'ଦୟାକରି ସମସ୍ତ ଆବଶ୍ୟକ କ୍ଷେତ୍ର ପୂରଣ କରନ୍ତୁ ଏବଂ ଅଡ଼ିଓ ଫାଇଲ ଓ ଗୀତ ଶବ୍ଦ ଫାଇଲ ଅପଲୋଡ କରନ୍ତୁ';

  @override
  String get scheduled => 'ଯୋଜିତ';

  @override
  String get ok => 'ଠିକ ଅଛି';

  @override
  String get roomDescriptionOptional => 'ରୁମ ବିବରଣୀ (ଐଚ୍ଛିକ)';

  @override
  String get deleteAccount => 'ଖାତା ଡ଼ିଲିଟ';

  @override
  String get createYourStory => 'ଆପଣଙ୍କ ଗଳ୍ପ ତିଆରି କରନ୍ତୁ';

  @override
  String get titleRequired => 'ଶୀର୍ଷକ *';

  @override
  String get category => 'ବର୍ଗ *';

  @override
  String get addChapter => 'ଅଧ୍ୟାୟ ଯୋଗ କରନ୍ତୁ';

  @override
  String get createStory => 'ଗଳ୍ପ ତିଆରି କରନ୍ତୁ';

  @override
  String get fillAllRequiredFieldsAndChapter =>
      'ଦୟାକରି ସମସ୍ତ ଆବଶ୍ୟକ କ୍ଷେତ୍ର ପୂରଣ କରନ୍ତୁ, ଅନ୍ତତଃ ଗୋଟିଏ ଅଧ୍ୟାୟ ଯୋଗ କରନ୍ତୁ, ଏବଂ ଆବରଣ ଚିତ୍ର ବାଛନ୍ତୁ।';

  @override
  String get toConfirmType => 'ନିଶ୍ଚିତ କରିବାକୁ, ଟାଇପ କରନ୍ତୁ';

  @override
  String get inTheBoxBelow => 'ନିଚ ବାକ୍ସରେ';

  @override
  String get iUnderstandDeleteMyAccount => 'ମୁଁ ବୁଝୁଛି, ମୋ ଖାତା ଡ଼ିଲିଟ କରନ୍ତୁ';

  @override
  String get whatDoYouWantToListenTo => 'ଆପଣ କ\'ଣ ଶୁଣିବାକୁ ଚାହୁଁଛନ୍ତି?';

  @override
  String get categories => 'ବର୍ଗ';

  @override
  String get stories => 'ଗଳ୍ପ';

  @override
  String get someSuggestions => 'କିଛି ପ୍ରସ୍ତାବ';

  @override
  String get getStarted => 'ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get skip => 'ଛାଡ଼ ଦିଅନ୍ତୁ';

  @override
  String get welcomeToResonate => 'Resonate ରେ ସ୍ୱାଗତ';

  @override
  String get exploreDiverseConversations =>
      'ବିଭିନ୍ନ ବାର୍ତ୍ତାଳାପ ଅନ୍ୱେଷଣ କରନ୍ତୁ';

  @override
  String get yourVoiceMatters => 'ଆପଣଙ୍କ ସ୍ୱର ଗୁରୁତ୍ୱ ରଖେ';

  @override
  String get joinConversationExploreRooms =>
      'ବାର୍ତ୍ତାଳାପରେ ଯୋଗ ଦିଅନ୍ତୁ! ରୁମ ଅନ୍ୱେଷଣ କରନ୍ତୁ, ବନ୍ଧୁଙ୍କ ସହ ଯୁକ୍ତ ହୁଅନ୍ତୁ, ଏବଂ ଦୁନିଆ ସହ ଆପଣଙ୍କ ସ୍ୱର ଭାଗ କରନ୍ତୁ।';

  @override
  String get diveIntoDiverseDiscussions =>
      'ବିଭିନ୍ନ ଆଲୋଚନା ଓ ବିଷୟରେ ଅଂଶ ନିଅନ୍ତୁ। \nଆପଣଙ୍କ ସଙ୍ଗ ମିଳୁଥିବା ରୁମ ଖୋଜନ୍ତୁ ଓ ସମୁଦାୟର ଅଂଶ ହୁଅନ୍ତୁ।';

  @override
  String get atResonateEveryVoiceValued =>
      'Resonate ରେ, ପ୍ରତ୍ୟେକ ସ୍ୱର ମୂଲ୍ୟବାନ। ଆପଣଙ୍କ ଭାବ, ଗଳ୍ପ ଓ ଅଭିଜ୍ଞତା ଅନ୍ୟଙ୍କ ସଙ୍ଗ ବାଣ୍ଟନ୍ତୁ। ଏବେ ଆପଣଙ୍କ ଅଡ଼ିଓ ଯାତ୍ରା ଆରମ୍ଭ କରନ୍ତୁ।';

  @override
  String get notifications => 'ବିଜ୍ଞପ୍ତି';

  @override
  String taggedYouInUpcomingRoom(String username, String subject) {
    return '$username ଆସନ୍ତା ରୁମରେ ଆପଣଙ୍କୁ ଟ୍ୟାଗ କରିଛନ୍ତି: $subject';
  }

  @override
  String taggedYouInRoom(String username, String subject) {
    return '$username ରୁମରେ ଆପଣଙ୍କୁ ଟ୍ୟାଗ କରିଛନ୍ତି: $subject';
  }

  @override
  String likedYourStory(String username, String subject) {
    return '$username ଆପଣଙ୍କ ଗଳ୍ପ ପସନ୍ଦ କରିଛନ୍ତି: $subject';
  }

  @override
  String subscribedToYourRoom(String username, String subject) {
    return '$username ଆପଣଙ୍କ ରୁମ ସଦସ୍ୟ ହୋଇଛନ୍ତି: $subject';
  }

  @override
  String startedFollowingYou(String username) {
    return '$username ଆପଣଙ୍କୁ ଅନୁସରଣ ଆରମ୍ଭ କରିଛନ୍ତି';
  }

  @override
  String get youHaveNewNotification => 'ଆପଣଙ୍କ ପାଇଁ ଏକ ନୂଆ ବିଜ୍ଞପ୍ତି ଅଛି';

  @override
  String get hangOnGoodThingsTakeTime =>
      'ଟିକ ଅପେକ୍ଷା କରନ୍ତୁ, ଭଲ ଜିନିଷ ସମୟ ନେଇଥାଏ 🔍';

  @override
  String get resonateOpenSourceProject =>
      'Resonate ହେଉଛି AOSSIE ଦ୍ୱାରା ରକ୍ଷଣାବେକ୍ଷଣ କରାଯାଉଥିବା ଏକ ଓପନ ସୋର୍ସ ପ୍ରକଳ୍ପ। ଯୋଗଦାନ ପାଇଁ ଆମ github ଦେଖନ୍ତୁ।';

  @override
  String get end => 'ସମାପ୍ତ';

  @override
  String get saveChanges => 'ପରିବର୍ତ୍ତନ ସଞ୍ଚୟ କରନ୍ତୁ';

  @override
  String get discard => 'ବାତିଲ';

  @override
  String get save => 'ସଞ୍ଚୟ';

  @override
  String get changeProfilePicture => 'ପ୍ରୋଫାଇଲ ଚିତ୍ର ବଦଳାନ୍ତୁ';

  @override
  String get camera => 'କ୍ୟାମେରା';

  @override
  String get gallery => 'ଗ୍ୟାଲେରି';

  @override
  String get remove => 'ହଟାନ୍ତୁ';

  @override
  String created(String date) {
    return '$date ରେ ତିଆରି';
  }

  @override
  String get chapters => 'ଅଧ୍ୟାୟ';

  @override
  String get deleteStory => 'ଗଳ୍ପ ଡ଼ିଲିଟ';

  @override
  String createdBy(String creatorName) {
    return '$creatorName ଦ୍ୱାରା ତିଆରି';
  }

  @override
  String get start => 'ଆରମ୍ଭ';

  @override
  String get unsubscribe => 'ସଦସ୍ୟ ବାତିଲ';

  @override
  String get subscribe => 'ସଦସ୍ୟ ହୁଅନ୍ତୁ';

  @override
  String storyCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'drama': 'ନାଟ୍ୟ',
      'comedy': 'ହାସ୍ୟ',
      'horror': 'ଭୟାନକ',
      'romance': 'ରୋମାନ୍ସ',
      'thriller': 'ରୋମାଞ୍ଚ',
      'spiritual': 'ଆଧ୍ୟାତ୍ମିକ',
      'other': 'ଅନ୍ୟ',
    });
    return '$_temp0';
  }

  @override
  String chooseTheme(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'classicTheme': 'କ୍ଲାସିକ୍',
      'timeTheme': 'ସମୟ',
      'vintageTheme': 'ପ୍ରାଚୀନ',
      'amberTheme': 'ଆମ୍ବର',
      'forestTheme': 'ଜଙ୍ଗଲ',
      'creamTheme': 'କ୍ରିମ',
      'other': 'ଅନ୍ୟ',
    });
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ମିନଟ ଆଗରୁ',
      one: '୧ ମିନଟ ଆଗରୁ',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ଘଣ୍ଟା ଆଗରୁ',
      one: '୧ ଘଣ୍ଟା ଆଗରୁ',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ଦିନ ଆଗରୁ',
      one: '୧ ଦିନ ଆଗରୁ',
    );
    return '$_temp0';
  }

  @override
  String get by => 'ଦ୍ୱାରା';

  @override
  String get likes => 'ପସନ୍ଦ';

  @override
  String get lengthMinutes => 'ମି';

  @override
  String get requiredField => 'ଆବଶ୍ୟକ କ୍ଷେତ୍ର';

  @override
  String get onlineUsers => 'ଅନଲାଇନ ଉପଯୋଗକର୍ତ୍ତା';

  @override
  String get noOnlineUsers => 'ବର୍ତ୍ତମାନ କୌଣସି ଉପଯୋଗକର୍ତ୍ତା ଅନଲାଇନ ନାହାନ୍ତି';

  @override
  String get chooseUser => 'ଚାଟ ପାଇଁ ଉପଯୋଗକର୍ତ୍ତା ବାଛନ୍ତୁ';

  @override
  String get quickMatch => 'ଦ୍ରୁତ ମ୍ୟାଚ';

  @override
  String get story => 'ଗଳ୍ପ';

  @override
  String get user => 'ଉପଯୋଗକର୍ତ୍ତା';

  @override
  String get following => 'ଅନୁସରଣ';

  @override
  String get followers => 'ଅନୁଗାମୀ';

  @override
  String get stars => 'ତାରକା';

  @override
  String get friendRequests => 'ବନ୍ଧୁ ଅନୁରୋଧ';

  @override
  String get friendRequestSent => 'ବନ୍ଧୁ ଅନୁରୋଧ ପଠାଯାଇଛି';

  @override
  String friendRequestSentTo(String username) {
    return '$username ଙ୍କ ପାଖକୁ ଆପଣଙ୍କ ବନ୍ଧୁ ଅନୁରୋଧ ପଠାଯାଇଛି।';
  }

  @override
  String get friendRequestCancelled => 'ବନ୍ଧୁ ଅନୁରୋଧ ବାତିଲ';

  @override
  String friendRequestCancelledTo(String username) {
    return '$username ଙ୍କ ପାଖକୁ ଆପଣଙ୍କ ବନ୍ଧୁ ଅନୁରୋଧ ବାତିଲ ହୋଇଛି।';
  }

  @override
  String get requested => 'ଅନୁରୋଧ ହୋଇଛି';

  @override
  String get friends => 'ବନ୍ଧୁ';

  @override
  String get addFriend => 'ବନ୍ଧୁ ଯୋଗ କରନ୍ତୁ';

  @override
  String get friendRequestAccepted => 'ବନ୍ଧୁ ଅନୁରୋଧ ଗ୍ରହଣ';

  @override
  String friendRequestAcceptedTo(String username) {
    return 'ଆପଣ ଏବେ $username ଙ୍କ ସହ ବନ୍ଧୁ ଅଛନ୍ତି।';
  }

  @override
  String get friendRequestDeclined => 'ବନ୍ଧୁ ଅନୁରୋଧ ଅସ୍ୱୀକାର';

  @override
  String friendRequestDeclinedTo(String username) {
    return 'ଆପଣ $username ଙ୍କ ବନ୍ଧୁ ଅନୁରୋଧ ଅସ୍ୱୀକାର କରିଛନ୍ତି।';
  }

  @override
  String get accept => 'ଗ୍ରହଣ';

  @override
  String get callDeclined => 'କଲ ଅସ୍ୱୀକାର';

  @override
  String callDeclinedTo(String username) {
    return 'ଉପଯୋଗକର୍ତ୍ତା $username କଲ ଅସ୍ୱୀକାର କରିଛନ୍ତି।';
  }

  @override
  String get checkForUpdates => 'ଅଦ୍ୟତନ ଯାଞ୍ଚ';

  @override
  String get updateNow => 'ଏବେ ଅଦ୍ୟତନ';

  @override
  String get updateLater => 'ପରେ';

  @override
  String get updateSuccessful => 'ଅଦ୍ୟତନ ସଫଳ';

  @override
  String get updateSuccessfulMessage => 'Resonate ସଫଳଭାବରେ ଅଦ୍ୟତନ ହୋଇଛି!';

  @override
  String get updateCancelled => 'ଅଦ୍ୟତନ ବାତିଲ';

  @override
  String get updateCancelledMessage =>
      'ଉପଯୋଗକର୍ତ୍ତାଙ୍କ ଦ୍ୱାରା ଅଦ୍ୟତନ ବାତିଲ ହୋଇଛି';

  @override
  String get updateFailed => 'ଅଦ୍ୟତନ ବିଫଳ';

  @override
  String get updateFailedMessage =>
      'ଅଦ୍ୟତନ ବିଫଳ ହେଲା। ଦୟାକରି Play Store ରୁ ଆପ୍‌ଟିକୁ ମାନୁଆଲ୍ ଭାବେ ଅଦ୍ୟତନ କରନ୍ତୁ।';

  @override
  String get updateError => 'ଅଦ୍ୟତନ ତ୍ରୁଟି';

  @override
  String get updateErrorMessage =>
      'ଅଦ୍ୟତନ ସମୟରେ ଏକ ତ୍ରୁଟି ଘଟିଛି। ଦୟାକରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get platformNotSupported => 'ପ୍ଲାଟଫର୍ମ ସମର୍ଥିତ ନୁହେଁ';

  @override
  String get platformNotSupportedMessage =>
      'ଅଦ୍ୟତନ ଯାଞ୍ଚ କେବଳ Android ଡ଼ିଭାଇସରେ ଉପଲବ୍ଧ';

  @override
  String get updateCheckFailed => 'ଅଦ୍ୟତନ ଯାଞ୍ଚ ବିଫଳ';

  @override
  String get updateCheckFailedMessage =>
      'ଅଦ୍ୟତନ ଯାଞ୍ଚ ସମ୍ଭବ ହୋଇ ପାରିଲା ନାହିଁ। ଦୟାକରି ପରେ ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get upToDateTitle => 'ଆପଣ ଅଦ୍ୟତନ ଅଛନ୍ତି!';

  @override
  String get upToDateMessage =>
      'ଆପଣ Resonate ର ସର୍ବଶେଷ ସଂସ୍କରଣ ବ୍ୟବହାର କରୁଛନ୍ତି';

  @override
  String get updateAvailableTitle => 'ଅଦ୍ୟତନ ଉପଲବ୍ଧ!';

  @override
  String get updateAvailableMessage =>
      'Play Store ରେ Resonate ର ଏକ ନୂଆ ସଂସ୍କରଣ ଉପଲବ୍ଧ';

  @override
  String get updateFeaturesImprovement =>
      'ସର୍ବଶେଷ ଫିଚର ଓ ଉନ୍ନତି ପ୍ରାପ୍ତ କରନ୍ତୁ!';

  @override
  String get failedToRemoveRoom => 'ରୁମ ହଟାଇ ହୋଇ ପାରିଲା ନାହିଁ';

  @override
  String get failedToCreateRoom => 'ରୁମ୍ ତିଆରି କରିବାରେ ବିଫଳ';

  @override
  String get roomChat => 'ରୁମ୍ ଚାଟ୍';

  @override
  String get failedToResend => 'ପୁଣି ପଠାଇବାରେ ବିଫଳ';

  @override
  String get edited => ' (ସମ୍ପାଦିତ)';

  @override
  String get failedToSendTapRetry =>
      'ପଠାଇବାରେ ବିଫଳ। ପୁଣି ଚେଷ୍ଟା କରିବାକୁ ବାର୍ତ୍ତା ଉପରେ ଟ୍ୟାପ୍ କରନ୍ତୁ।';

  @override
  String get saySomething => 'କିଛି କୁହନ୍ତୁ';

  @override
  String get tapToRetry => 'ପୁଣି ଚେଷ୍ଟା କରିବାକୁ ଟ୍ୟାପ୍ କରନ୍ତୁ';

  @override
  String get retry => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get roomRemovedSuccessfully => 'ରୁମ ଆପଣଙ୍କ ତାଲିକାରୁ ସଫଳଭାବରେ ହଟାଯାଇଛି';

  @override
  String get alert => 'ସତର୍କ';

  @override
  String get removedFromRoom => 'ଆପଣଙ୍କୁ ରୁମରୁ ରିପୋର୍ଟ ବା ବାହାର କରାଯାଇଛି';

  @override
  String get roomEnded => 'ରୁମ୍ ସମାପ୍ତ';

  @override
  String get roomEndedMessage => 'ଏହି ରୁମ୍ ସମାପ୍ତ ହୋଇଛି';

  @override
  String reportType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'harassment': 'ହଇରାଣ / ଘୃଣ୍ୟ ଭାଷଣ',
      'abuse': 'ଅପ ବ୍ୟବହାର / ହିଂସା',
      'spam': 'ସ୍ପ୍ୟାମ / ଠକାମି / ଜାଲିଆତି',
      'impersonation': 'ପ୍ରତିରୂପଣ / ନକଲ ଖାତା',
      'illegal': 'ଅବୈଧ କାର୍ଯ୍ୟ',
      'selfharm': 'ଆତ୍ମ-କ୍ଷତି / ଆତ୍ମହତ୍ୟା / ମାନସିକ ସ୍ୱାସ୍ଥ୍ୟ',
      'misuse': 'ପ୍ଲାଟଫର୍ମ ଅପ ବ୍ୟବହାର',
      'other': 'ଅନ୍ୟ',
    });
    return '$_temp0';
  }

  @override
  String get userBlockedFromResonate =>
      'ଆପଣ ଅନେକ ଉପଯୋଗକର୍ତ୍ତାଙ୍କ ଦ୍ୱାରା ରିପୋର୍ଟ ହୋଇଛନ୍ତି ଏବଂ Resonate ବ୍ୟବହାରରୁ ବ୍ଲକ ହୋଇଛନ୍ତି। ଯଦି ଏହା ଭୁଲ ବୋଲି ଭାବୁଛନ୍ତି, ଦୟାକରି AOSSIE ଙ୍କ ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ।';

  @override
  String get reportParticipant => 'ଅଂଶଗ୍ରହଣକାରୀ ରିପୋର୍ଟ';

  @override
  String get selectReportType => 'ଦୟାକରି ଏକ ରିପୋର୍ଟ ପ୍ରକାର ବାଛନ୍ତୁ';

  @override
  String get reportSubmitted => 'ରିପୋର୍ଟ ସଫଳଭାବରେ ଜମା ହୋଇଛି';

  @override
  String get reportFailed => 'ରିପୋର୍ଟ ଜମା ବିଫଳ';

  @override
  String get additionalDetailsOptional => 'ଅତିରିକ୍ତ ବିବରଣୀ (ଐଚ୍ଛିକ)';

  @override
  String get submitReport => 'ରିପୋର୍ଟ ଜମା ଦିଅନ୍ତୁ';

  @override
  String get actionBlocked => 'କ୍ରିୟା ଅବରୁଦ୍ଧ';

  @override
  String get cannotStopRecording =>
      'ଆପଣ ରେକର୍ଡ଼ିଂ ହାତୀ ବନ୍ଦ କରିପାରିବେ ନାହିଁ, ରୁମ ବନ୍ଦ ହେଲେ ରେକର୍ଡ଼ିଂ ସ୍ୱୟଂଚାଳିତ ଭାବେ ବନ୍ଦ ହେବ।';

  @override
  String get liveChapter => 'ଲାଇଭ ଅଧ୍ୟାୟ';

  @override
  String get viewOrEditLyrics => 'ଗୀତ ଶବ୍ଦ ଦେଖନ୍ତୁ ବା ସଂପାଦନ କରନ୍ତୁ';

  @override
  String get close => 'ବନ୍ଦ';

  @override
  String get verifyChapterDetails => 'ଅଧ୍ୟାୟ ବିବରଣୀ ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get author => 'ଲେଖକ';

  @override
  String get startLiveChapter => 'ଏକ ଲାଇଭ ଅଧ୍ୟାୟ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get fillAllFields => 'ଦୟାକରି ସମସ୍ତ ଆବଶ୍ୟକ କ୍ଷେତ୍ର ପୂରଣ କରନ୍ତୁ';

  @override
  String get noRecordingError =>
      'ଆପଣ ଅଧ୍ୟାୟ ପାଇଁ କିଛି ରେକର୍ଡ଼ କରିନାହାନ୍ତି। ରୁମ ଛାଡ଼ିବା ପୂର୍ବରୁ ଦୟାକରି ଏକ ଅଧ୍ୟାୟ ରେକର୍ଡ଼ କରନ୍ତୁ';

  @override
  String get audioOutput => 'ଅଡିଓ ଆଉଟପୁଟ୍';

  @override
  String get selectPreferredSpeaker => 'ଆପଣଙ୍କ ପସନ୍ଦର ସ୍ପିକର ବାଛନ୍ତୁ';

  @override
  String get done => 'ହୋଇଗଲା';

  @override
  String get deleteMessageTitle => 'ବାର୍ତ୍ତା ବିଲୋପ କରନ୍ତୁ';

  @override
  String get deleteMessageContent =>
      'ଆପଣ ନିଶ୍ଚିତ କି ଏହି ବାର୍ତ୍ତାକୁ ବିଲୋପ କରିବାକୁ ଚାହାଁନ୍ତି?';

  @override
  String get thisMessageWasDeleted => 'ଏହି ବାର୍ତ୍ତା ବିଲୋପ କରାଯାଇଛି';

  @override
  String get failedToDeleteMessage => 'ବାର୍ତ୍ତା ବିଲୋପ କରିବାରେ ବିଫଳ';

  @override
  String get noFriendsYet => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ସାଙ୍ଗ ନାହାଁନ୍ତି';

  @override
  String get noFriendsDescription =>
      'ଆପଣଙ୍କ ସାଙ୍ଗ ତାଲିକା ଖାଲି ଅଛି। ଲୋକଙ୍କ ସହ ଯୋଡ଼ି ହୋଇ ଆପଣଙ୍କ ନେଟୱାର୍କ ବଢ଼ାନ୍ତୁ!';

  @override
  String get findFriends => 'ସାଙ୍ଗ ଖୋଜନ୍ତୁ';

  @override
  String get inviteFriend => 'ସାଙ୍ଗକୁ ନିମନ୍ତ୍ରଣ କରନ୍ତୁ';

  @override
  String get noFriendRequestsYet => 'କୌଣସି ବନ୍ଧୁତା ଅନୁରୋଧ ନାହିଁ';

  @override
  String get noFriendRequestsDescription =>
      'ଆପଣଙ୍କର କୌଣସି ବିଚାରାଧୀନ ବନ୍ଧୁତା ଅନୁରୋଧ ନାହିଁ। ସାଙ୍ଗମାନଙ୍କୁ ଯୋଡ଼ି ହେବା ପାଇଁ ନିମନ୍ତ୍ରଣ କରନ୍ତୁ!';

  @override
  String inviteToResonate(String url) {
    return 'ନମସ୍କାର! Resonate ରେ ମୋ ସହ ଯୋଗ ଦିଅନ୍ତୁ - ଏକ ସାମାଜିକ ଅଡିଓ ପ୍ଲାଟଫର୍ମ ଯେଉଁଠାରେ ପ୍ରତ୍ୟେକ ସ୍ୱରର ମୂଲ୍ୟ ଅଛି। ଏବେ ଡାଉନଲୋଡ୍ କରନ୍ତୁ: $url';
  }

  @override
  String get usernameInvalidFormat =>
      'ଦୟାକରି ଏକ ବୈଧ ଉପଯୋଗକର୍ତ୍ତା ନାମ ଦିଅନ୍ତୁ। କେବଳ ଅକ୍ଷର, ସଂଖ୍ୟା, ବିନ୍ଦୁ, ଅଣ୍ଡରସ୍କୋର ଏବଂ ହାଇଫେନ୍ ଅନୁମୋଦିତ।';

  @override
  String get usernameAlreadyTaken =>
      'ଏହି ଉପଯୋଗକର୍ତ୍ତା ନାମ ପୂର୍ବରୁ ନିଆଯାଇଛି। ଅନ୍ୟ ଏକ ନାମ ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get poll => 'ପୋଲ୍';

  @override
  String get createPoll => 'ପୋଲ୍ ତିଆରି କରନ୍ତୁ';

  @override
  String get pollQuestionLabel => 'ପ୍ରଶ୍ନ';

  @override
  String get pollQuestionHint => 'ଏକ ପ୍ରଶ୍ନ ପଚାରନ୍ତୁ…';

  @override
  String pollOptionHint(int number) {
    return 'ବିକଳ୍ପ $number';
  }

  @override
  String get addPollOption => 'ବିକଳ୍ପ ଯୋଡ଼ନ୍ତୁ';

  @override
  String get removePollOption => 'ବିକଳ୍ପ ହଟାନ୍ତୁ';

  @override
  String pollVotesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଭୋଟ୍',
      one: '୧ଟି ଭୋଟ୍',
      zero: 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଭୋଟ୍ ନାହିଁ',
    );
    return '$_temp0';
  }

  @override
  String get endPoll => 'ପୋଲ୍ ସମାପ୍ତ କରନ୍ତୁ';

  @override
  String get endPollConfirmTitle => 'ଏହି ପୋଲ୍ ସମାପ୍ତ କରିବେ?';

  @override
  String get endPollConfirmContent =>
      'ସମସ୍ତଙ୍କ ପାଇଁ ଭୋଟିଂ ବନ୍ଦ ହୋଇଯିବ। ଏହାକୁ ପୂର୍ବାବସ୍ଥାକୁ ଫେରାଇ ହେବ ନାହିଁ।';

  @override
  String get pollFinalResults => 'ଅନ୍ତିମ ଫଳାଫଳ';

  @override
  String get pollEnterQuestion => 'ଦୟାକରି ଏକ ପ୍ରଶ୍ନ ଲେଖନ୍ତୁ';

  @override
  String get pollNeedTwoOptions => 'ଦୟାକରି ଅତିକମରେ ୨ଟି ବିକଳ୍ପ ଦିଅନ୍ତୁ';

  @override
  String get pollUnavailable => 'ଏହି ପୋଲ୍ ଆଉ ଉପଲବ୍ଧ ନାହିଁ';

  @override
  String get failedToCreatePoll => 'ପୋଲ୍ ତିଆରି କରିବାରେ ବିଫଳ';

  @override
  String get failedToVote => 'ଆପଣଙ୍କ ଭୋଟ୍ ରେକର୍ଡ କରିବାରେ ବିଫଳ';

  @override
  String get failedToEndPoll => 'ପୋଲ୍ ସମାପ୍ତ କରିବାରେ ବିଫଳ';

  @override
  String get activityStatus => 'ସକ୍ରିୟତା ସ୍ଥିତି';

  @override
  String get activityStatusSubtitle =>
      'କିଏ ଆପଣଙ୍କ ସହ ଯୋଗାଯୋଗ କରିପାରିବ ତାହା ବାଛନ୍ତୁ';

  @override
  String get activityOnline => 'ଅନଲାଇନ୍';

  @override
  String get activityOnlineDescription => 'କଲ୍ ପାଇଁ ଉପଲବ୍ଧ';

  @override
  String get activityDnd => 'ବିରକ୍ତ କରନ୍ତୁ ନାହିଁ';

  @override
  String get activityDndDescription => 'ଆସୁଥିବା କଲ୍ ଅବରୋଧିତ';

  @override
  String get activityInRoom => 'ସେସନରେ ଅଛନ୍ତି';

  @override
  String get activityInRoomDescription => 'ଲାଇଭ୍ ସେସନରେ ଅଛନ୍ତି, କଲ୍ ଅବରୋଧିତ';

  @override
  String get activityInvisible => 'ଅଦୃଶ୍ୟ';

  @override
  String get activityInvisibleDescription =>
      'ଆପଣ ଅଫଲାଇନ୍ ଦେଖାଯିବେ, ତଥାପି କଲ୍ ଆସିବ';

  @override
  String get activityOffline => 'ଅଫଲାଇନ୍';

  @override
  String get activityOfflineDescription => 'ଏବେ ଆପରେ ନାହାଁନ୍ତି';

  @override
  String get activityStatusUpdateFailed =>
      'ଆପଣଙ୍କ ଉପଲବ୍ଧତା ଅଦ୍ୟତନ ହୋଇପାରିଲା ନାହିଁ';

  @override
  String get callBlocked => 'ଏବେ କଲ୍ କରିହେବ ନାହିଁ';

  @override
  String callBlockedDnd(String username) {
    return '$username \'ବିରକ୍ତ କରନ୍ତୁ ନାହିଁ\' ଚାଲୁ କରିଛନ୍ତି।';
  }

  @override
  String get achievements => 'ସଫଳତା';

  @override
  String get achievementsSubtitle =>
      'ଆପଣ ଯାହା ଅର୍ଜନ କରିଛନ୍ତି, ଏବଂ ଆଗକୁ କ\'ଣ ଅଛି।';

  @override
  String get creatorAchievementsSubtitle =>
      'ଏହି ଉପଯୋଗକର୍ତ୍ତା Resonate ରେ କେତେ ସକ୍ରିୟ ରହିଛନ୍ତି।';

  @override
  String get noBadgesYet =>
      'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ବ୍ୟାଜ୍ ନାହିଁ। ବ୍ୟାଜ୍ ପାଇବା ପାଇଁ ରୁମ୍ ଆୟୋଜନ କରନ୍ତୁ, ପରିଚାଳନା କରନ୍ତୁ ଏବଂ ଅଂଶଗ୍ରହଣ କରନ୍ତୁ।';

  @override
  String get badgeLocked => 'ଲକ୍ ଅଛି';

  @override
  String badgeProgress(int current, int target) {
    return '$target ମଧ୍ୟରୁ $current';
  }

  @override
  String get badgeUnlocked => 'ବ୍ୟାଜ୍ ଅନଲକ୍ ହେଲା';

  @override
  String badgeUnlockedMessage(String badge) {
    return 'ଆପଣ $badge ଅର୍ଜନ କରିଛନ୍ତି।';
  }

  @override
  String get badgeCategoryHosting => 'ଆୟୋଜନ';

  @override
  String get badgeCategoryModeration => 'ପରିଚାଳନା';

  @override
  String get badgeCategoryEcho => 'ଅଂଶଗ୍ରହଣ';

  @override
  String get badgeCategoryRhythm => 'ନିୟମିତତା';

  @override
  String get badgeCategoryCore => 'ଦୀର୍ଘସ୍ଥାୟିତା';

  @override
  String get badgeWelcomer => 'ସ୍ୱାଗତକାରୀ';

  @override
  String get badgeIcon => 'ଆଇକନ୍';

  @override
  String get badgeMaestro => 'ଓସ୍ତାଦ';

  @override
  String get badgeGuard => 'ପ୍ରହରୀ';

  @override
  String get badgeSentinel => 'ଜଗୁଆଳି';

  @override
  String get badgeWarden => 'ସଂରକ୍ଷକ';

  @override
  String get badgeEcho => 'ପ୍ରତିଧ୍ୱନି';

  @override
  String get badgeRhythm => 'ଲୟ';

  @override
  String get badgeCore => 'ମୂଳ';

  @override
  String badgeHostingDescription(int count) {
    return 'ପାଞ୍ଚରୁ ଅଧିକ ଲୋକଙ୍କ ସହ $countଟି ରୁମ୍ ଆୟୋଜନ କରିଛନ୍ତି।';
  }

  @override
  String badgeModerationDescription(int count) {
    return 'ପାଞ୍ଚରୁ ଅଧିକ ଲୋକଙ୍କ ସହ $countଟି ରୁମ୍ ପରିଚାଳନା କରିଛନ୍ତି।';
  }

  @override
  String badgeEchoDescription(int count) {
    return 'ଚାଟ୍, ପୋଲ୍ ଏବଂ ଭୋଟ୍ ମାଧ୍ୟମରେ $count ଥର ଅଂଶଗ୍ରହଣ କରିଛନ୍ତି।';
  }

  @override
  String badgeRhythmDescription(int count) {
    return 'ଲଗାତାର $count ଦିନ ଉପସ୍ଥିତ ରହିଛନ୍ତି।';
  }

  @override
  String badgeCoreDescription(int count) {
    return '$countଟି ଭିନ୍ନ ଦିନରେ ସକ୍ରିୟ ଥିଲେ।';
  }

  @override
  String get statRoomsHosted => 'ଆୟୋଜିତ ରୁମ୍';

  @override
  String get statRoomsModerated => 'ପରିଚାଳିତ ରୁମ୍';

  @override
  String get statInteractions => 'ପାରସ୍ପରିକ କ୍ରିୟା';

  @override
  String get statActiveDays => 'ସକ୍ରିୟ ଦିନ';

  @override
  String get statStreak => 'ଲଗାତାର ଦିନ';

  @override
  String statStreakBest(int count) {
    return 'ସର୍ବୋତ୍ତମ $count';
  }

  @override
  String get showOnProfile => 'ଆପଣଙ୍କ ପ୍ରୋଫାଇଲରେ ଦେଖାନ୍ତୁ';

  @override
  String get showOnProfileHint =>
      'ନାମ ପାଖରେ ରହିବା ପାଇଁ ଦୁଇଟି ପର୍ଯ୍ୟନ୍ତ ବ୍ୟାଜ୍, ଏବଂ ଅବତାରରେ ଲଗାଇବା ପାଇଁ ଗୋଟିଏ ବାଛନ୍ତୁ।';

  @override
  String get badgeShownAsPill => 'ଆପଣଙ୍କ ନାମ ପାଖରେ';

  @override
  String get badgeShownOnAvatar => 'ଆପଣଙ୍କ ଅବତାରରେ';

  @override
  String get badgePillLimitReached => 'ଆପଣ ନାମ ପାଖରେ ଦୁଇଟି ବ୍ୟାଜ୍ ଦେଖାଇପାରିବେ।';

  @override
  String get badgeShowcaseFailed => 'ଆପଣଙ୍କ ବ୍ୟାଜ୍ ଅଦ୍ୟତନ ହୋଇପାରିଲା ନାହିଁ।';

  @override
  String get interests => 'ଆଗ୍ରହ';

  @override
  String interestsHint(int count) {
    return '$countଟି ପର୍ଯ୍ୟନ୍ତ ଆଗ୍ରହ ବାଛନ୍ତୁ, ଯାହାଦ୍ୱାରା ସମାନ ପସନ୍ଦର ଲୋକମାନେ ଆପଣଙ୍କୁ ଖୋଜିପାରିବେ।';
  }

  @override
  String get interestsOptionalHint =>
      'ଏହା ଇଚ୍ଛାଧୀନ — ଆପଣଙ୍କ ପ୍ରୋଫାଇଲକୁ ଆଗ୍ରହ ସନ୍ଧାନରୁ ବାହାରେ ରଖିବାକୁ ଖାଲି ଛାଡ଼ନ୍ତୁ।';

  @override
  String get interestsOptional => 'ଆଗ୍ରହ (ଇଚ୍ଛାଧୀନ)';

  @override
  String interestLabel(String interest) {
    String _temp0 = intl.Intl.selectLogic(interest, {
      'ai': 'AI',
      'music': 'ସଙ୍ଗୀତ',
      'fitness': 'ଫିଟନେସ୍',
      'anime': 'ଆନିମେ',
      'gaming': 'ଗେମିଂ',
      'technology': 'ପ୍ରଯୁକ୍ତିବିଦ୍ୟା',
      'movies': 'ଚଳଚ୍ଚିତ୍ର',
      'books': 'ବହି',
      'art': 'କଳା',
      'travel': 'ଭ୍ରମଣ',
      'food': 'ଖାଦ୍ୟ',
      'sports': 'କ୍ରୀଡ଼ା',
      'business': 'ବ୍ୟବସାୟ',
      'science': 'ବିଜ୍ଞାନ',
      'comedy': 'ହାସ୍ୟ',
      'wellness': 'ସୁସ୍ଥତା',
      'other': 'ଅନ୍ୟ',
    });
    return '$_temp0';
  }

  @override
  String interestLimitReached(int count) {
    return 'ଆପଣ $countଟି ପର୍ଯ୍ୟନ୍ତ ଆଗ୍ରହ ବାଛିପାରିବେ।';
  }

  @override
  String get interestsUpdated => 'ଆପଣଙ୍କ ଆଗ୍ରହ ଅଦ୍ୟତନ ହେଲା।';

  @override
  String get interestsUpdateFailed => 'ଆପଣଙ୍କ ଆଗ୍ରହ ଅଦ୍ୟତନ ହୋଇପାରିଲା ନାହିଁ।';

  @override
  String get filterByInterest => 'ଆଗ୍ରହ ଅନୁସାରେ ଛାଣନ୍ତୁ';

  @override
  String get interestFilterHint =>
      'ସମାନ ଆଗ୍ରହ ଥିବା ଲୋକଙ୍କୁ ଖୋଜିବା ପାଇଁ ଏକ ବା ଅଧିକ ଆଗ୍ରହ ବାଛନ୍ତୁ।';

  @override
  String get noProfilesForInterests =>
      'ଏହି ଆଗ୍ରହ ସହ ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ପ୍ରୋଫାଇଲ୍ ମେଳ ଖାଉନାହିଁ।';

  @override
  String get interestFilterFailed =>
      'ମେଳ ଖାଉଥିବା ପ୍ରୋଫାଇଲ୍ ଲୋଡ୍ ହୋଇପାରିଲା ନାହିଁ।';

  @override
  String get profiles => 'ପ୍ରୋଫାଇଲ୍';

  @override
  String get storyTags => 'ଟ୍ୟାଗ୍ (ଇଚ୍ଛାଧୀନ)';

  @override
  String get storyTagsHint =>
      '“tech talks” ପରି ନିଜର ଟ୍ୟାଗ୍ ଯୋଡ଼ନ୍ତୁ, ଯାହାଦ୍ୱାରା ଶ୍ରୋତାମାନେ ଏହି କାହାଣୀ ଖୋଜିପାରିବେ।';

  @override
  String get addTag => 'ଟ୍ୟାଗ୍ ଯୋଡ଼ନ୍ତୁ';

  @override
  String tagLimitReached(int count) {
    return 'ଆପଣ $countଟି ପର୍ଯ୍ୟନ୍ତ ଟ୍ୟାଗ୍ ଯୋଡ଼ିପାରିବେ।';
  }

  @override
  String removeTag(String tag) {
    return 'ଟ୍ୟାଗ୍ $tag ହଟାନ୍ତୁ';
  }

  @override
  String callBlockedInRoom(String username) {
    return '$username ଏକ ଲାଇଭ୍ ସେସନରେ ଅଛନ୍ତି।';
  }

  @override
  String get recordedChapters => 'ରେକର୍ଡ ହୋଇଥିବା ଅଧ୍ୟାୟ';

  @override
  String get noRecordedChapters => 'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ରେକର୍ଡ ହୋଇନାହିଁ';

  @override
  String get noRecordedChaptersMessage =>
      'ଆପଣ ରେକର୍ଡ କରୁଥିବା ଲାଇଭ୍ ଅଧ୍ୟାୟଗୁଡ଼ିକ ବିଲୋପ ନକରିବା ପର୍ଯ୍ୟନ୍ତ ଏହି ଡିଭାଇସରେ ରହିବ।';

  @override
  String get recordedChaptersLoadFailed =>
      'ଆପଣଙ୍କ ରେକର୍ଡିଂଗୁଡ଼ିକ ଲୋଡ୍ ହୋଇପାରିଲା ନାହିଁ';

  @override
  String get untitledRecording => 'ଶୀର୍ଷକହୀନ ରେକର୍ଡିଂ';

  @override
  String get recordedOn => 'ରେକର୍ଡ ତାରିଖ';

  @override
  String get recordingLength => 'ଅବଧି';

  @override
  String get audioFile => 'ଫାଇଲ୍';

  @override
  String get transcript => 'ଲିଖିତ ରୂପ';

  @override
  String get noTranscript =>
      'ଏହି ରେକର୍ଡିଂ ପାଇଁ କୌଣସି ଲିଖିତ ରୂପ ତିଆରି ହୋଇନାହିଁ।';

  @override
  String get deleteRecording => 'ରେକର୍ଡିଂ ବିଲୋପ କରନ୍ତୁ';

  @override
  String get deleteRecordingMessage =>
      'ଏହା ଏହି ଡିଭାଇସରୁ ଅଡିଓ ଏବଂ ଲିଖିତ ରୂପ ହଟାଇଦେବ। ଏହାକୁ ପୂର୍ବାବସ୍ଥାକୁ ଫେରାଇ ହେବ ନାହିଁ।';

  @override
  String get recordingDeleted => 'ରେକର୍ଡିଂ ବିଲୋପ ହେଲା';

  @override
  String get deleteRecordingFailed => 'ରେକର୍ଡିଂ ବିଲୋପ ହୋଇପାରିଲା ନାହିଁ';

  @override
  String get noListenersYet => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଶ୍ରୋତା ନାହାଁନ୍ତି';

  @override
  String get noParticipantsYet => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଅଂଶଗ୍ରହଣକାରୀ ନାହାଁନ୍ତି';

  @override
  String get transcribing => 'ରେକର୍ଡିଂକୁ ଲିଖିତ ରୂପ ଦିଆଯାଉଛି…';

  @override
  String get transcriptionFailed =>
      'ଲିଖିତ ରୂପ ତିଆରି ବିଫଳ — ଆପଣ ନିଜେ ଗୀତର ଶବ୍ଦ ଟାଇପ୍ କରିପାରିବେ।';

  @override
  String get playRecording => 'ରେକର୍ଡିଂ ଚଲାନ୍ତୁ';

  @override
  String get pauseRecording => 'ରେକର୍ଡିଂ ବିରତ କରନ୍ତୁ';

  @override
  String get playbackBlockedInSession =>
      'ରେକର୍ଡିଂ ଚଲାଇବା ପାଇଁ ଲାଇଭ୍ ସେସନ୍ ଛାଡ଼ନ୍ତୁ।';

  @override
  String fileTooLarge(String what, String size, String limit) {
    return 'ଆପଣଙ୍କ $what ର ଆକାର $size। ଫାଇଲ୍ $limit ରୁ ଛୋଟ ହେବା ଆବଶ୍ୟକ।';
  }

  @override
  String uploadFailed(String what) {
    return '$what ଅପଲୋଡ୍ ହୋଇପାରିଲା ନାହିଁ। ଦୟାକରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String get earpiece => 'ଇୟରପିସ୍';

  @override
  String get headsetTakesPriority =>
      'ହେଡସେଟ୍ ଲାଗିଥିବା ବା ପେୟାର୍ ହୋଇଥିବା ସମୟରେ ତାହାକୁ ପ୍ରାଥମିକତା ମିଳେ।';

  @override
  String get audioOutputNotSwitchable =>
      'ଏହି ଡିଭାଇସରେ ଅଡିଓ ଆଉଟପୁଟ୍ ବଦଳାଇ ହେବ ନାହିଁ।';

  @override
  String get loudspeaker => 'ଲାଉଡସ୍ପିକର';

  @override
  String get callReliability => 'କଲ୍ ନିର୍ଭରଯୋଗ୍ୟତା';

  @override
  String get eulaTitle => 'ଅନ୍ତିମ ଉପଯୋଗକର୍ତ୍ତା ଲାଇସେନ୍ସ ଚୁକ୍ତି';

  @override
  String get eulaBody =>
      'Resonate କୁ ସ୍ୱାଗତ। ଆପ୍ ବ୍ୟବହାର କରିବା ପୂର୍ବରୁ ଦୟାକରି ଏହି ଅନ୍ତିମ ଉପଯୋଗକର୍ତ୍ତା ଲାଇସେନ୍ସ ଚୁକ୍ତି (\"ଚୁକ୍ତି\") ଧ୍ୟାନର ସହ ପଢ଼ନ୍ତୁ। \"ସମ୍ମତ\" ଉପରେ ଟ୍ୟାପ୍ କରି ଆପଣ ଏହି ସର୍ତ୍ତଗୁଡ଼ିକ ସ୍ୱୀକାର କରନ୍ତି। ଯଦି ଆପଣ ସମ୍ମତ ନୁହଁନ୍ତି, \"ଅସ୍ୱୀକାର\" ଉପରେ ଟ୍ୟାପ୍ କରନ୍ତୁ ଏବଂ ଆପଣଙ୍କୁ ସାଇନ୍ ଆଉଟ୍ କରାଯିବ।\n\n1. ସର୍ତ୍ତ ସ୍ୱୀକୃତି\nResonate ଏକ ସାମାଜିକ ଭଏସ୍ ପ୍ଲାଟଫର୍ମ ଯେଉଁଠାରେ ଆପଣ ଲାଇଭ୍ ଅଡିଓ ରୁମରେ ଯୋଗ ଦେଇପାରିବେ ଓ ଆୟୋଜନ କରିପାରିବେ, କାହାଣୀ ପ୍ରକାଶ କରିପାରିବେ, ଚାଟ୍ କରିପାରିବେ ଏବଂ ଅନ୍ୟମାନଙ୍କ ସହ ଯୋଡ଼ି ହୋଇପାରିବେ। Resonate ବ୍ୟବହାର କରି ଆପଣ ଏହି ଚୁକ୍ତି ମାନିବାକୁ ଏବଂ ସମସ୍ତ ପ୍ରଯୁଜ୍ୟ ଆଇନ ପାଳନ କରିବାକୁ ସମ୍ମତ ହୁଅନ୍ତି।\n\n2. ଯୋଗ୍ୟତା\nResonate ବ୍ୟବହାର କରିବା ପାଇଁ ଆପଣଙ୍କ ବୟସ ଅତିକମରେ 18 ବର୍ଷ, କିମ୍ବା ଆପଣଙ୍କ ଦେଶରେ ଡିଜିଟାଲ୍ ସମ୍ମତିର ସର୍ବନିମ୍ନ ବୟସ ହେବା ଆବଶ୍ୟକ। ଯଦି ଆପଣ ନାବାଳକ, ତେବେ ଆପ୍ ବ୍ୟବହାର ପାଇଁ ପିତାମାତା ବା ଅଭିଭାବକଙ୍କ ଅନୁମତି ରହିବା ଆବଶ୍ୟକ।\n\n3. ଉପଯୋଗକର୍ତ୍ତାଙ୍କ ଦ୍ୱାରା ସୃଷ୍ଟ ବିଷୟବସ୍ତୁ\nResonate ରେ ଉପଯୋଗକର୍ତ୍ତାମାନେ ସୃଷ୍ଟି କରିଥିବା ଅଡିଓ, ଲେଖା ଏବଂ ଅନ୍ୟ ବିଷୟବସ୍ତୁ ଥାଏ। ଆପଣ ସୃଷ୍ଟି କରୁଥିବା, କହୁଥିବା, ପ୍ରକାଶ ବା ସେୟାର୍ କରୁଥିବା ବିଷୟବସ୍ତୁ ଏବଂ ଆପ୍ ବ୍ୟବହାର ସମୟରେ ଆପଣଙ୍କ ଆଚରଣ ପାଇଁ ଆପଣ ସମ୍ପୂର୍ଣ୍ଣ ଦାୟୀ।\n\n4. ଆପତ୍ତିଜନକ ବିଷୟବସ୍ତୁ ଓ ଦୁର୍ବ୍ୟବହାର ପ୍ରତି ଶୂନ୍ୟ ସହନଶୀଳତା\nଆପତ୍ତିଜନକ ବିଷୟବସ୍ତୁ ବା ଦୁର୍ବ୍ୟବହାରକୁ ଆଦୌ ସହ୍ୟ କରାଯାଏ ନାହିଁ। ଆପଣ ବେଆଇନ, ଘୃଣାପୂର୍ଣ୍ଣ, ହଇରାଣକାରୀ, ଧମକପୂର୍ଣ୍ଣ, ମାନହାନିକର, ଅଶ୍ଳୀଳ, ଯୌନଗତ ଭାବେ ସ୍ପଷ୍ଟ କିମ୍ବା ଅନ୍ୟର ଅଧିକାର ଉଲ୍ଲଂଘନ କରୁଥିବା ବିଷୟବସ୍ତୁ ସୃଷ୍ଟି, ପୋଷ୍ଟ, ଷ୍ଟ୍ରିମ୍ ବା ସେୟାର୍ ନକରିବାକୁ ସମ୍ମତ ହୁଅନ୍ତି। ଆପଣ କୌଣସି ଉପଯୋଗକର୍ତ୍ତାଙ୍କୁ ହଇରାଣ, ଧମକ, ଛଦ୍ମରୂପ ଧାରଣ ବା ଦୁର୍ବ୍ୟବହାର ନକରିବାକୁ ସମ୍ମତ ହୁଅନ୍ତି।\n\n5. ରିପୋର୍ଟ ଓ ପରିଚାଳନା\nଆପଣ ଆପରୁ ଆପତ୍ତିଜନକ ବିଷୟବସ୍ତୁ ରିପୋର୍ଟ କରିପାରିବେ ଏବଂ ଦୁର୍ବ୍ୟବହାରକାରୀଙ୍କୁ ବ୍ଲକ୍ କରିପାରିବେ। ଆମେ ରିପୋର୍ଟଗୁଡ଼ିକ ସମୀକ୍ଷା କରୁ ଏବଂ ଏହି ଚୁକ୍ତି ଉଲ୍ଲଂଘନ କରୁଥିବା ଉପଯୋଗକର୍ତ୍ତାଙ୍କ ବିଷୟବସ୍ତୁ ହଟାଇପାରୁ ଓ ପୂର୍ବ ସୂଚନା ବିନା ସେମାନଙ୍କ ଖାତା ସୀମିତ, ନିଲମ୍ବିତ ବା ସମାପ୍ତ କରିପାରୁ।\n\n6. କାର୍ଯ୍ୟକାରିତା\nଏହି ଚୁକ୍ତି ବା ପ୍ରଯୁଜ୍ୟ ଆଇନ ଉଲ୍ଲଂଘନ କରୁଥିବା ଯେକୌଣସି ବିଷୟବସ୍ତୁ ହଟାଇବା ଏବଂ ଖାତାକୁ ନିଲମ୍ବିତ ବା ସ୍ଥାୟୀ ଭାବେ ସମାପ୍ତ କରିବାର ଅଧିକାର ଆମେ ସଂରକ୍ଷିତ ରଖୁ। ଦୁର୍ବ୍ୟବହାର ପାଇଁ ହଟାଯାଇଥିବା ଉପଯୋଗକର୍ତ୍ତାଙ୍କୁ ପ୍ଲାଟଫର୍ମରୁ ବହିଷ୍କାର ଓ ବାରଣ କରାଯାଇପାରେ।\n\n7. ଗୋପନୀୟତା\nଆପଣଙ୍କ Resonate ବ୍ୟବହାର ଆମ ଗୋପନୀୟତା ପ୍ରଣାଳୀରେ ବର୍ଣ୍ଣିତ ତଥ୍ୟ ପରିଚାଳନା ଦ୍ୱାରା ମଧ୍ୟ ନିୟନ୍ତ୍ରିତ। ସେବା ଚଳାଇବା ପାଇଁ ଆବଶ୍ୟକ ସୂଚନା ସଂଗ୍ରହ ଓ ବ୍ୟବହାରରେ ଆପଣ ସମ୍ମତି ଦିଅନ୍ତି।\n\n8. ଅସ୍ୱୀକରଣ ଓ ଦାୟିତ୍ୱର ସୀମା\nResonate କୌଣସି ପ୍ରକାରର ୱାରେଣ୍ଟି ବିନା \"ଯେପରି ଅଛି\" ସେହିପରି ପ୍ରଦାନ କରାଯାଏ। ଆଇନ ଅନୁମତି ଦେଉଥିବା ସର୍ବାଧିକ ସୀମା ପର୍ଯ୍ୟନ୍ତ, ଉପଯୋଗକର୍ତ୍ତାଙ୍କ ସେୟାର୍ କରାଯାଇଥିବା ବିଷୟବସ୍ତୁ କିମ୍ବା ଆପ୍ ବ୍ୟବହାରରୁ ହେଉଥିବା କ୍ଷତି ପାଇଁ ଆମେ ଦାୟୀ ନୁହଁ।\n\n9. ଏହି ଚୁକ୍ତିରେ ପରିବର୍ତ୍ତନ\nଆମେ ସମୟ ସମୟରେ ଏହି ଚୁକ୍ତି ଅଦ୍ୟତନ କରିପାରୁ। ଅଦ୍ୟତନ ପରେ Resonate ବ୍ୟବହାର ଜାରି ରଖିବାର ଅର୍ଥ ଆପଣ ସଂଶୋଧିତ ସର୍ତ୍ତ ସ୍ୱୀକାର କରନ୍ତି।\n\n10. ସମାପ୍ତି\nଆପଣ ଯେକୌଣସି ସମୟରେ Resonate ବ୍ୟବହାର ବନ୍ଦ କରିପାରିବେ। ଯଦି ଆପଣ ଏହି ଚୁକ୍ତି ଉଲ୍ଲଂଘନ କରନ୍ତି, ଆମେ ଆପଣଙ୍କ ପ୍ରବେଶ ସମାପ୍ତ ବା ନିଲମ୍ବିତ କରିପାରୁ।\n\n\"ସମ୍ମତ\" ଉପରେ ଟ୍ୟାପ୍ କରି ଆପଣ ନିଶ୍ଚିତ କରନ୍ତି ଯେ ଆପଣ ଏହି ଅନ୍ତିମ ଉପଯୋଗକର୍ତ୍ତା ଲାଇସେନ୍ସ ଚୁକ୍ତି ପଢ଼ିଛନ୍ତି, ବୁଝିଛନ୍ତି ଓ ସ୍ୱୀକାର କରିଛନ୍ତି।';

  @override
  String get eulaAgree => 'ସମ୍ମତ';

  @override
  String get eulaDecline => 'ଅସ୍ୱୀକାର';
}
