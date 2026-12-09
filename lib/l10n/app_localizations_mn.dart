// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Mongolian (`mn`).
class AppLocalizationsMn extends AppLocalizations {
  AppLocalizationsMn([String locale = 'mn']) : super(locale);

  @override
  String get appTitle => 'Юу ч байхгүй';

  @override
  String get settings => 'Тохиргоо';

  @override
  String get settingsSearchHint => 'Хайлтын тохиргоо';

  @override
  String get settingsSearchNoResults => 'Тохиргоо олдсонгүй';

  @override
  String get general => 'Генерал';

  @override
  String get appearanceSection => 'Гадаад төрх';

  @override
  String get inCallScreenSection => 'Дуудлагын дэлгэц';

  @override
  String get simAndCallsSection => 'SIM болон дуудлага';

  @override
  String get callListsSection => 'Дуудлагын жагсаалт';

  @override
  String get contactsAndRecentsSection =>
      'Харилцагчид болон сүүлийн үеийн хүмүүс';

  @override
  String get glyphCallingSection => 'Глиф - дуудаж байна';

  @override
  String get glyphOngoingSection => 'Глиф - дуудлагын үеэр';

  @override
  String get torchIncomingGroup => 'Ирж байна';

  @override
  String get torchOutgoingGroup => 'Гарч байна';

  @override
  String get torchDuringCallGroup => 'Дуудлагын үеэр';

  @override
  String get theme => 'Сэдэв';

  @override
  String get themeSystemDefault => 'Системийн өгөгдмөл';

  @override
  String get themeLight => 'Гэрэл';

  @override
  String get themeDark => 'Харанхуй';

  @override
  String get themeFollowSystem => 'Системийн тохиргоог дагана уу';

  @override
  String get themeAlwaysLight => 'Үргэлж хөнгөн загварыг ашигла';

  @override
  String get themeAlwaysDark => 'Үргэлж харанхуй загварыг ашигла';

  @override
  String get language => 'Хэл';

  @override
  String get languageDeviceDefault => 'Төхөөрөмжийн өгөгдмөл';

  @override
  String get languagePickerTitle => 'Хэл';

  @override
  String get languageSearchHint => 'Хэл хайх';

  @override
  String get font => 'Фонт';

  @override
  String get fontSystem => 'Системийн өгөгдмөл';

  @override
  String get fontNdot => 'Юу ч биш (NDot)';

  @override
  String get fontSerif => 'Робото Сериф';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Зарим фонт бүх бичгийн системийг дэмждэггүй. Бүх хэлийг зөв харуулахын тулд энэ багцыг татаж авна уу.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Эдгээр фонтыг энэ төхөөрөмжид аль хэдийн татсан байна.';

  @override
  String get fontNotoDownload => 'Олон хэлний фонт';

  @override
  String get fontNotoDownloading => 'Татаж байна…';

  @override
  String get fontNotoReady => 'Татсан';

  @override
  String get fontNotoDownloadFailed =>
      'Фонт татаж чадсангүй. Холболтоо шалгаад дахин оролдоно уу.';

  @override
  String get fontNotoUseAfterDownload =>
      'Бүрэн хэлний дэмжлэгт олон хэлний фонт татна уу';

  @override
  String get fontPickerTitle => 'Фонт';

  @override
  String get fontPreviewSample => 'Юу ч байхгүй';

  @override
  String get fontAppWide => 'Апп фонт';

  @override
  String get fontApplyTo => '-д өргөдөл гаргах';

  @override
  String get fontApplyEntireApp => 'Бүхэл бүтэн програм';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Дуудлага хийх гэх мэт хаа сайгүй ижил фонт';

  @override
  String get fontApplyTitlesOnly => 'Гарчиг ба гарчиг';

  @override
  String get fontApplyTitlesOnlySubtitle => 'Зөвхөн том гарчиг, хэсгийн гарчиг';

  @override
  String get fontApplyCustomize => 'Тохируулах';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Дэлгэц болон текстийн төрлөөр фонт сонгоно уу';

  @override
  String get fontCustomizeSection => 'Дэлгэцээр тохируулах';

  @override
  String get fontCustomizeScreenHint =>
      'Текст бүрийн загварт фонт сонгоно уу. Өөрчлөгдөөгүй хэв маяг нь дээрх програмын фонтыг ашигладаг.';

  @override
  String get fontResetScreen => 'Дахин тохируулах';

