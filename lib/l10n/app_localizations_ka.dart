// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get appTitle => 'არაფერი Dialer';

  @override
  String get settings => 'პარამეტრები';

  @override
  String get settingsSearchHint => 'ძებნის პარამეტრები';

  @override
  String get settingsSearchNoResults => 'პარამეტრები ვერ მოიძებნა';

  @override
  String get general => 'გენერალი';

  @override
  String get appearanceSection => 'გარეგნობა';

  @override
  String get inCallScreenSection => 'ზარის ეკრანი';

  @override
  String get simAndCallsSection => 'SIM და ზარები';

  @override
  String get callListsSection => 'ზარების სიები';

  @override
  String get contactsAndRecentsSection => 'კონტაქტები და უახლესი ამბები';

  @override
  String get glyphCallingSection => 'გლიფი - მოწოდება';

  @override
  String get glyphOngoingSection => 'გლიფი - ზარის დროს';

  @override
  String get torchIncomingGroup => 'შემომავალი';

  @override
  String get torchOutgoingGroup => 'გამავალი';

  @override
  String get torchDuringCallGroup => 'ზარის დროს';

  @override
  String get theme => 'თემა';

  @override
  String get themeSystemDefault => 'სისტემის ნაგულისხმევი';

  @override
  String get themeLight => 'სინათლე';

  @override
  String get themeDark => 'ბნელი';

  @override
  String get themeFollowSystem => 'მიჰყევით სისტემის პარამეტრებს';

  @override
  String get themeAlwaysLight => 'ყოველთვის გამოიყენეთ მსუბუქი თემა';

  @override
  String get themeAlwaysDark => 'ყოველთვის გამოიყენეთ მუქი თემა';

  @override
  String get language => 'ენა';

  @override
  String get languageDeviceDefault => 'მოწყობილობის ნაგულისხმევი';

  @override
  String get languagePickerTitle => 'ენა';

  @override
  String get languageSearchHint => 'ენების ძიება';

  @override
  String get font => 'შრიფტი';

  @override
  String get fontSystem => 'სისტემის ნაგულისხმევი';

  @override
  String get fontNdot => 'არაფერი (არა)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'ზოგი შრიფტი არ მოიცავს ყველა დამწერლობას. ჩამოტვირთეთ ეს პაკეტი, რათა ყველა ენა სწორად გამოჩნდეს.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'ეს შრიფტები უკვე ჩამოტვირთულია ამ მოწყობილობაზე.';

  @override
  String get fontNotoDownload => 'მრავალენოვანი შრიფტები';

  @override
  String get fontNotoDownloading => 'იტვირთება…';

  @override
  String get fontNotoReady => 'ჩამოტვირთულია';

  @override
  String get fontNotoDownloadFailed =>
      'შრიფტის ჩამოტვირთვა ვერ მოხერხდა. შეამოწმეთ თქვენი კავშირი და სცადეთ ხელახლა.';

  @override
  String get fontNotoUseAfterDownload =>
      'ჩამოტვირთეთ მრავალენოვანი შრიფტები ენების სრული მხარდაჭერისთვის';

  @override
  String get fontPickerTitle => 'შრიფტი';

  @override
  String get fontPreviewSample => 'არაფერი Dialer';

  @override
  String get fontAppWide => 'აპლიკაციის შრიფტი';

  @override
  String get fontApplyTo => 'მიმართეთ';

  @override
  String get fontApplyEntireApp => 'მთელი აპლიკაცია';

  @override
  String get fontApplyEntireAppSubtitle =>
      'ყველგან ერთი და იგივე შრიფტი, ზარის ჩათვლით';

  @override
  String get fontApplyTitlesOnly => 'სათაურები და სათაურები';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'მხოლოდ დიდი სათაურები და სექციის სათაურები';

  @override
  String get fontApplyCustomize => 'მორგება';

  @override
  String get fontApplyCustomizeSubtitle =>
      'აირჩიეთ შრიფტი ეკრანზე და ტექსტის ტიპზე';

  @override
  String get fontCustomizeSection => 'მორგება ეკრანის მიხედვით';

  @override
  String get fontCustomizeScreenHint =>
      'აირჩიეთ შრიფტი თითოეული ტექსტის სტილისთვის. უცვლელი სტილი იყენებს ზემოთ მოცემულ აპის შრიფტს.';

  @override
  String get fontResetScreen => 'გადატვირთვა';

  @override
  String get fontUsesAppDefault => 'იგივეა, რაც აპლიკაციის შრიფტი';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count მორგებული სტილები';
  }

  @override
  String get fontCustomizeGroupCalls => 'ზარები და ხალხი';

  @override
  String get fontCustomizeGroupDialer => 'Dialer';

  @override
  String get fontCustomizeGroupApp => 'აპლიკაცია და სისტემა';

  @override
  String get fontCustomizeEditScreens => 'თითო ეკრანის შრიფტების რედაქტირება';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'შეეხეთ ეკრანს, შემდეგ შეცვალეთ ტექსტის სტილი';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count ეკრანები მორგებულია';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'შრიფტი $role-ისთვის';
  }

  @override
  String get fontChipSystem => 'სისტემა';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'სერიფ';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'გვერდის სათაური';

  @override
  String get fontRoleSectionHeader => 'განყოფილების სათაური';

  @override
  String get fontRolePrimary => 'პირველადი ტექსტი';

  @override
  String get fontRoleSecondary => 'მეორადი ტექსტი';

  @override
  String get fontRoleButton => 'ღილაკები';

  @override
  String get fontRoleDialKey => 'ციფერბლატის ღილაკები';

  @override
  String get fontSurfaceRecents => 'ბოლო დროს';

  @override
  String get fontSurfaceContacts => 'კონტაქტები';

  @override
  String get fontSurfaceSettings => 'პარამეტრები';

  @override
  String get fontSurfaceDialpad => 'ციფერბლატი';

  @override
  String get fontSurfaceShell => 'ნავიგაცია';

  @override
  String get fontSurfaceDefaultDialer => 'ნაგულისხმევი აკრიფეს მოთხოვნა';

  @override
  String get fontSurfaceFavourites => 'რჩეულები';

  @override
  String get fontSurfaceBlocked => 'დაბლოკილი ნომრები';

  @override
  String get fontSurfaceContactDetail => 'საკონტაქტო დეტალი';

  @override
  String get fontSurfaceCallHistory => 'ზარის ისტორია';

  @override
  String get fontSurfaceSheets => 'ფურცლები და ამომრჩევები';

  @override
  String get fontSurfaceInCall => 'ზარის ეკრანი';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - მთელი აპლიკაცია';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - მხოლოდ სათაურები';
  }

  @override
  String get fontSubtitleCustomize => 'მორგებულია თითო ეკრანზე';

  @override
  String get fontTextSizeSection => 'ტექსტის ზომა';

  @override
  String get fontTextSizeTitle => 'ტიტულები';

  @override
  String get fontTextSizeSubtitle => 'სუბტიტრები';

  @override
  String get fontTextSizeContent => 'სხეულის ტექსტი';

  @override
  String get fontTextSizeHint =>
      'ამჟამინდელი ზომა შუაშია. საჭიროებისამებრ შეახვიეთ პატარა ან უფრო დიდი.';

  @override
  String get fontTextSizeDefault => 'ნაგულისხმევი';

  @override
  String get fontTextSizeCustom => 'მორგებული ზომები';

  @override
  String get fontTextSizeReset => 'ნაგულისხმევად გადატვირთვა';

  @override
  String get fontTextSizePreviewLabel => 'გადახედვა';

  @override
  String get background => 'ფონი';

  @override
  String get accent => 'აქცენტი';

  @override
  String get lightBackground => 'მსუბუქი ფონი';

  @override
  String get lightAccent => 'მსუბუქი აქცენტი';

  @override
  String get darkBackground => 'მუქი ფონი';

  @override
  String get darkAccent => 'მუქი აქცენტი';

  @override
  String get callBackground => 'ზარის ფონი';

  @override
  String get contactPhotos => 'საკონტაქტო ფოტოები';

  @override
  String get contactPhotoDisplayMode => 'ჩვენების რეჟიმი';

  @override
  String get contactPhotoModeOff => 'გამორთულია';

  @override
  String get contactPhotoModeOffSubtitle =>
      'მხოლოდ ინიციალების ჩვენება, კონტაქტის ფოტოების გარეშე';

  @override
  String get contactPhotoModeAvatar => 'ავატარი';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'აჩვენეთ ფორმაში ამოჭრილი ფოტოები სიებში და ზარებში';

  @override
  String get contactPhotoModeFullscreen => 'სრული ეკრანი';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'გამოიყენეთ საკონტაქტო ფოტო, როგორც ფონი დეტალების და ზარის ეკრანებზე';

  @override
  String get contactPhotoFullscreenPlacementSection => 'ფონის პოზიცია';

  @override
  String get contactPhotoFullscreenPlacementFull => 'სრული ეკრანი';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'ფოტო ავსებს მთელ ეკრანს შიგთავსის უკან';

  @override
  String get contactPhotoFullscreenPlacementTop => 'ზედა არე';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'ფოტო ზედა ნახევარში, ნაკლები მასშტაბირება, სახე უკეთ ჩანს';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'ცენტრი';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'ფოტო ვერტიკალურად ცენტრირებულია ეკრანზე';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'ქვედა არე';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'ფოტო ეკრანის ქვედა ნახევარში';

  @override
  String get contactAvatarShape => 'ავატარის ფორმა';

  @override
  String get contactAvatarShapeSubtitle =>
      'ფორმა, რომელიც გამოიყენება ავატარებისთვის კონტაქტებში, ფავორიტებში და ზარის ეკრანზე';

  @override
  String get contactAvatarShapeCircle => 'წრე';

  @override
  String get contactAvatarShapeRoundedSquare => 'მომრგვალებული მოედანი';

  @override
  String get contactAvatarShapeSquircle => 'ციყვი';

  @override
  String get contactAvatarShapeDiamond => 'ბრილიანტი';

  @override
  String get contactAvatarShapeHexagon => 'ექვსკუთხედი';

  @override
  String get contactAvatarShapeOctagon => 'რვაკუთხედი';

  @override
  String get contactAvatarShapeStar => 'ვარსკვლავი';

  @override
  String get contactAvatarShapeShield => 'ფარი';

  @override
  String get contactAvatarShapePentagon => 'პენტაგონი';

  @override
  String get recentsContactPhotosSection => 'ბოლო დროს';

  @override
  String get recentsShowContactPhotos => 'ფოტოების ჩვენება ბოლო პერიოდში';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'კონტაქტის ფოტოების ჩვენება ბოლო ეკრანზე. ნაგულისხმევად გამორთულია.';

  @override
  String get recentsAvatarShape => 'ბოლო ავატარის ფორმა';

  @override
  String get recentsAvatarShapeSubtitle =>
      'ფორმა გამოიყენება ავატარებისთვის მხოლოდ ბოლო ეკრანზე';

  @override
  String get contactAvatarSize => 'კონტაქტის ავატარის ზომა';

  @override
  String get contactAvatarSizeSubtitle =>
      'ავატარების ზომა კონტაქტებში, რჩეულებში და კონტაქტის დეტალებში';

  @override
  String get recentsAvatarSize => 'ბოლო გამოყენებულთა ავატარის ზომა';

  @override
  String get recentsAvatarSizeSubtitle => 'ავატარების ზომა „ბოლო“ სიაში';

  @override
  String get openDialpadOnLaunch => 'გაშვებისას ნომრის აკრეფის პანელის გახსნა';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'აპის გახსნისას ნომრის აკრეფის პანელის ჩვენება';

  @override
  String get dialpadDeleteButton => 'წაშლის ღილაკი';

  @override
  String get dialpadDeleteColorDefault => 'თემის ფერი';

  @override
  String get dialpadDeleteSize => 'ზომა';

  @override
  String get customDialpadDeletePicker => 'წაშლის ღილაკის ფერი';

  @override
  String get contactPhotoPreviewContacts => 'კონტაქტები';

  @override
  String get contactPhotoPreviewRecents => 'ბოლო დროს';

  @override
  String get contactPhotoPreviewBothOn =>
      'ფოტოები ნაჩვენებია კონტაქტებში და ბოლო დროს';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'ფოტოები მხოლოდ კონტაქტებში - Recents აჩვენებს ინიციალებს';

  @override
  String get contactPhotoPickFromGallery => 'აირჩიეთ გალერეიდან';

  @override
  String get contactPhotoRemove => 'ფოტოს წაშლა';

  @override
  String get contactPhotoUpdated => 'საკონტაქტო ფოტო განახლებულია';

  @override
  String get contactPhotoRemoved => 'საკონტაქტო ფოტო წაშლილია';

  @override
  String get contactPhotoPickError => 'კონტაქტის ფოტო ვერ განახლდა';

  @override
  String get contactPhotoCropTitle => 'ფოტოს ამოჭრა';

  @override
  String get contactPhotoCropDone => 'შესრულებულია';

  @override
  String get contactPhotoCropCancel => 'გაუქმება';

  @override
  String get appIcon => 'აპლიკაციის ხატულა';

  @override
  String get answerMethod => 'პასუხის მეთოდი';

  @override
  String get answerSlide => 'გადაიტანეთ პასუხის გასაცემად';

  @override
  String get answerSlideSubtitle =>
      'გადაფურცლეთ მარცხნივ/მარჯვნივ ზოლზე, როგორიცაა Google Phone';

  @override
  String get answerButton => 'ღილაკზე დაჭერა';

  @override
  String get answerButtonSubtitle => 'შეეხეთ პასუხის ან უარყოფის ღილაკებს';

  @override
  String get answerHuawei => 'Huawei სტილი';

  @override
  String get answerHuaweiSubtitle =>
      'გადაიტანეთ წრე მწვანე ტელეფონზე პასუხის გასაცემად';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - გადაათრიეთ მწვანე/წითელზე';

  @override
  String get answerWithVolumeKey => 'პასუხის ღილაკი';

  @override
  String get answerWithVolumeKeySubtitle =>
      'ხმის ღილაკები პასუხობს შემომავალ ზარს';

  @override
  String get endCallWithPowerKey => 'ზარის დასრულების ღილაკი';

  @override
  String get endCallWithPowerKeySubtitle =>
      'ჩართვის ღილაკი უარყოფს შემომავალ ზარს ან ასრულებს მიმდინარე ზარს';

  @override
  String get calling => 'რეკავს';

  @override
  String get callDisplay => 'ზარის ჩვენება';

  @override
  String get callDisplaySubtitleDefault => 'აჩვენე სახელი და ნომერი';

  @override
  String get callDisplaySubtitleNameOnlyIncoming =>
      'დასახელება მხოლოდ შემოსულზე';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing =>
      'დასახელება მხოლოდ გამავალზე';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'სახელი მხოლოდ ზარის დროს';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM დამალულია შემომავალზე';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM დამალულია გამავალზე';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM დამალულია ზარის დროს';

  @override
  String get incomingUi => 'შემომავალი ზარი';

  @override
  String get incomingUiSubtitleDefault =>
      'სრული ეკრანი დაბლოკილზე და განბლოკილზე';

  @override
  String get incomingUiSheetTitle => 'შემომავალი ზარი';

  @override
  String get incomingUiWhenLocked => 'როცა ტელეფონი დაბლოკილია';

  @override
  String get incomingUiWhenUnlocked => 'მთავარ ეკრანზე ან სხვა აპებში';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'როცა Nothing Dialer-ში ხართ, შემომავალი ზარები იყენებს აპშიდა ბარათს. მთავარ ეკრანზე ან სხვა აპებში გამოიყენება სისტემური ამომხტარი ფანჯარა.';

  @override
  String get incomingUiStyleFullscreen => 'სრული ეკრანი';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'უპასუხეთ დაბლოკვის ეკრანზე ან მიმდინარე აპზე';

  @override
  String get incomingUiStylePopup => 'ამომხტარი ფანჯარა';

  @override
  String get incomingUiStylePopupSubtitle =>
      'ზედა ბარათი პასუხისა და უარყოფის ღილაკებით';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'დაბლოკვის ეკრანი სრულ ეკრანზე';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android-მა უნდა დაუშვას სრულეკრანიანი შეტყობინებები Nothing Dialer-ისთვის, წინააღმდეგ შემთხვევაში ზარები არ დაფარავს დაბლოკვის ეკრანს.';

  @override
  String get incomingUiFullScreenPermissionAction => 'დაშვება პარამეტრებში';

  @override
  String get callDisplaySheetTitle => 'ზარის ჩვენება';

  @override
  String get callDisplayHideNumberSection => 'ნომრის დამალვა';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'მხოლოდ შენახული კონტაქტებისთვის. უცნობი ნომრები კვლავ აჩვენებს ნომერს.';

  @override
  String get callDisplayHideSimSection => 'დარეკვის SIM-ის დამალვა';

  @override
  String get callDisplayHideNumberIncoming => 'შემომავალი ზარები';

  @override
  String get callDisplayHideNumberOutgoing => 'გამავალი ზარები';

  @override
  String get callDisplayHideNumberInCall => 'ზარის დროს';

  @override
  String get callDisplayHideSimIncoming => 'შემომავალი ზარები';

  @override
  String get callDisplayHideSimOutgoing => 'გამავალი ზარები';

  @override
  String get callDisplayHideSimInCall => 'ზარის დროს';

  @override
  String get defaultSim => 'ნაგულისხმევი SIM';

  @override
  String get simIconColor => 'SIM-ის ხატულა ფერები';

  @override
  String simIconColorFor(String label) {
    return '$label ხატის ფერი';
  }

  @override
  String get simIconColorSubtitle => 'ბეჯი ზარების ისტორიაზე';

  @override
  String get simIconColorDefault => 'ნაგულისხმევი თემა';

  @override
  String get simIconStyleOutline => 'მონახაზი';

  @override
  String get simIconStyleFill => 'შეავსეთ';

  @override
  String get simIconStyleSection => 'სტილი';

  @override
  String get simIconBadgeColor => 'ფერი';

  @override
  String get customSimIconColorPicker => 'მორგებული SIM ხატის ფერი';

  @override
  String get askEveryTime => 'იკითხეთ ყოველ ჯერზე';

  @override
  String get askEveryTimeSubtitle => 'SIM ამომრჩევის ჩვენება ყოველი ზარის წინ';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'SIM ბარათები ვერ მოიძებნა';

  @override
  String couldNotLoadSims(String error) {
    return 'SIM ბარათები ვერ ჩაიტვირთა: $error';
  }

  @override
  String get allFavourites => 'ყველა ფავორიტი';

  @override
  String get allFavouritesSubtitle =>
      'ხელახლა შეუკვეთეთ, წაშალეთ და დაამატეთ კონტაქტებიდან';

  @override
  String get blockedNumbers => 'დაბლოკილი ნომრები';

  @override
  String get blockedNumbersSubtitle => 'ნომრების ნახვა და განბლოკვა';

  @override
  String get soundsAndVibration => 'ხმები და ვიბრაცია';

  @override
  String get soundsAndVibrationSubtitle =>
      'ზარის მელოდია, ვიბრაცია, აკრიფეთ ბალიშის ტონები';

  @override
  String couldNotOpenSettings(String error) {
    return 'პარამეტრების გახსნა ვერ მოხერხდა: $error';
  }

  @override
  String get frequentlyContacted => 'ხშირად დაუკავშირდა';

  @override
  String get numberOfRecords => 'ჩანაწერების რაოდენობა';

  @override
  String get timePeriod => 'დროის პერიოდი';

  @override
  String get periodLast24Hours => 'ბოლო 24 საათი';

  @override
  String get periodLast24HoursSubtitle => 'ზარები გასული დღიდან';

  @override
  String get periodLast7Days => 'ბოლო 7 დღე';

  @override
  String get periodLast7DaysSubtitle => 'ზარები გასული კვირის განმავლობაში';

  @override
  String get periodLast30Days => 'ბოლო 30 დღე';

  @override
  String get periodLast30DaysSubtitle => 'ზარები გასული თვიდან';

  @override
  String get periodLast12Months => 'ბოლო 12 თვე';

  @override
  String get periodLast12MonthsSubtitle => 'ზარები გასული წლიდან';

  @override
  String get periodAllTime => 'ყველა დროის';

  @override
  String get periodAllTimeSubtitle => 'ზარის მთელი ისტორია';

  @override
  String get frequentMaxOff => 'გამორთულია';

  @override
  String frequentMaxCount(int count) {
    return '$count კონტაქტები';
  }

  @override
  String get torchBlink => 'ჩირაღდანი მოციმციმე';

  @override
  String get torchIncomingCall => 'შემომავალი ზარის ჩირაღდანი';

  @override
  String get torchOutgoingCall => 'გამავალი ზარის ჩირაღდანი';

  @override
  String get torchOngoingCall => 'მიმდინარე ზარის ჩირაღდანი';

  @override
  String get torchIncomingInterval => 'შემომავალი მოციმციმე ინტერვალი';

  @override
  String get torchOutgoingInterval => 'გამავალი მოციმციმე ინტერვალი';

  @override
  String get torchOngoingInterval => 'მოციმციმე უწყვეტი ინტერვალი';

  @override
  String get torchOff => 'გამორთულია';

  @override
  String get torchOffIncomingSubtitle => 'არ არის ჩირაღდანი ზარის დროს';

  @override
  String get torchOffOutgoingSubtitle => 'არ არის ჩირაღდანი აკრეფისას';

  @override
  String get torchOffOngoingSubtitle => 'არ არის ჩირაღდანი აქტიური ზარის დროს';

  @override
  String get torchFixedInterval => 'ფიქსირებული ინტერვალი';

  @override
  String get torchFixedIntervalSubtitle => 'დაახამხამეთ დაყენებული სიჩქარით';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds წმ';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds მოციმციმე';
  }

  @override
  String get flashlightUnavailable => 'ფანარი მიუწვდომელია ამ მოწყობილობაზე';

  @override
  String get glyphLights => 'Glyph Lights';

  @override
  String get glyphCallingAnimation => 'გლიფის გამოძახების ანიმაცია';

  @override
  String get glyphOngoingAnimation => 'Glyph მიმდინარე ზარის ანიმაცია';

  @override
  String get glyphNone => 'არცერთი';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'გამორთეთ გლიფის განათება გამავალი ზარებისთვის';

  @override
  String get glyphNoneInCallSubtitle =>
      'გამორთეთ გლიფის განათება აქტიური ზარის დროს';

  @override
  String get glyphBreathProgress => 'სუნთქვა და პროგრესი';

  @override
  String get glyphBreathProgressSubtitle =>
      'განათება სუნთქავს, ხოლო ხაზი ივსება 65 წმ';

  @override
  String get glyphAccumulate => 'დაგროვება';

  @override
  String get glyphAccumulateSubtitle => 'ანიმაციის დაგროვება განათებაზე C1-C4';

  @override
  String get glyphSingle => 'მარტოხელა';

  @override
  String get glyphSingleSubtitle => 'ერთი შუქი მოძრაობს C1-C4-ზე';

  @override
  String get glyphBreath => 'სუნთქვა';

  @override
  String get glyphBreathSubtitle => 'აირჩიეთ განათება და სიჩქარე';

  @override
  String get glyphSteady => 'სტაბილური';

  @override
  String get glyphSteadySubtitle => 'არჩეული ნათურები ჩართულია';

  @override
  String get breathSettings => 'სუნთქვის პარამეტრები';

  @override
  String get activeLights => 'აქტიური განათება';

  @override
  String lightsCount(int count) {
    return '$count განათება';
  }

  @override
  String get speedSettings => 'სიჩქარის პარამეტრები';

  @override
  String speedSettingsDelay(int ms) {
    return '$msწთ დაგვიანებით';
  }

  @override
  String get durationAndSpeed => 'ხანგრძლივობა და სიჩქარე';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '$durationწმ ხანგრძლივობა, ${interval}ms ინტერვალი';
  }

  @override
  String get cancel => 'გაუქმება';

  @override
  String get done => 'შესრულებულია';

  @override
  String get save => 'შენახვა';

  @override
  String get block => 'დაბლოკვა';

  @override
  String get delete => 'წაშლა';

  @override
  String get recents => 'ბოლო დროს';

  @override
  String get contacts => 'კონტაქტები';

  @override
  String get hideFavouritesOnRecents => 'რჩეულების დამალვა ბოლო დროს';

  @override
  String get showFavouritesOnRecents => 'რჩეულების ჩვენება ბოლო დროს';

  @override
  String get ongoingCall => 'მიმდინარე ზარი';

  @override
  String get setAsDefaultTitle => 'დააყენეთ როგორც\nნაგულისხმევი';

  @override
  String get setAsDefaultBody =>
      'Nothing Dialer-ის გამოსაყენებლად, ის უნდა იყოს მითითებული, როგორც თქვენი ნაგულისხმევი ტელეფონის აპლიკაცია. ეს საშუალებას გაძლევთ მართოთ ზარები, ნახოთ ისტორია და გამოიყენოთ გლიფის ანიმაციები.';

  @override
  String get setAsDefaultButton => 'ნაგულისხმევად დაყენება';

  @override
  String get nothingDialerBrand => 'NOTHING Dialer 1';

  @override
  String get favourites => 'რჩეულები';

  @override
  String get addFavourite => 'დაამატეთ საყვარელი';

  @override
  String get favouritesDrawerHint =>
      'გამოიყენეთ მენიუ კონტაქტების დასამატებლად. შეეხეთ უჯრის გარეთ ან გადაფურცლეთ დახურული. მონიშნეთ კონტაქტი მათი დეტალებიდან, ან დიდხანს დააჭირეთ ზარს ბოლოში.';

  @override
  String get menu => 'მენიუ';

  @override
  String get noFavouritesYet =>
      'ჯერ არ არის რჩეული.\nგახსენით მენიუ ერთის დასამატებლად ან კონტაქტის ვარსკვლავით.';

  @override
  String get contactsPermissionNeeded => 'საჭიროა კონტაქტების ნებართვა';

  @override
  String get chooseContact => 'აირჩიეთ კონტაქტი';

  @override
  String get noPhone => 'არა ტელეფონი';

  @override
  String get pickNumber => 'აირჩიეთ ნომერი';

  @override
  String get contactHasNoPhone => 'ამ კონტაქტს არ აქვს ტელეფონის ნომერი';

  @override
  String get blockNumber => 'ბლოკის ნომერი';

  @override
  String get enterPhoneNumber => 'შეიყვანეთ ტელეფონის ნომერი';

  @override
  String unblockedDisplay(String display) {
    return 'განბლოკილია $display';
  }

  @override
  String get couldNotUnblockNumber => 'ნომრის განბლოკვა ვერ მოხერხდა';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked დაბლოკილია • $matched ემთხვევა';
  }

  @override
  String get contactsPermissionMissing =>
      'კონტაქტების ნებართვა აკლია. შეეხეთ გამოსასწორებლად.';

  @override
  String get noBlockedNumbers => 'არ არის დაბლოკილი ნომრები';

  @override
  String get unknownContact => 'უცნობი კონტაქტი';

  @override
  String get unblock => 'განბლოკვა';

  @override
  String get permissionNeeded => 'საჭიროა ნებართვა';

  @override
  String get grantPhonePermission =>
      'მიეცით ტელეფონს თქვენი ზარების ისტორიის სანახავად ნებართვა.';

  @override
  String get grantContactsPermission =>
      'მიეცით კონტაქტებს თქვენი მისამართების წიგნის ნახვის უფლება.';

  @override
  String get openSettings => 'გახსენით პარამეტრები';

  @override
  String get tryAgain => 'სცადეთ ხელახლა';

  @override
  String get couldNotLoadContacts => 'კონტაქტების ჩატვირთვა ვერ მოხერხდა';

  @override
  String get contactsLoadError =>
      'თქვენი მისამართების წიგნის წაკითხვისას მოხდა რაღაც შეცდომა.';

  @override
  String get noContactsFound => 'კონტაქტები ვერ მოიძებნა';

  @override
  String get contactsEmptySubtitle =>
      'კონტაქტები თქვენი მოწყობილობიდან აქ გამოჩნდება.';

  @override
  String get searchContacts => 'კონტაქტების ძიება…';

  @override
  String get searchRecentCalls => 'მოძებნეთ ბოლო ზარები';

  @override
  String get fromContacts => 'კონტაქტებიდან';

  @override
  String get recentsSearchSection => 'ბოლო ძიება';

  @override
  String get recentsSearchShowContacts => 'ძიებაში კონტაქტების ჩვენება';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'უახლესი ამბების ძიებისას, ასევე აჩვენეთ შესაბამისი ადამიანები თქვენი მისამართების წიგნიდან ზარების ისტორიის შედეგების ქვემოთ.';

  @override
  String get showMailSyncedContacts =>
      'ფოსტით სინქრონიზებული კონტაქტების ჩვენება';

  @override
  String get showMailSyncedContactsInfoBody =>
      'ჩართეთ ელფოსტიდან ტელეფონის ნომრის გარეშე დამატებული ადამიანები.';

  @override
  String get voiceSearch => 'ხმოვანი ძებნა';

  @override
  String get createNewContact => 'შექმენით ახალი კონტაქტი';

  @override
  String callError(String error) {
    return 'ზარის შეცდომა: $error';
  }

  @override
  String get noRecentCalls => 'ბოლო ზარები არ არის';

  @override
  String get callHistoryEmpty => 'თქვენი ზარის ისტორია აქ გამოჩნდება.';

  @override
  String get loadMore => 'მეტი ჩატვირთვა';

  @override
  String get frequentlyContactedHeader => 'ხშირად დაუკავშირდა';

  @override
  String get recentHistory => 'უახლესი ისტორია';

  @override
  String get noFavouritesRecentsHint =>
      'ჯერ არ არის რჩეული. კონტაქტის ვარსკვლავით ვარსკვლავით, ხანგრძლივად დააჭირეთ ზარს ან გამოიყენეთ ჩანართი რჩეულები.';

  @override
  String get copyNumber => 'დააკოპირეთ ნომერი';

  @override
  String get editNumberBeforeCall => 'შეცვალეთ ნომერი ზარამდე';

  @override
  String get removeFromFavourites => 'რჩეულებიდან ამოღება';

  @override
  String get addToFavourites => 'დაამატეთ რჩეულებში';

  @override
  String get blockNumberQuestion => 'დაიბლოკოს ნომერი?';

  @override
  String blockNumberConfirm(String number) {
    return 'თქვენ აღარ მიიღებთ ზარებს ან შეტყობინებებს $number-დან.';
  }

  @override
  String get blocked => 'დაბლოკილია';

  @override
  String get couldNotBlock => 'დაბლოკვა ვერ მოხერხდა';

  @override
  String get contactNotOnDevice => 'კონტაქტი არ არის შენახული ამ მოწყობილობაზე';

  @override
  String get unblocked => 'განბლოკილია';

  @override
  String get numberCopied => 'ნომერი დაკოპირებულია';

  @override
  String get showLess => 'ნაკლების ჩვენება';

  @override
  String get showAllTimes => 'ყველა დროის ჩვენება';

  @override
  String mostRecent(String time) {
    return 'უახლესი · $time';
  }

  @override
  String get videoCall => 'ვიდეო ზარი';

  @override
  String get couldNotPlaceVideoCall => 'ვიდეოზარი ვერ განხორციელდა';

  @override
  String get message => 'შეტყობინება';

  @override
  String get couldNotOpenMessaging => 'შეტყობინებების აპის გახსნა ვერ მოხერხდა';

  @override
  String get history => 'ისტორია';

  @override
  String get viewContact => 'კონტაქტის ნახვა';

  @override
  String get addToContact => 'კონტაქტში დამატება';

  @override
  String get callTypeMissed => 'გაუშვა';

  @override
  String get callTypeRejected => 'უარყოფილია';

  @override
  String get callTypeIncoming => 'შემომავალი';

  @override
  String get callTypeOutgoing => 'გამავალი';

  @override
  String get today => 'დღეს';

  @override
  String get yesterday => 'გუშინ';

  @override
  String get justNow => 'მხოლოდ ახლა';

  @override
  String minutesAgo(int count) {
    return '$count წუთის წინ';
  }

  @override
  String hoursAgo(int count) {
    return '$count საათის წინ';
  }

  @override
  String get filterAll => 'ყველა';

  @override
  String get filterMissed => 'გაუშვა';

  @override
  String get filterContacts => 'კონტაქტები';

  @override
  String get filterNonContacts => 'არაკონტაქტები';

  @override
  String get iconUpdated =>
      'ხატულა განახლებულია. თქვენს მთავარ ეკრანს შეიძლება რამდენიმე წუთი დასჭირდეს განახლებას.';

  @override
  String get iconSavedRelease =>
      'არჩევანი შენახულია. საწყისი ეკრანის ხატულა განახლდება გამოშვების ვერსიებში.';

  @override
  String couldNotChangeIcon(String error) {
    return 'ხატულა ვერ შევცვალე: $error';
  }

  @override
  String get launcherClassicBlack => 'კლასიკური (შავი)';

  @override
  String get launcherLight => 'სინათლე';

  @override
  String get launcherNothingRed => 'არაფერი წითელი';

  @override
  String get launcherNothingBlue => 'Nothing ლურჯი';

  @override
  String get launcherNothingGreen => 'Nothing მწვანე';

  @override
  String get launcherSolidGreen => 'ერთგვაროვანი მწვანე';

  @override
  String get launcherSolidBlue => 'ერთგვაროვანი ლურჯი';

  @override
  String get launcherDarkGrey => 'მუქი ნაცრისფერი';

  @override
  String get launcherCream => 'კრემი';

  @override
  String get launcherRetroPhone => 'რეტრო ტელეფონი';

  @override
  String get launcherRetroPhoneLight => 'რეტრო ტელეფონი (მსუბუქი)';

  @override
  String get voiceSearchUnavailable =>
      'ხმოვანი ძებნა ამ მოწყობილობაზე მიუწვდომელია.';

  @override
  String voiceSearchFailed(String error) {
    return 'ხმოვანი ძიება ვერ მოხერხდა: $error';
  }

  @override
  String get customColor => 'საბაჟო';

  @override
  String get selectColor => 'აირჩიეთ ფერი';

  @override
  String get reset => 'გადატვირთვა';

  @override
  String get simPickerTitle => 'აირჩიეთ SIM';

  @override
  String get simChooseForCall => 'აირჩიეთ SIM ამ ზარისთვის';

  @override
  String get defaultSimAsk => 'იკითხეთ ყოველ ჯერზე';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'საკონტაქტო დეტალები';

  @override
  String get call => 'დარეკეთ';

  @override
  String get share => 'გააზიარეთ';

  @override
  String get favourite => 'საყვარელი';

  @override
  String get unfavourite => 'არასასურველი';

  @override
  String get blockContact => 'კონტაქტის დაბლოკვა';

  @override
  String get unblockContact => 'კონტაქტის განბლოკვა';

  @override
  String get deleteContact => 'კონტაქტის წაშლა';

  @override
  String get phone => 'ტელეფონი';

  @override
  String get email => 'ელფოსტა';

  @override
  String get ringtone => 'ზარის მელოდია';

  @override
  String get defaultRingtone => 'ნაგულისხმევი';

  @override
  String get simForContact => 'SIM ამ კონტაქტისთვის';

  @override
  String get callHistoryTitle => 'ზარის ისტორია';

  @override
  String get noCallsWithNumber => 'ამ ნომრით ზარი არ არის';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutesმ $secondsწმ';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds წმ';
  }

  @override
  String get glyphAnimationStyle => 'გლიფის ანიმაცია';

  @override
  String get inCallGlyphAnimationStyle => 'In-call Glyph ანიმაცია';

  @override
  String get recordsOff => 'გამორთულია';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'ნაგულისხმევი SIM';

  @override
  String get nothingPhoneOnly => 'არაფერი მხოლოდ ტელეფონი';

  @override
  String get nothingPhoneOnlySubtitle =>
      'გლიფის ფუნქციები საჭიროებს Nothing Phone-ს';

  @override
  String get custom => 'საბაჟო';

  @override
  String presetColorHex(String hex) {
    return 'წინასწარ დაყენებული · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'მორგებული · $hex';
  }

  @override
  String get oneContact => '1 კონტაქტი';

  @override
  String upToContacts(int count) {
    return '$count კონტაქტამდე';
  }

  @override
  String get answerButtonTapSubtitle => 'დააჭირეთ ღილაკს პასუხისთვის';

  @override
  String get filterCalls => 'ზარების გაფილტვრა';

  @override
  String get filterTooltip => 'ფილტრი';

  @override
  String get settingsTooltip => 'პარამეტრები';

  @override
  String get filterAllSubtitle => 'ზარების მთელი ჟურნალი';

  @override
  String get filterMissedSubtitle => 'გამოტოვებული და უარყოფილი';

  @override
  String get filterContactsSubtitle => 'ზარები ემთხვევა შენახულ კონტაქტს';

  @override
  String get filterNonContactsSubtitle =>
      'ნომრები არ არის თქვენს მისამართთა წიგნში';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'მიმდინარე ზარი: $detail';
  }

  @override
  String get defaultSimForCalls => 'ნაგულისხმევი SIM ზარებისთვის';

  @override
  String get blinkInterval => 'მოციმციმე ინტერვალი';

  @override
  String get close => 'დახურვა';

  @override
  String get frequentlyContactedInfoBody =>
      'აჩვენებს თქვენს ყველაზე ხშირად გამოძახებულ ტელეფონის ნომრებს ბოლო ჩანართის ზედა ნაწილში, იმის მიხედვით, თუ რამდენი შემომავალი, გამავალი, გამოტოვებული ან უარყოფილი ზარი გქონდათ თითოეულ ნომერზე თქვენს მიერ არჩეულ პერიოდში.\n\nჩანაწერების რაოდენობა: დააყენეთ 0-ზე ამის გამორთვისთვის. გამოიყენეთ 1–20 იმისთვის, რომ აჩვენოთ ბევრი მთავარი კონტაქტი.\n\nდროის პერიოდი მოქმედებს მხოლოდ მაშინ, როდესაც ნაჩვენებია მინიმუმ ერთი კონტაქტი.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count განათება, ${ms}ms სიჩქარე';
  }

  @override
  String get deleteContactQuestion => 'გსურთ კონტაქტის წაშლა?';

  @override
  String get deleteContactBody =>
      'ეს კონტაქტი სამუდამოდ წაიშლება თქვენი მოწყობილობიდან.';

  @override
  String get blockContactQuestion => 'დაიბლოკოს კონტაქტი?';

  @override
  String get unblockContactQuestion => 'განიბლოკოს კონტაქტი?';

  @override
  String get blockContactBody =>
      'თქვენ აღარ მიიღებთ ზარებს ან ტექსტურ შეტყობინებებს ამ კონტაქტისგან.';

  @override
  String get unblockContactBody =>
      'თქვენ დაიწყებთ ზარების და ტექსტების მიღებას ამ კონტაქტისგან.';

  @override
  String get contactBlocked => 'კონტაქტი დაბლოკილია';

  @override
  String get contactUnblocked => 'კონტაქტი განბლოკილია';

  @override
  String get noPhoneNumbersToBlock => 'დასაბლოკი ტელეფონის ნომრები არ არის';

  @override
  String get simSameAsSystem => 'იგივეა რაც სისტემა';

  @override
  String get simSameAsSystemSubtitle =>
      'მიჰყვება ნაგულისხმევ SIM-ს პარამეტრებში';

  @override
  String get simAskEveryTimeForContact =>
      'ყოველთვის აჩვენე SIM ამომრჩევი ამ კონტაქტისთვის';

  @override
  String get ringtoneSetForContact =>
      'ზარის მელოდია დაყენებულია გლობალურად ამ კონტაქტისთვის';

  @override
  String get ringtoneClearedForContact =>
      'კონტაქტის ზარის მელოდია გადატვირთულია ნაგულისხმევად';

  @override
  String get ringtoneSilent => 'ჩუმად';

  @override
  String failedPickRingtone(String error) {
    return 'ზარის მელოდიის არჩევა ვერ მოხერხდა: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'ზარის მელოდიის დაყენება ვერ მოხერხდა: $error';
  }

  @override
  String genericError(String error) {
    return 'შეცდომა: $error';
  }

  @override
  String get noCallHistoryFound => 'ზარების ისტორია ვერ მოიძებნა';

  @override
  String get speedDialVoicemail => 'სწრაფი აკრეფა: ხმოვანი ფოსტა';

  @override
  String shareContactSubject(String name) {
    return 'კონტაქტი: $name';
  }

  @override
  String get contactInfo => 'საკონტაქტო ინფორმაცია';

  @override
  String get dontAskAgainSim => 'აღარ გკითხო';

  @override
  String get simDontAskAgainSubtitle =>
      'გამოიყენეთ ეს SIM ნაგულისხმევად (შეცვალეთ პარამეტრებში)';

  @override
  String get addContact => 'კონტაქტის დამატება';

  @override
  String get createContact => 'კონტაქტის შექმნა';

  @override
  String get paste => 'პასტა';

  @override
  String get clear => 'წმინდა';

  @override
  String get returnToCall => 'ზარზე დაბრუნება';

  @override
  String get numberOfRecordsTitle => 'ჩანაწერების რაოდენობა';

  @override
  String get recordsPickerSubtitle =>
      'რამდენი ხშირად დაკავშირებული ჩანაწერი უნდა აჩვენოს (0 = გამორთულია)';

  @override
  String get torchInfoTitle => 'ჩირაღდანი ციმციმებს';

  @override
  String get torchInfoBody =>
      'აციმციმებს კამერის ნათებას შემომავალი, გამავალი ან მიმდინარე ზარების დროს. გლიფის განათებისგან დამოუკიდებელი.';

  @override
  String get glyphMapTitle => 'გლიფის განლაგება';

  @override
  String get glyphMapBody =>
      'არაფერი ტელეფონი 1 Glyph LED ზონები. გამავალი და ზარის ანიმაციები იყენებენ ამ არხებს.';

  @override
  String get answerMethodTitle => 'პასუხის მეთოდი';

  @override
  String get glyphOutgoingCallStyleTitle => 'გამავალი ზარის სტილი';

  @override
  String get glyphInCallAnimationTitle => 'Glyph in-call ანიმაცია';

  @override
  String get themePickerTitle => 'თემა';

  @override
  String get torchIncomingTitle => 'შემომავალი ზარის ჩირაღდანი';

  @override
  String get torchOutgoingTitle => 'გამავალი ზარის ჩირაღდანი';

  @override
  String get torchOngoingTitle => 'მიმდინარე ზარის ჩირაღდანი';

  @override
  String get timePeriodTitle => 'დროის პერიოდი';

  @override
  String get ok => 'კარგი';

  @override
  String get confirmDeleteCall => 'წაშალოთ ეს ზარი ისტორიიდან?';

  @override
  String get confirmDeleteAllCalls => 'წაშალოთ ყველა ზარი ამ ნომრით?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'გაგზავნეთ შეტყობინება';

  @override
  String get addToExistingContactAction => 'კონტაქტში დამატება';

  @override
  String get mobileLabel => 'მობილური';

  @override
  String get callingSimForContactTitle => 'SIM-ის დარეკვა ამ კონტაქტისთვის';

  @override
  String get contactSettings => 'საკონტაქტო პარამეტრები';

  @override
  String get setCallingSim => 'SIM-ის დარეკვის დაყენება';

  @override
  String get contactRingtone => 'საკონტაქტო ზარის მელოდია';

  @override
  String get shareContact => 'კონტაქტის გაზიარება';

  @override
  String get blockNumbers => 'ნომრების დაბლოკვა';

  @override
  String get unblockNumbers => 'ნომრების განბლოკვა';

  @override
  String get connectedApps => 'დაკავშირებული აპები';

  @override
  String get simNotSet => 'არ არის დაყენებული';

  @override
  String get ringtoneDefault => 'ნაგულისხმევი';

  @override
  String get customRingtone => 'საბაჟო';

  @override
  String get aboutSection => 'შესახებ';

  @override
  String get aboutFeedbackSection => 'შესახებ & გამოხმაურება';

  @override
  String get aboutDescription =>
      'Nothing Dialer არის ღია წყარო. თუ დეველოპერი ხართ, შეგიძლიათ შეისწავლოთ კოდი და წვლილი შეიტანოთ.';

  @override
  String get aboutViewSource => 'ნახვა GitHub-ზე';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'ლინკის გახსნა ვერ მოხერხდა';

  @override
  String get reviewSection => 'მიმოხილვა';

  @override
  String get reviewDescription =>
      'მოგწონთ Nothing Dialer? თქვენი რეიტინგი Google Play-ზე ეხმარება სხვებს აპის პოვნაში.';

  @override
  String get reviewRateOnPlay => 'შეაფასეთ Google Play-ზე';

  @override
  String get reviewRateOnPlaySubtitle => 'ხსნის Play Store-ის ჩამონათვალს';

  @override
  String get reviewCouldNotOpen => 'Google Play ვერ გაიხსნა';

  @override
  String get breathSpeed => 'სუნთქვის სიჩქარე';

  @override
  String get breathSpeedBlinkHint =>
      'ქვედა = მოციმციმე, უფრო მაღალი = ნელი სუნთქვა';

  @override
  String get speedSliderHint => 'ქვედა = უფრო სწრაფი, უმაღლესი = ნელი';

  @override
  String get swatchDefault => 'ნაგულისხმევი';

  @override
  String get customAccentColorPicker => 'მორგებული აქცენტის ფერი';

  @override
  String get customLightBackgroundPicker => 'მორგებული მსუბუქი ფონი';

  @override
  String get customDarkBackgroundPicker => 'მორგებული მუქი ფონი';

  @override
  String get customCallBackgroundPicker => 'მორგებული ზარის ფონი';

  @override
  String get ongoingCallStyleTitle => 'მიმდინარე ზარის სტილი';

  @override
  String get glyphMapUnavailable => 'გლიფის რუკა მიუწვდომელია';

  @override
  String get animationDelayRange => 'ანიმაციის დაყოვნება (1 წმ - 10 წმ.)';

  @override
  String get animationDelayRangeSingle =>
      'ანიმაციის დაყოვნება (0,1 წმ - 10 წმ)';

  @override
  String get inCallMute => 'დადუმება';

  @override
  String get inCallKeypad => 'კლავიატურა';

  @override
  String get inCallSpeaker => 'სპიკერი';

  @override
  String get inCallMore => 'მეტი';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'ტელეფონი';

  @override
  String get inCallAddCall => 'ზარის დამატება';

  @override
  String get inCallChangeSim => 'SIM-ის შეცვლა';

  @override
  String get inCallDecline => 'უარყოფა';

  @override
  String get inCallAnswer => 'უპასუხე';

  @override
  String get inCallMessage => 'შეტყობინება';

  @override
  String get inCallCalling => 'ირეკება…';

  @override
  String get inCallIncoming => 'შემომავალი ზარი';

  @override
  String get inCallSelectSim => 'აირჩიეთ SIM…';

  @override
  String get inCallSwitchingSim => 'SIM ბარათის გადართვა…';

  @override
  String get inCallCallEnded => 'ზარი დასრულდა';

  @override
  String inCallCallingVia(String sim) {
    return 'დარეკვა $sim-ით';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'დარეკვა <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'აირჩიეთ SIM ამ ზარისთვის';

  @override
  String get inCallDragAnswerDecline =>
      'გადაათრიეთ მარჯვნივ პასუხისთვის · გადაათრიეთ მარცხნიდან უარყოფისთვის';

  @override
  String inCallMobileNumber(String number) {
    return 'მობილური $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (მიმდინარე)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'დარეკეთ <b>$sim</b>-დან';
  }

  @override
  String get inCallCallFrom => 'ზარი ეხლა';

  @override
  String get inCallUnknown => 'უცნობი';

  @override
  String get inCallRecord => 'Record call';

  @override
  String get inCallStopRecording => 'Stop recording';

  @override
  String get inCallRecordWhenAnswered => 'Record when answered';

  @override
  String get inCallCancelRecordOnAnswer => 'Cancel record on answer';

  @override
  String get inCallRecordingScheduled =>
      'Recording will start after call is picked up';

  @override
  String get inCallRecordingCancelled => 'Scheduled recording cancelled';

  @override
  String get inCallRecordingFailed => 'Unable to start call recording';

  @override
  String get inCallRecordingMicRequired =>
      'Microphone permission is required to record calls';

  @override
  String get inCallHold => 'Hold';

  @override
  String get inCallUnhold => 'Unhold';

  @override
  String get inCallOnHold => 'On hold';

  @override
  String get inCallSwap => 'Swap';

  @override
  String get inCallSwapCalls => 'Swap calls';

  @override
  String get inCallMerge => 'Merge';

  @override
  String get inCallMergeCalls => 'Merge calls';

  @override
  String get inCallConference => 'Conference call';

  @override
  String inCallConferenceParticipants(int count) {
    return '$count participants';
  }

  @override
  String get inCallManageConference => 'Manage conference';

  @override
  String get inCallSplit => 'Split';

  @override
  String get inCallEndCall => 'End';

  @override
  String get inCallEndAndAnswer => 'End & answer';

  @override
  String get inCallHoldAndAnswer => 'Hold & answer';

  @override
  String get inCallActive => 'Active';

  @override
  String get inCallCurrentCallWillHold => 'Answering puts current call on hold';

  @override
  String get selectContactRingtone => 'აირჩიეთ კონტაქტის ზარის მელოდია';

  @override
  String get speakToSearchPrompt => 'ისაუბრეთ მოსაძებნად';

  @override
  String get phonePermissionRequired => 'საჭიროა ტელეფონის ნებართვა';

  @override
  String callFailed(String error) {
    return 'ზარი ჩაიშალა: $error';
  }

  @override
  String get callPermissionDenied => 'ზარის ნებართვა უარყოფილია';

  @override
  String get alreadyDefaultDialer => 'უკვე დაყენებულია ნაგულისხმევ აკრიფეთ';

  @override
  String get resetCustomization => 'პერსონალიზაციის გადატვირთვა';

  @override
  String get resetCustomizationSubtitle =>
      'აღადგინეთ არჩეული პარამეტრები ნაგულისხმევად';

  @override
  String get resetCustomizationInfoTitle => 'რაც გადატვირთულია';

  @override
  String get resetCustomizationInfoBody =>
      'ისინი უბრუნდებიან ნაგულისხმევს:\n\n• ენა (მოწყობილობის ნაგულისხმევი)\n• თემის, ფონის, აქცენტისა და ზარის ფონის ფერები\n• შრიფტები და აპის ხატულა\n• SIM ბეჯის ფერები და სტილი\n• პასუხის მეთოდი\n• ჩირაღდანი ციმციმებს ზარების დროს\n• გლიფური ზარები და ზარის დროს • ანიმაციები (\nდა ზარის ხშირი პერიოდი\n) არ შეცვლილა: ნაგულისხმევი SIM, დაბლოკილი ნომრები, უახლესი ძიება და რჩეულები.';

  @override
  String get resetCustomizationConfirmTitle => 'გსურთ მორგების გადაყენება?';

  @override
  String get resetCustomizationConfirmBody =>
      'არჩეული პარამეტრები დაუბრუნდება ნაგულისხმევს. ნაგულისხმევი SIM, დაბლოკილი ნომრები, უახლესი ამბები და რჩეულები რჩება ისე, როგორც არის.';

  @override
  String get resetCustomizationDone =>
      'პარამეტრები გადატვირთულია ნაგულისხმევად';

  @override
  String get defaultDialerTitle => 'ნაგულისხმევად\nდაყენება';

  @override
  String get defaultDialerBody =>
      'Nothing Dialer-ის გამოსაყენებლად ის უნდა დააყენოთ თქვენს ნაგულისხმევ სატელეფონო აპად. ეს საშუალებას გაძლევთ მართოთ ზარები, ნახოთ ისტორია და გამოიყენოთ Glyph ანიმაციები.';

  @override
  String get defaultDialerButton => 'ნაგულისხმევად დაყენება';

  @override
  String get appIconPickerTitle => 'აპის ხატულა';

  @override
  String get iconUpdatedApplied =>
      'ხატულა განახლდა. მთავარ ეკრანს შეიძლება წამი დასჭირდეს განახლებისთვის.';

  @override
  String get iconUpdatedSaved =>
      'არჩევანი შენახულია. მთავარი ეკრანის ხატულა განახლდება გამოშვების ვერსიებში.';

  @override
  String get contactAvatarStyleNormal => 'ჩვეულებრივი';

  @override
  String get contactAvatarStyleNothing => 'Nothing სტილი';

  @override
  String contactsCount(int count) {
    return '$count კონტაქტი';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count ზარი არჩეულ პერიოდში';
  }

  @override
  String get notifChannelOngoingCalls => 'მიმდინარე ზარები';

  @override
  String get notifChannelIncomingCalls => 'შემომავალი ზარები';

  @override
  String get notifChannelMissedCalls => 'გამოტოვებული ზარები';

  @override
  String notifIncomingCallFrom(String number) {
    return 'შემომავალი ზარი $number-დან';
  }

  @override
  String get notifTapToReturn => 'შეეხეთ ზარზე დასაბრუნებლად';

  @override
  String get inCallUnmute => 'ხმის ჩართვა';

  @override
  String get inCallEnd => 'დასრულება';

  @override
  String get missedCallSingle => 'გამოტოვებული ზარი';

  @override
  String missedCallCount(int count) {
    return '$count გამოტოვებული ზარი';
  }

  @override
  String get missedCallBack => 'უკან დარეკვა';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'უკან დასარეკად მიეცით ტელეფონის ნებართვა';

  @override
  String get nativeCannotPlaceCall => 'ზარის განხორციელება ვერ მოხერხდა';

  @override
  String get nativeCallFailedGeneric => 'ზარი ვერ შედგა';

  @override
  String get quickReplyInClass => 'ლექციაზე ვარ';

  @override
  String get quickReplyCallBack => 'გადმოგირეკავთ.';

  @override
  String get quickReplyCallLater => 'მოგვიანებით დაგირეკავთ.';

  @override
  String get quickReplyInBus => 'ავტობუსში ვარ';

  @override
  String get quickReplyWriteOwn => 'დაწერეთ თქვენი...';

  @override
  String get nativeNoSpeechRecognizer =>
      'ამ მოწყობილობაზე მეტყველების ამომცნობი არ არის დაყენებული. დააყენეთ Google აპი ან ჩართეთ Device Speech Services.';

  @override
  String get callRecording => 'Call recording';

  @override
  String get callRecordingSubtitle => 'Auto-record rules, Shizuku audio setup';

  @override
  String get callRecordingTitle => 'Call Recording';

  @override
  String get callRecordingSaveInfo =>
      'Recordings are stored privately inside the app and can be played or shared from call history.';

  @override
  String get callRecordingPermissionHint =>
      'Enable Shizuku or Microphone permission for call recording.';

  @override
  String get callRecordingRefreshTooltip => 'Refresh';

  @override
  String get shizukuStatusActive => 'Shizuku active (two-way audio ready)';

  @override
  String get shizukuStatusPermissionNeeded => 'Shizuku permission needed';

  @override
  String get shizukuActionAllow => 'Allow';

  @override
  String get shizukuStatusStopped => 'Shizuku stopped — tap Start in Shizuku';

  @override
  String get shizukuActionOpen => 'Open';

  @override
  String get shizukuStatusRequired => 'Shizuku required for call audio';

  @override
  String get shizukuActionGet => 'Get';

  @override
  String get callRecordingModeOff => 'Off';

  @override
  String get callRecordingModeOffSubtitle =>
      'Manual recording only via the More menu during calls';

  @override
  String get callRecordingModeAll => 'Record All Calls';

  @override
  String get callRecordingModeAllSubtitle =>
      'Automatically records every connected call silently';

  @override
  String get callRecordingModeUnsaved => 'Record Unsaved Numbers';

  @override
  String get callRecordingModeUnsavedSubtitle =>
      'Automatically records calls from numbers not in your contacts';

  @override
  String get callRecordingModeSelected => 'Record Selected Numbers';

  @override
  String get callRecordingModeSelectedSubtitle =>
      'Automatically records calls from saved contacts or numbers you select';

  @override
  String callRecordingSelectedNumbersCount(int count) {
    return 'Selected Numbers ($count)';
  }

  @override
  String get callRecordingSelectContacts => 'Select contacts';

  @override
  String get callRecordingNoNumbersSelected =>
      'No numbers selected yet. Tap \"Select contacts\" above.';

  @override
  String get callRecordingSelectContactsTitle => 'Select Contacts';

  @override
  String callRecordingSaveCount(int count) {
    return 'Save ($count)';
  }

  @override
  String get callRecordingSearchHint => 'Search saved contacts or enter number';

  @override
  String callRecordingAddNumber(String number) {
    return 'Add \"$number\"';
  }

  @override
  String get callRecordingAddCustomSubtitle => 'Add custom phone number';

  @override
  String get callRecordingNoMatchingContacts => 'No matching contacts found';

  @override
  String get unableToPlayRecording => 'Unable to play recording';

  @override
  String get earpiece => 'Earpiece';

  @override
  String get callRecordingContactsPermissionRequired =>
      'Contacts permission is required to pick saved contacts.';

  @override
  String get routeToVoicemail => 'Route to voicemail';

  @override
  String get routeToVoicemailOn =>
      'On — calls from this contact go straight to voicemail/busy';

  @override
  String get voicemailStatusOff => 'Off';
}