  @override
  String get fontUsesAppDefault => 'Програмын фонттой адил';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count захиалгат загварууд';
  }

  @override
  String get fontCustomizeGroupCalls => 'Дуудлага ба хүмүүс';

  @override
  String get fontCustomizeGroupDialer => 'Залгагч';

  @override
  String get fontCustomizeGroupApp => 'Апп ба систем';

  @override
  String get fontCustomizeEditScreens => 'Дэлгэц бүрийн фонтыг засах';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Дэлгэц дээр товшоод текстийн хэв маягийг тохируулна уу';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count дэлгэцийг өөрчилсөн';
  }

  @override
  String fontRolePickerTitle(String role) {
    return '$role-д зориулсан фонт';
  }

  @override
  String get fontChipSystem => 'Систем';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Сериф';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Хуудасны гарчиг';

  @override
  String get fontRoleSectionHeader => 'Хэсгийн толгой хэсэг';

  @override
  String get fontRolePrimary => 'Үндсэн текст';

  @override
  String get fontRoleSecondary => 'Хоёрдогч текст';

  @override
  String get fontRoleButton => 'Товчлуур';

  @override
  String get fontRoleDialKey => 'Залгах товчлуурууд';

  @override
  String get fontSurfaceRecents => 'Саяхан';

  @override
  String get fontSurfaceContacts => 'Харилцагчид';

  @override
  String get fontSurfaceSettings => 'Тохиргоо';

  @override
  String get fontSurfaceDialpad => 'Залгах самбар';

  @override
  String get fontSurfaceShell => 'Навигац';

  @override
  String get fontSurfaceDefaultDialer => 'Өгөгдмөл залгагчийн сануулга';

  @override
  String get fontSurfaceFavourites => 'Дуртай';

  @override
  String get fontSurfaceBlocked => 'Блоклогдсон дугаарууд';

  @override
  String get fontSurfaceContactDetail => 'Холбоо барих мэдээлэл';

  @override
  String get fontSurfaceCallHistory => 'Дуудлагын түүх';

  @override
  String get fontSurfaceSheets => 'Хуудас ба сонгогчид';

  @override
  String get fontSurfaceInCall => 'Дуудлагын дэлгэц';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - бүх програм';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - зөвхөн гарчиг';
  }

  @override
  String get fontSubtitleCustomize => 'Дэлгэц бүрт захиалгат';

  @override
  String get fontTextSizeSection => 'Текстийн хэмжээ';

  @override
  String get fontTextSizeTitle => 'Гарчиг';

  @override
  String get fontTextSizeSubtitle => 'Хадмал орчуулга';

  @override
  String get fontTextSizeContent => 'Үндсэн текст';

  @override
  String get fontTextSizeHint =>
      'Одоогийн хэмжээ дунд байна. Шаардлагатай бол жижиг эсвэл томруулна.';

  @override
  String get fontTextSizeDefault => 'Өгөгдмөл';

  @override
  String get fontTextSizeCustom => 'Захиалгат хэмжээ';

  @override
  String get fontTextSizeReset => 'Өгөгдмөл рүү дахин тохируулна уу';

  @override
  String get fontTextSizePreviewLabel => 'Урьдчилан үзэх';

  @override
  String get background => 'Суурь';

  @override
  String get accent => 'Өргөлт';

  @override
  String get lightBackground => 'Цайвар дэвсгэр';

  @override
  String get lightAccent => 'Хөнгөн өргөлт';

  @override
  String get darkBackground => 'Харанхуй дэвсгэр';

  @override
  String get darkAccent => 'Харанхуй өргөлт';

  @override
  String get callBackground => 'Дуудлагын дэвсгэр';

  @override
  String get contactPhotos => 'Холбоо барих зургууд';

  @override
  String get contactPhotoDisplayMode => 'Дэлгэцийн горим';

  @override
  String get contactPhotoModeOff => 'Унтраах';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Зөвхөн эхний үсгийг харуулах, холбоо барих зураг байхгүй';

  @override
  String get contactPhotoModeAvatar => 'Аватар';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Жагсаалт болон дуудлагад дүрс болгон хайчилж авсан зургуудыг харуулах';

  @override
  String get contactPhotoModeFullscreen => 'Бүтэн дэлгэц';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Дэлгэрэнгүй мэдээлэл болон дуудлагын дэлгэц дээр харилцагчийн зургийг дэвсгэр болгон ашиглаарай';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Дэвсгэрийн байрлал';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Бүтэн дэлгэц';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Зураг агуулгын ард дэлгэцийг бүхэлд нь дүүргэнэ';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Дээд хэсэг';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Зураг дээд хагаст, бага томруулна, царай илүү харагдана';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Голд';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Зураг дэлгэцийн босоо голд байрлана';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Доод хэсэг';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Зураг дэлгэцийн доод хагаст';

  @override
  String get contactAvatarShape => 'Аватар хэлбэр';

  @override
  String get contactAvatarShapeSubtitle =>
      'Харилцагчид, дуртай болон дуудлагын дэлгэц дээрх аватаруудад ашигладаг дүрс';

  @override
  String get contactAvatarShapeCircle => 'Тойрог';

  @override
  String get contactAvatarShapeRoundedSquare => 'Бөөрөнхий дөрвөлжин';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Алмаз';

  @override
  String get contactAvatarShapeHexagon => 'Зургаан өнцөгт';

  @override
  String get contactAvatarShapeOctagon => 'Октагон';

  @override
  String get contactAvatarShapeStar => 'Од';

  @override
  String get contactAvatarShapeShield => 'Бамбай';

  @override
  String get contactAvatarShapePentagon => 'Пентагон';

  @override
  String get recentsContactPhotosSection => 'Саяхан';

  @override
  String get recentsShowContactPhotos => 'Сүүлийн үеийн зургуудыг харуулах';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Сүүлийн үеийн дэлгэц дээр харилцах зургуудыг харуулах. Өгөгдмөлөөр унтарсан.';

  @override
  String get recentsAvatarShape => 'Саяхны аватар хэлбэр';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Зөвхөн саяхны дэлгэц дээрх аватаруудад ашигласан дүрс';

  @override
  String get contactAvatarSize => 'Харилцагчийн зурагны хэмжээ';

  @override
  String get contactAvatarSizeSubtitle =>
      'Харилцагч, дуртай болон дэлгэрэнгүй дэх зурагны хэмжээ';

  @override
  String get recentsAvatarSize => 'Сүүлийн зурагны хэмжээ';

  @override
  String get recentsAvatarSizeSubtitle => 'Сүүлийн жагсаалтын зурагны хэмжээ';

  @override
  String get openDialpadOnLaunch => 'Эхлэхэд залгах товчлуур нээх';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Аппыг нээхэд залгах товчлуурыг харуулах';

  @override
  String get dialpadDeleteButton => 'Устгах товч';

  @override
  String get dialpadDeleteColorDefault => 'Загварын өнгө';

  @override
  String get dialpadDeleteSize => 'Хэмжээ';

  @override
  String get customDialpadDeletePicker => 'Устгах товчны өнгө';

  @override
  String get contactPhotoPreviewContacts => 'Харилцагчид';

  @override
  String get contactPhotoPreviewRecents => 'Саяхан';

  @override
  String get contactPhotoPreviewBothOn =>
      'Зургууд нь харилцагчид болон сүүлийн үед харагдаж байна';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Зөвхөн харилцагчид доторх зураг - Сүүлийн үед эхний үсгийг харуулдаг';

  @override
  String get contactPhotoPickFromGallery => 'Галерейгаас сонгоно уу';

  @override
  String get contactPhotoRemove => 'Зургийг устгах';

  @override
  String get contactPhotoUpdated => 'Холбоо барих зургийг шинэчилсэн';

  @override
  String get contactPhotoRemoved => 'Холбоо барих зургийг устгасан';

  @override
  String get contactPhotoPickError => 'Харилцагчийн зургийг шинэчилж чадсангүй';

  @override
  String get contactPhotoCropTitle => 'Зургийг тайрах';

  @override
  String get contactPhotoCropDone => 'Дууслаа';

  @override
  String get contactPhotoCropCancel => 'Цуцлах';

  @override
  String get appIcon => 'Апп дүрс';

  @override
  String get answerMethod => 'Хариулах арга';

  @override
  String get answerSlide => 'Хариулахын тулд гулсуулна уу';

  @override
  String get answerSlideSubtitle =>
      'Google утас гэх мэт баар дээр зүүн/баруун тийш шударна уу';

  @override
  String get answerButton => 'Товчлуур';

  @override
  String get answerButtonSubtitle =>
      'Хариулах эсвэл татгалзах товчийг товшино уу';

  @override
  String get answerHuawei => 'Huawei хэв маяг';

  @override
  String get answerHuaweiSubtitle =>
      'Хариулахын тулд дугуйг ногоон утас руу чирнэ үү';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - ногоон / улаан руу чирнэ үү';

  @override
  String get answerWithVolumeKey => 'Хариулах товч';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Дууны товчлуураар ирж буй дуудлагад хариулна';

  @override
  String get endCallWithPowerKey => 'Дуудлага дуусгах товч';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Асаах товч ирж буй дуудлагаас татгалзах эсвэл одоогийн дуудлагыг дуусгана';

  @override
  String get calling => 'Дуудаж байна';

  @override
  String get callDisplay => 'Дуудлагын дэлгэц';

  @override
  String get callDisplaySubtitleDefault => 'Нэр, дугаарыг харуулах';

  @override
  String get callDisplaySubtitleNameOnlyIncoming =>
      'Зөвхөн ирж буй зүйл дээр нэр өгнө үү';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing =>
      'Зөвхөн гарах хэсэгт нэрлэнэ үү';

  @override
  String get callDisplaySubtitleNameOnlyInCall =>
      'Зөвхөн дуудлагын үеэр нэр өгнө үү';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'Ирж буй SIM картыг нуусан';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'Гарах үед SIM нуугдсан';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'Дуудлагын үеэр SIM нуугдсан';

  @override
  String get incomingUi => 'Ирж буй дуудлага';

  @override
  String get incomingUiSubtitleDefault =>
      'Түгжээтэй болон түгжээгүй үед бүтэн дэлгэц';

  @override
  String get incomingUiSheetTitle => 'Ирж буй дуудлага';

  @override
  String get incomingUiWhenLocked => 'Утас түгжээтэй үед';

  @override
  String get incomingUiWhenUnlocked => 'Үндсэн дэлгэц эсвэл бусад апп дээр';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Nothing Dialer дотор байх үед ирж буй дуудлага апп доторх картыг ашиглана. Үндсэн дэлгэц эсвэл бусад апп дээр системийн цонхыг ашиглана.';

  @override
  String get incomingUiStyleFullscreen => 'Бүтэн дэлгэц';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Түгжээний дэлгэц эсвэл одоогийн апп дээр хариулах';

  @override
  String get incomingUiStylePopup => 'Жижиг цонх';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Хариулах ба татгалзах товчтой дээд карт';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Түгжээний дэлгэц бүтэн дэлгэцээр';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android нь Nothing Dialer-ийн бүтэн дэлгэцийн мэдэгдлийг зөвшөөрөх ёстой, эс бөгөөс дуудлага түгжээний дэлгэцийг бүрхэхгүй.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Тохиргооноос зөвшөөрөх';

  @override
  String get callDisplaySheetTitle => 'Дуудлагын дэлгэц';

  @override
  String get callDisplayHideNumberSection => 'Дугаарыг нуух';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Зөвхөн хадгалсан харилцагчдад зориулагдсан. Үл мэдэгдэх тоонууд дугаарыг харуулсаар байна.';

  @override
  String get callDisplayHideSimSection => 'Дуудлагын SIM-г нуух';

  @override
  String get callDisplayHideNumberIncoming => 'Ирж буй дуудлага';

  @override
  String get callDisplayHideNumberOutgoing => 'Гарч буй дуудлага';

  @override
  String get callDisplayHideNumberInCall => 'Дуудлагын үеэр';

  @override
  String get callDisplayHideSimIncoming => 'Ирж буй дуудлага';

  @override
  String get callDisplayHideSimOutgoing => 'Гарч буй дуудлага';

  @override
  String get callDisplayHideSimInCall => 'Дуудлагын үеэр';

  @override
  String get defaultSim => 'Өгөгдмөл SIM';

  @override
  String get simIconColor => 'SIM дүрсний өнгө';

  @override
  String simIconColorFor(String label) {
    return '$label дүрсний өнгө';
  }

  @override
  String get simIconColorSubtitle => 'Дуудлагын түүх дээрх тэмдэг';

  @override
  String get simIconColorDefault => 'Сэдвийн өгөгдмөл';

  @override
  String get simIconStyleOutline => 'Тойм';

  @override
  String get simIconStyleFill => 'Бөглөх';

  @override
  String get simIconStyleSection => 'Загвар';

  @override
  String get simIconBadgeColor => 'Өнгө';

  @override
  String get customSimIconColorPicker => 'Тусгай SIM дүрсний өнгө';

  @override
  String get askEveryTime => 'Цаг болгон асуу';

  @override
  String get askEveryTimeSubtitle =>
      'Дуудлага бүрийн өмнө SIM сонгогчийг харуул';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'SIM карт олдсонгүй';

  @override
  String couldNotLoadSims(String error) {
    return 'SIM-г ачаалж чадсангүй: $error';
  }

  @override
  String get allFavourites => 'Бүх дуртай';

  @override
  String get allFavouritesSubtitle =>
      'Харилцагчдаас дахин эрэмбэлэх, устгах, нэмэх';

  @override
  String get blockedNumbers => 'Блоклогдсон дугаарууд';

  @override
  String get blockedNumbersSubtitle => 'Дугаар харах болон блокоос гаргах';

  @override
  String get soundsAndVibration => 'Дуу чимээ ба чичиргээ';

  @override
  String get soundsAndVibrationSubtitle => 'Хонхны ая, чичиргээ, залгах самбар';

  @override
  String couldNotOpenSettings(String error) {
    return 'Тохиргоог нээж чадсангүй: $error';
  }

  @override
  String get frequentlyContacted => 'Байнга ханддаг';

  @override
  String get numberOfRecords => 'Бичлэгийн тоо';

  @override
  String get timePeriod => 'Хугацаа';

  @override
  String get periodLast24Hours => 'Сүүлийн 24 цаг';

  @override
  String get periodLast24HoursSubtitle => 'Өнгөрсөн өдрийн дуудлага';

  @override
  String get periodLast7Days => 'Сүүлийн 7 хоног';

  @override
  String get periodLast7DaysSubtitle => 'Өнгөрсөн долоо хоногийн дуудлага';

  @override
  String get periodLast30Days => 'Сүүлийн 30 хоног';

  @override
  String get periodLast30DaysSubtitle => 'Өнгөрсөн сарын дуудлага';

  @override
  String get periodLast12Months => 'Сүүлийн 12 сар';

  @override
  String get periodLast12MonthsSubtitle => 'Өнгөрсөн жилийн дуудлага';

  @override
  String get periodAllTime => 'Бүх цаг үед';

  @override
  String get periodAllTimeSubtitle => 'Дуудлагын түүхийг бүхэлд нь';

  @override
  String get frequentMaxOff => 'Унтраах';

  @override
  String frequentMaxCount(int count) {
    return '$count харилцагчид';
  }

  @override
  String get torchBlink => 'Бамбар анивчих';

  @override
  String get torchIncomingCall => 'Ирж буй дуудлагын бамбар';

  @override
  String get torchOutgoingCall => 'Гарч буй дуудлагын бамбар';

  @override
  String get torchOngoingCall => 'Үргэлжилсэн дуудлагын бамбар';

  @override
  String get torchIncomingInterval => 'Ирж буй анивчих интервал';

  @override
  String get torchOutgoingInterval => 'Гарах анивчих интервал';

  @override
  String get torchOngoingInterval => 'Үргэлжлүүлэн анивчих интервал';

  @override
  String get torchOff => 'Унтраах';

  @override
  String get torchOffIncomingSubtitle => 'Дуугарах үед бамбар байхгүй';

  @override
  String get torchOffOutgoingSubtitle => 'Залгах үед бамбар байхгүй';

  @override
  String get torchOffOngoingSubtitle =>
      'Идэвхтэй дуудлага хийх үед бамбар байхгүй';

  @override
  String get torchFixedInterval => 'Тогтмол интервал';

  @override
  String get torchFixedIntervalSubtitle => 'Тогтсон хурдаар анивчина';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds сек';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds анивчих';
  }

  @override
  String get flashlightUnavailable => 'Энэ төхөөрөмж дээр гар чийдэн байхгүй';

  @override
  String get glyphLights => 'Глифийн гэрэл';

  @override
  String get glyphCallingAnimation => 'Глиф дуудлагын хөдөлгөөнт дүрс';

  @override
  String get glyphOngoingAnimation =>
      'Глифийн үргэлжилсэн дуудлагын хөдөлгөөнт дүрс';

  @override
  String get glyphNone => 'Байхгүй';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Гарч буй дуудлагын Glyph гэрлийг идэвхгүй болгох';

  @override
  String get glyphNoneInCallSubtitle =>
      'Идэвхтэй дуудлага хийх үед Glyph гэрлийг идэвхгүй болгох';

  @override
  String get glyphBreathProgress => 'Амьсгал ба хөгжил';

  @override
  String get glyphBreathProgressSubtitle =>
      'Шугаман 65 секундээс дээш хугацаанд дүүрч байхад гэрэл амьсгалдаг';

  @override
  String get glyphAccumulate => 'Хуримтлуулах';

  @override
  String get glyphAccumulateSubtitle =>
      'C1-C4 гэрэл дээрх хөдөлгөөнт дүрсийг хуримтлуулж байна';

  @override
  String get glyphSingle => 'Ганц бие';

  @override
  String get glyphSingleSubtitle => 'Нэг гэрэл C1-C4 даяар хөдөлдөг';

  @override
  String get glyphBreath => 'Амьсгалах';

  @override
  String get glyphBreathSubtitle => 'Гэрэл, хурдыг сонго';

  @override
  String get glyphSteady => 'Тогтвортой';

  @override
  String get glyphSteadySubtitle => 'Сонгосон гэрэл асаалттай хэвээр байна';

  @override
  String get breathSettings => 'Амьсгалын тохиргоо';

  @override
  String get activeLights => 'Идэвхтэй гэрэл';

  @override
  String lightsCount(int count) {
    return '$count гэрэл';
  }

  @override
  String get speedSettings => 'Хурдны тохиргоо';

  @override
  String speedSettingsDelay(int ms) {
    return '$msмс саатал';
  }

  @override
  String get durationAndSpeed => 'Үргэлжлэх хугацаа ба хурд';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s үргэлжлэх хугацаа, ${interval}ms интервал';
  }

  @override
  String get cancel => 'Цуцлах';

  @override
  String get done => 'Дууслаа';

  @override
  String get save => 'Хадгалах';

  @override
  String get block => 'Блоклох';

  @override
  String get delete => 'Устгах';

  @override
  String get recents => 'Саяхан';

  @override
  String get contacts => 'Харилцагчид';

  @override
  String get hideFavouritesOnRecents => 'Саяхан дээр дуртай зүйлсээ нуу';

  @override
  String get showFavouritesOnRecents => 'Саяхан дээр дуртай зүйлсийг харуулах';

  @override
  String get ongoingCall => 'Үргэлжилсэн дуудлага';

  @override
  String get setAsDefaultTitle => 'ТОХИРУУЛАХ\nӨГӨГДМӨЛ';

  @override
  String get setAsDefaultBody =>
      'Nothing Dialer-г ашиглахын тулд үүнийг утасны үндсэн програмаар тохируулсан байх ёстой. Энэ нь танд дуудлага удирдах, түүхийг үзэх, Glyph хөдөлгөөнт дүрсийг ашиглах боломжийг олгоно.';

  @override
  String get setAsDefaultButton => 'ӨГӨГДМӨЛ БОЛГООНО';

  @override
  String get nothingDialerBrand => 'ЮУ Ч ЗАЛГААГЧ 1';

  @override
  String get favourites => 'Дуртай';

  @override
  String get addFavourite => 'Дуртай нэмэх';

  @override
  String get favouritesDrawerHint =>
      'Харилцагч нэмэхийн тулд цэсийг ашиглана уу. Шүүгээний гадна талд товших юм уу хааж шударна уу. Харилцагчийг дэлгэрэнгүй мэдээллээс нь одоор тэмдэглээрэй, эсвэл \"Саяхан\" хэсэгт дуудлага дээр удаан дар.';

  @override
  String get menu => 'Цэс';

  @override
  String get noFavouritesYet =>
      'Одоогоор дуртай зүйл алга.\nНэгийг нэмэх эсвэл харилцагчийг одоор тэмдэглэхийн тулд цэсийг нээнэ үү.';

  @override
  String get contactsPermissionNeeded => 'Харилцагчийн зөвшөөрөл шаардлагатай';

  @override
  String get chooseContact => 'Харилцагчийг сонгоно уу';

  @override
  String get noPhone => 'Утасгүй';

  @override
  String get pickNumber => 'Дугаар сонгоно уу';

  @override
  String get contactHasNoPhone =>
      'Энэ харилцагчийн утасны дугаар байхгүй байна';

  @override
  String get blockNumber => 'Блок дугаар';

  @override
  String get enterPhoneNumber => 'Утасны дугаар оруулна уу';

  @override
  String unblockedDisplay(String display) {
    return '$display блокоос гарсан';
  }

  @override
  String get couldNotUnblockNumber => 'Дугаарыг блокоос гаргаж чадсангүй';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked блоклогдсон • $matched таарсан';
  }

  @override
  String get contactsPermissionMissing =>
      'Харилцагчийн зөвшөөрөл дутуу байна. Засахын тулд товшино уу.';

  @override
  String get noBlockedNumbers => 'Блоклосон дугаар байхгүй';

  @override
  String get unknownContact => 'Үл мэдэгдэх харилцагч';

  @override
  String get unblock => 'Блокыг тайлах';

  @override
  String get permissionNeeded => 'Зөвшөөрөл хэрэгтэй';

  @override
  String get grantPhonePermission =>
      'Дуудлагын түүхээ харахын тулд утасны зөвшөөрлийг олгоно уу.';

  @override
  String get grantContactsPermission =>
      'Харилцагчдад хаягийн дэвтэрээ харах зөвшөөрөл олгоно уу.';

  @override
  String get openSettings => 'Тохиргоог нээнэ үү';

  @override
  String get tryAgain => 'Дахин оролдоно уу';

  @override
  String get couldNotLoadContacts => 'Харилцагчдыг ачаалж чадсангүй';

  @override
  String get contactsLoadError => 'Таны хаягийн дэвтрийг уншихад алдаа гарлаа.';

  @override
  String get noContactsFound => 'Харилцагч олдсонгүй';

  @override
  String get contactsEmptySubtitle =>
      'Таны төхөөрөмжийн харилцагчид энд харагдах болно.';

  @override
  String get searchContacts => 'Харилцагч хайх...';

  @override
  String get searchRecentCalls => 'Сүүлийн дуудлагуудыг хайх';

  @override
  String get fromContacts => 'Харилцагчдаас';

  @override
  String get recentsSearchSection => 'Сүүлийн үеийн хайлт';

  @override
  String get recentsSearchShowContacts => 'Хайлтанд харилцагчдыг харуулах';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Саяхныг хайж байхдаа мөн дуудлагын түүхийн үр дүнгийн доор хаягийн дэвтэртээ тохирох хүмүүсийг харуул.';

  @override
  String get showMailSyncedContacts =>
      'Имэйлээр синк хийсэн харилцагчдыг харуулах';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Утасны дугааргүй имэйлээс нэмсэн хүмүүсийг оруулах.';

  @override
  String get voiceSearch => 'Дуут хайлт';

  @override
  String get createNewContact => 'Шинэ харилцагч үүсгэх';

  @override
  String callError(String error) {
    return 'Дуудлагын алдаа: $error';
  }

  @override
  String get noRecentCalls => 'Саяхны дуудлага алга';

  @override
  String get callHistoryEmpty => 'Таны дуудлагын түүх энд харагдах болно.';

  @override
  String get loadMore => 'Илүү их ачаална уу';

  @override
  String get frequentlyContactedHeader => 'Байнга холбогддог';

  @override
  String get recentHistory => 'Сүүлийн үеийн түүх';

  @override
  String get noFavouritesRecentsHint =>
      'Одоогоор дуртай зүйл алга. Харилцагчийг одоор тэмдэглэж, дуудлага дээр удаан дарж эсвэл Дуртай табыг ашиглана уу.';

  @override
  String get copyNumber => 'Дугаарыг хуулах';

  @override
  String get editNumberBeforeCall => 'Дуудлага хийхээс өмнө дугаараа засна уу';

  @override
  String get removeFromFavourites => 'Дуртай зүйлсээс хасах';

  @override
  String get addToFavourites => 'Дуртай зүйлд нэмнэ үү';

  @override
  String get blockNumberQuestion => 'Блоклох дугаар уу?';

  @override
  String blockNumberConfirm(String number) {
    return 'Та цаашид $number-с дуудлага эсвэл мессеж хүлээн авахгүй.';
  }

  @override
  String get blocked => 'Блоклосон';

  @override
  String get couldNotBlock => 'Блоклож чадсангүй';

  @override
  String get contactNotOnDevice => 'Харилцагчийг энэ төхөөрөмжид хадгалаагүй';

  @override
  String get unblocked => 'Блокоос гарсан';

  @override
  String get numberCopied => 'Дугаарыг хуулсан';

  @override
  String get showLess => 'Бага харуулах';

  @override
  String get showAllTimes => 'Бүх цагийг харуулах';

  @override
  String mostRecent(String time) {
    return 'Хамгийн сүүлд · $time';
  }

  @override
  String get videoCall => 'Видео дуудлага';

  @override
  String get couldNotPlaceVideoCall => 'Видео дуудлага хийж чадсангүй';

  @override
  String get message => 'Мессеж';

  @override
  String get couldNotOpenMessaging => 'Мессежийн програмыг нээж чадсангүй';

  @override
  String get history => 'Түүх';

  @override
  String get viewContact => 'Харилцагчийг харах';

  @override
  String get addToContact => 'Харилцагчид нэмэх';

  @override
  String get callTypeMissed => 'Алдагдсан';

  @override
  String get callTypeRejected => 'Татгалзсан';

  @override
  String get callTypeIncoming => 'Ирж байна';

  @override
  String get callTypeOutgoing => 'Гарч байна';

  @override
  String get today => 'Өнөөдөр';

  @override
  String get yesterday => 'Өчигдөр';

  @override
  String get justNow => 'Яг одоо';

  @override
  String minutesAgo(int count) {
    return '$count минутын өмнө';
  }

  @override
  String hoursAgo(int count) {
    return '$count цагийн өмнө';
  }

  @override
  String get filterAll => 'Бүгд';

  @override
  String get filterMissed => 'Алдагдсан';

  @override
  String get filterContacts => 'Харилцагчид';

  @override
  String get filterNonContacts => 'Харилцаа холбоогүй хүмүүс';

  @override
  String get iconUpdated =>
      'Дүрсийг шинэчилсэн. Таны нүүр дэлгэцийг сэргээхэд хэсэг хугацаа зарцуулагдаж магадгүй.';

  @override
  String get iconSavedRelease =>
      'Сонголтыг хадгалсан. Үндсэн дэлгэцийн дүрс нь хувилбарын хувилбаруудад шинэчлэгддэг.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Дүрсийг өөрчилж чадсангүй: $error';
  }

  @override
  String get launcherClassicBlack => 'Сонгодог (хар)';

  @override
  String get launcherLight => 'Гэрэл';

  @override
  String get launcherNothingRed => 'Улаан юу ч биш';

  @override
  String get launcherNothingBlue => 'Nothing цэнхэр';

  @override
  String get launcherNothingGreen => 'Nothing ногоон';

  @override
  String get launcherSolidGreen => 'Цул ногоон';

  @override
  String get launcherSolidBlue => 'Цул цэнхэр';

  @override
  String get launcherDarkGrey => 'Хар саарал';

  @override
  String get launcherCream => 'Цөцгий';

  @override
  String get launcherRetroPhone => 'Retro утас';

  @override
  String get launcherRetroPhoneLight => 'Retro утас (гэрэл)';

  @override
  String get voiceSearchUnavailable =>
      'Энэ төхөөрөмж дээр дуут хайлт боломжгүй.';

  @override
  String voiceSearchFailed(String error) {
    return 'Дуут хайлт амжилтгүй болсон: $error';
  }

  @override
  String get customColor => 'Захиалгат';

  @override
  String get selectColor => 'Өнгө сонгох';

  @override
  String get reset => 'Дахин тохируулах';

  @override
  String get simPickerTitle => 'SIM сонгоно уу';

  @override
  String get simChooseForCall => 'Энэ дуудлагад зориулж SIM сонгоно уу';

  @override
  String get defaultSimAsk => 'Цаг болгон асуу';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Холбоо барих мэдээлэл';

  @override
  String get call => 'Дуудлага хийх';

  @override
  String get share => 'Хуваалцах';

  @override
  String get favourite => 'Дуртай';

  @override
  String get unfavourite => 'Дургүй';

  @override
  String get blockContact => 'Холбоо барихыг хориглох';

  @override
  String get unblockContact => 'Харилцагчийн блокыг арилгах';

  @override
  String get deleteContact => 'Харилцагчийг устгах';

  @override
  String get phone => 'Утас';

  @override
  String get email => 'Имэйл';

  @override
  String get ringtone => 'Хонхны дуу';

  @override
  String get defaultRingtone => 'Өгөгдмөл';

  @override
  String get simForContact => 'Энэ харилцагчийн SIM';

  @override
  String get callHistoryTitle => 'Дуудлагын түүх';

  @override
  String get noCallsWithNumber => 'Энэ дугаартай дуудлага алга';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutesм $secondsсек';
  }

  @override
  String durationSeconds(int seconds) {
    return '$secondsс';
  }

  @override
  String get glyphAnimationStyle => 'Глиф хөдөлгөөнт дүрс';

  @override
  String get inCallGlyphAnimationStyle => 'Дуудлагын Glyph хөдөлгөөнт дүрс';

  @override
  String get recordsOff => 'Унтраах';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Өгөгдмөл SIM';

  @override
  String get nothingPhoneOnly => 'Юу ч биш Зөвхөн утас';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Glyph функцууд нь юу ч биш утас шаарддаг';

  @override
  String get custom => 'Захиалгат';

  @override
  String presetColorHex(String hex) {
    return 'Урьдчилан тохируулсан · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Захиалгат · $hex';
  }

  @override
  String get oneContact => '1 харилцагч';

  @override
  String upToContacts(int count) {
    return '$count хүртэлх харилцагчид';
  }

  @override
  String get answerButtonTapSubtitle => 'Хариулах товчийг товшино уу';

  @override
  String get filterCalls => 'Дуудлага шүүх';

  @override
  String get filterTooltip => 'Шүүлтүүр';

  @override
  String get settingsTooltip => 'Тохиргоо';

  @override
  String get filterAllSubtitle => 'Бүх дуудлагын бүртгэл';

  @override
  String get filterMissedSubtitle => 'Алдагдсан, татгалзсан';

  @override
  String get filterContactsSubtitle =>
      'Хадгалсан харилцагчтай таарсан дуудлага';

  @override
  String get filterNonContactsSubtitle =>
      'Таны хаягийн дэвтэрт байхгүй тоонууд';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Үргэлжилсэн дуудлага: $detail';
  }

  @override
  String get defaultSimForCalls => 'Дуудлагын үндсэн SIM';

  @override
  String get blinkInterval => 'Анивчих интервал';

  @override
  String get close => 'Хаах';

  @override
  String get frequentlyContactedInfoBody =>
      'Таны сонгосон хугацаанд хэдэн ирсэн, гарсан, аваагүй, татгалзсан дуудлагад үндэслэн таны хамгийн их дуудагдсан утасны дугааруудыг \"Сүүлийн үеийн\" табын дээд хэсэгт харуулна.\n\nБичлэгийн тоо: үүнийг унтраахын тулд 0 болгож тохируулна уу. Олон шилдэг харилцагчийг харуулахын тулд 1-20-г ашиглана уу.\n\nЗөвхөн дор хаяж нэг харилцагчийг харуулсан тохиолдолд хугацаа хамаарна.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count гэрэл, $msмс хурд';
  }

  @override
  String get deleteContactQuestion => 'Харилцагчийг устгах уу?';

  @override
  String get deleteContactBody =>
      'Энэ харилцагч таны төхөөрөмжөөс бүрмөсөн устах болно.';

  @override
  String get blockContactQuestion => 'Харилцагчийг блоклох уу?';

  @override
  String get unblockContactQuestion => 'Харилцагчийн блокыг арилгах уу?';

  @override
  String get blockContactBody =>
      'Та цаашид энэ харилцагчаас дуудлага эсвэл мессеж хүлээн авахгүй.';

  @override
  String get unblockContactBody =>
      'Та энэ харилцагчаас дуудлага, мессеж хүлээн авч эхэлнэ.';

  @override
  String get contactBlocked => 'Харилцагчийг блоклосон';

  @override
  String get contactUnblocked => 'Харилцагчийн хоригийг цуцалсан';

  @override
  String get noPhoneNumbersToBlock => 'Блоклох утасны дугаар алга';

  @override
  String get simSameAsSystem => 'Системтэй адилхан';

  @override
  String get simSameAsSystemSubtitle => 'Тохиргооны үндсэн SIM-г дагадаг';

  @override
  String get simAskEveryTimeForContact =>
      'Энэ харилцагчийн SIM сонгогчийг үргэлж харуул';

  @override
  String get ringtoneSetForContact =>
      'Энэ харилцагчийн хонхны аяыг дэлхий даяар тохируулсан';

  @override
  String get ringtoneClearedForContact =>
      'Холбоо барих хонхны аяыг өгөгдмөл болгож дахин тохируулна уу';

  @override
  String get ringtoneSilent => 'Чимээгүй';

  @override
  String failedPickRingtone(String error) {
    return 'Хонхны аяыг сонгож чадсангүй: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Хонхны аяыг тохируулж чадсангүй: $error';
  }

  @override
  String genericError(String error) {
    return 'Алдаа: $error';
  }

  @override
  String get noCallHistoryFound => 'Дуудлагын түүх олдсонгүй';

  @override
  String get speedDialVoicemail => 'Хурдан залгах: Дуут шуудан';

  @override
  String shareContactSubject(String name) {
    return 'Холбоо барих: $name';
  }

  @override
  String get contactInfo => 'Холбоо барих мэдээлэл';

  @override
  String get dontAskAgainSim => 'Дахиж битгий асуу';

  @override
  String get simDontAskAgainSubtitle =>
      'Энэ SIM-г өгөгдмөл болгон ашиглах (Тохиргоо хэсэгт өөрчлөх)';

  @override
  String get addContact => 'Харилцагч нэмэх';

  @override
  String get createContact => 'Харилцагч үүсгэх';

  @override
  String get paste => 'Буулгах';

  @override
  String get clear => 'Тодорхой';

  @override
  String get returnToCall => 'Дуудлага руу буцах';

  @override
  String get numberOfRecordsTitle => 'Бичлэгийн тоо';

  @override
  String get recordsPickerSubtitle =>
      'Хэдэн байнга холбогддог бичлэгүүдийг харуулах вэ (0 = унтраасан)';

  @override
  String get torchInfoTitle => 'Бамбар анивчих';

  @override
  String get torchInfoBody =>
      'Ирж буй, гарч буй эсвэл үргэлжилсэн дуудлагын үеэр камерын анивчдаг. Glyph гэрлээс хамааралгүй.';

  @override
  String get glyphMapTitle => 'Глифийн зохион байгуулалт';

  @override
  String get glyphMapBody =>
      'Юу ч биш Утас 1 Glyph LED бүс. Гарч буй болон дуудлагын хөдөлгөөнт дүрс нь эдгээр сувгуудыг ашигладаг.';

  @override
  String get answerMethodTitle => 'Хариулах арга';

  @override
  String get glyphOutgoingCallStyleTitle => 'Гарч буй дуудлагын загвар';

  @override
  String get glyphInCallAnimationTitle => 'Глифийн дуудлагын хөдөлгөөнт дүрс';

  @override
  String get themePickerTitle => 'Сэдэв';

  @override
  String get torchIncomingTitle => 'Ирж буй дуудлагын бамбар';

  @override
  String get torchOutgoingTitle => 'Гарч буй дуудлагын бамбар';

  @override
  String get torchOngoingTitle => 'Үргэлжилсэн дуудлагын бамбар';

  @override
  String get timePeriodTitle => 'Хугацаа';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Энэ дуудлагыг түүхээс устгах уу?';

  @override
  String get confirmDeleteAllCalls => 'Энэ дугаартай бүх дуудлагыг устгах уу?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Мессеж илгээнэ үү';

  @override
  String get addToExistingContactAction => 'Харилцагч руу нэмнэ үү';

  @override
  String get mobileLabel => 'Гар утас';

  @override
  String get callingSimForContactTitle => 'Энэ харилцагчийн SIM-г дуудаж байна';

  @override
  String get contactSettings => 'Холбоо барих тохиргоо';

  @override
  String get setCallingSim => 'Дуудлагын SIM-г тохируулах';

  @override
  String get contactRingtone => 'Холбоо барих хонхны ая';

  @override
  String get shareContact => 'Харилцагчийг хуваалцах';

  @override
  String get blockNumbers => 'Блок дугаарууд';

  @override
  String get unblockNumbers => 'Дугаарыг блокоос гаргах';

  @override
  String get connectedApps => 'Холбогдсон програмууд';

  @override
  String get simNotSet => 'Тохируулаагүй';

  @override
  String get ringtoneDefault => 'Өгөгдмөл';

  @override
  String get customRingtone => 'Захиалгат';

  @override
  String get aboutSection => 'тухай';

  @override
  String get aboutFeedbackSection => 'Тухай & санал хүсэлт';

  @override
  String get aboutDescription =>
      'Nothing Dialer нь нээлттэй эх сурвалж биш юм. Хэрэв та хөгжүүлэгч бол кодыг судалж, хувь нэмрээ оруулах боломжтой.';

  @override
  String get aboutViewSource => 'GitHub дээр үзэх';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Холбоосыг нээж чадсангүй';

  @override
  String get reviewSection => 'Шүүмж';

  @override
  String get reviewDescription =>
      'Юу ч залгахгүй байна уу? Google Play дээрх таны үнэлгээ бусдад апп олоход тусална.';

  @override
  String get reviewRateOnPlay => 'Google Play дээр үнэлгээ өгнө үү';

  @override
  String get reviewRateOnPlaySubtitle => 'Play Store жагсаалтыг нээнэ';

  @override
  String get reviewCouldNotOpen => 'Google Play-г нээж чадсангүй';

  @override
  String get breathSpeed => 'Амьсгалын хурд';

  @override
  String get breathSpeedBlinkHint => 'Доод = Анивчих, Дээд = Удаан амьсгал';

  @override
  String get speedSliderHint => 'Доод = хурдан, өндөр = удаан';

  @override
  String get swatchDefault => 'Өгөгдмөл';

  @override
  String get customAccentColorPicker => 'Тусгай өргөлтийн өнгө';

  @override
  String get customLightBackgroundPicker => 'Захиалгат цайвар дэвсгэр';

  @override
  String get customDarkBackgroundPicker => 'Захиалгат бараан дэвсгэр';

  @override
  String get customCallBackgroundPicker => 'Захиалгат дуудлагын дэвсгэр';

  @override
  String get ongoingCallStyleTitle => 'Үргэлжилсэн дуудлагын загвар';

  @override
  String get glyphMapUnavailable => 'Глифийн газрын зураг боломжгүй';

  @override
  String get animationDelayRange => 'Хөдөлгөөний саатал (1-10 секунд)';

  @override
  String get animationDelayRangeSingle =>
      'Хөдөлгөөнт дүрсний саатал (0.1 - 10 секунд)';

  @override
  String get inCallMute => 'Дууг хаах';

  @override
  String get inCallKeypad => 'Товчлуур';

  @override
  String get inCallSpeaker => 'Илтгэгч';

  @override
  String get inCallMore => 'Илүү';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Утас';

  @override
  String get inCallAddCall => 'Дуудлага нэмэх';

  @override
  String get inCallChangeSim => 'SIM солих';

  @override
  String get inCallDecline => 'Татгалзах';

  @override
  String get inCallAnswer => 'Хариулах';

  @override
  String get inCallMessage => 'Мессеж';

  @override
  String get inCallCalling => 'Дуудаж байна...';

  @override
  String get inCallIncoming => 'Ирж буй дуудлага';

  @override
  String get inCallSelectSim => 'SIM сонгох...';

  @override
  String get inCallSwitchingSim => 'SIM-г сольж байна...';

  @override
  String get inCallCallEnded => 'Дуудлага дууссан';

  @override
  String inCallCallingVia(String sim) {
    return '$sim-р залгаж байна';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return '<b>$sim</b>-р залгаж байна';
  }

  @override
  String get inCallChooseSim => 'Энэ дуудлагад зориулж SIM сонгоно уу';

  @override
  String get inCallDragAnswerDecline =>
      'Хариулахын тулд баруун тийш чирнэ үү · Татгалзахын тулд зүүн тийш чирнэ үү';

  @override
  String inCallMobileNumber(String number) {
    return 'Гар утас $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Одоогийн)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return '-аас <b>$sim</b>-ээр залгана уу';
  }

  @override
  String get inCallCallFrom => '-аас залгах';

  @override
  String get inCallUnknown => 'Тодорхойгүй';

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
  String get selectContactRingtone => 'Харилцагчийн хонхны аяыг сонгоно уу';

  @override
  String get speakToSearchPrompt => 'Хайлт хийхийн тулд ярь';

  @override
  String get phonePermissionRequired => 'Утасны зөвшөөрөл шаардлагатай';

  @override
  String callFailed(String error) {
    return 'Дуудлага амжилтгүй болсон: $error';
  }

  @override
  String get callPermissionDenied => 'Дуудлагын зөвшөөрлийг үгүйсгэв';

  @override
  String get alreadyDefaultDialer =>
      'Өгөгдмөл залгагчаар аль хэдийн тохируулсан';

  @override
  String get resetCustomization => 'Тохируулгыг дахин тохируулах';

  @override
  String get resetCustomizationSubtitle =>
      'Сонгосон тохиргоог өгөгдмөл болгож сэргээнэ үү';

  @override
  String get resetCustomizationInfoTitle => 'Юу дахин тохируулагдана';

  @override
  String get resetCustomizationInfoBody =>
      'Эдгээр нь өгөгдмөл байдалдаа буцаж ирдэг:\n\n• Хэл (төхөөрөмжийн өгөгдмөл)\n• Загвар, дэвсгэр, өргөлт болон дуудлагын арын өнгө\n• Фонт болон програмын дүрс\n• SIM тэмдгийн өнгө, загвар\n• Хариулах арга\n• Дуудлагын үеэр бамбар анивчдаг\n• Глифийн дуудлага болон дуудлагын доторх хөдөлгөөнт дүрсүүд\nдавтамжтай холбогддоггүй. өөрчлөгдсөн: өгөгдмөл SIM, хаагдсан дугаарууд, саяхны хайлт, дуртай зүйлс.';

  @override
  String get resetCustomizationConfirmTitle =>
      'Тохируулгыг дахин тохируулах уу?';

  @override
  String get resetCustomizationConfirmBody =>
      'Сонгосон тохиргоонууд өгөгдмөл рүү буцна. Өгөгдмөл SIM, блоклогдсон дугаарууд, сүүлийн үеийн болон дуртай зүйлс нь байгаагаараа үлдэнэ.';

  @override
  String get resetCustomizationDone => 'Тохиргоог өгөгдмөл рүү буцаана';

  @override
  String get defaultDialerTitle => 'ҮНДСЭН БОЛГОЖ\nТОХИРУУЛАХ';

  @override
  String get defaultDialerBody =>
      'Nothing Dialer ашиглахын тулд үүнийг үндсэн утасны апп болгон тохируулах шаардлагатай. Ингэснээр дуудлага удирдах, түүх харах, Glyph хөдөлгөөн ашиглах боломжтой болно.';

  @override
  String get defaultDialerButton => 'ҮНДСЭН БОЛГОЖ ТОХИРУУЛАХ';

  @override
  String get appIconPickerTitle => 'Аппын дүрс';

  @override
  String get iconUpdatedApplied =>
      'Дүрс шинэчлэгдлээ. Үндсэн дэлгэц шинэчлэгдэхэд хэсэг хугацаа шаардагдаж магадгүй.';

  @override
  String get iconUpdatedSaved =>
      'Сонголт хадгалагдлаа. Үндсэн дэлгэцийн дүрс эцсийн хувилбарт шинэчлэгдэнэ.';

  @override
  String get contactAvatarStyleNormal => 'Энгийн';

  @override
  String get contactAvatarStyleNothing => 'Nothing загвар';

  @override
  String contactsCount(int count) {
    return '$count харилцагч';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return 'Сонгосон хугацаанд $count дуудлага';
  }

  @override
  String get notifChannelOngoingCalls => 'Явагдаж буй дуудлагууд';

  @override
  String get notifChannelIncomingCalls => 'Ирж буй дуудлагууд';

  @override
  String get notifChannelMissedCalls => 'Аваагүй дуудлагууд';

  @override
  String notifIncomingCallFrom(String number) {
    return '$number-с ирж буй дуудлага';
  }

  @override
  String get notifTapToReturn => 'Дуудлага руу буцахын тулд товшино уу';

  @override
  String get inCallUnmute => 'Дууг нээх';

  @override
  String get inCallEnd => 'Дуусгах';

  @override
  String get missedCallSingle => 'Аваагүй дуудлага';

  @override
  String missedCallCount(int count) {
    return '$count аваагүй дуудлага';
  }

  @override
  String get missedCallBack => 'Буцааж залгах';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Буцааж залгахын тулд утасны зөвшөөрөл олгоно уу';

  @override
  String get nativeCannotPlaceCall => 'Дуудлага хийх боломжгүй';

  @override
  String get nativeCallFailedGeneric => 'Дуудлага амжилтгүй боллоо';

  @override
  String get quickReplyInClass => 'Хичээл дээр байна';

  @override
  String get quickReplyCallBack => 'Би буцаагаад залгая.';

  @override
  String get quickReplyCallLater => 'Би дараа залгая.';

  @override
  String get quickReplyInBus => 'Автобусанд байна';

  @override
  String get quickReplyWriteOwn => 'Өөрөө бичих...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Энэ төхөөрөмжид яриа танигч суулгаагүй байна. Google апп суулгах эсвэл Device Speech Services-г идэвхжүүлнэ үү.';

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
