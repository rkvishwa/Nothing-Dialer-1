// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get appTitle => 'Ոչինչ Dialer';

  @override
  String get settings => 'Կարգավորումներ';

  @override
  String get settingsSearchHint => 'Որոնման կարգավորումներ';

  @override
  String get settingsSearchNoResults => 'Պարամետրեր չեն գտնվել';

  @override
  String get general => 'Գեներալ';

  @override
  String get appearanceSection => 'Արտաքին տեսք';

  @override
  String get inCallScreenSection => 'Զանգի էկրան';

  @override
  String get simAndCallsSection => 'SIM և զանգեր';

  @override
  String get callListsSection => 'Զանգերի ցուցակներ';

  @override
  String get contactsAndRecentsSection => 'Կոնտակտներ և վերջին տվյալները';

  @override
  String get glyphCallingSection => 'Գլիֆ - կանչող';

  @override
  String get glyphOngoingSection => 'Գլիֆ - զանգի ժամանակ';

  @override
  String get torchIncomingGroup => 'Մուտքային';

  @override
  String get torchOutgoingGroup => 'Արտագնա';

  @override
  String get torchDuringCallGroup => 'Զանգի ժամանակ';

  @override
  String get theme => 'Թեմա';

  @override
  String get themeSystemDefault => 'Համակարգի լռելյայն';

  @override
  String get themeLight => 'Լույս';

  @override
  String get themeDark => 'Մութ';

  @override
  String get themeFollowSystem => 'Հետևեք համակարգի կարգավորումներին';

  @override
  String get themeAlwaysLight => 'Միշտ օգտագործեք թեթև թեմա';

  @override
  String get themeAlwaysDark => 'Միշտ օգտագործեք մուգ թեմա';

  @override
  String get language => 'Լեզու';

  @override
  String get languageDeviceDefault => 'Սարքի լռելյայն';

  @override
  String get languagePickerTitle => 'Լեզու';

  @override
  String get languageSearchHint => 'Լեզուների որոնում';

  @override
  String get font => 'Տառատեսակ';

  @override
  String get fontSystem => 'Համակարգի լռելյայն';

  @override
  String get fontNdot => 'Ոչինչ (ՈՉ)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Որոշ տառատեսակներ չեն ներառում բոլոր գրային համակարգերը։ Ներբեռնեք այս փաթեթը, որպեսզի բոլոր լեզուները ճիշտ ցուցադրվեն։';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Այս տառատեսակներն արդեն ներբեռնված են այս սարքում։';

  @override
  String get fontNotoDownload => 'Բազմալեզու տառատեսակներ';

  @override
  String get fontNotoDownloading => 'Ներբեռնվում է…';

  @override
  String get fontNotoReady => 'Ներբեռնված է';

  @override
  String get fontNotoDownloadFailed =>
      'Տառատեսակի ներբեռնումը ձախողվեց: Ստուգեք ձեր կապը և նորից փորձեք:';

  @override
  String get fontNotoUseAfterDownload =>
      'Ներբեռնեք բազմալեզու տառատեսակները՝ լեզուների ամբողջական աջակցման համար';

  @override
  String get fontPickerTitle => 'Տառատեսակ';

  @override
  String get fontPreviewSample => 'Ոչինչ Dialer';

  @override
  String get fontAppWide => 'Հավելվածի տառատեսակ';

  @override
  String get fontApplyTo => 'Դիմել';

  @override
  String get fontApplyEntireApp => 'Ամբողջ հավելվածը';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Նույն տառատեսակը ամենուր, ներառյալ զանգը';

  @override
  String get fontApplyTitlesOnly => 'Վերնագրեր և վերնագրեր';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Միայն մեծ վերնագրեր և բաժինների վերնագրեր';

  @override
  String get fontApplyCustomize => 'Անհատականացնել';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Ընտրեք տառատեսակ ըստ էկրանի և տեքստի տեսակի';

  @override
  String get fontCustomizeSection => 'Անհատականացրեք ըստ էկրանի';

  @override
  String get fontCustomizeScreenHint =>
      'Ընտրեք տառատեսակ յուրաքանչյուր տեքստի ոճի համար: Անփոփոխ ոճերն օգտագործում են վերը նշված հավելվածի տառատեսակը:';

  @override
  String get fontResetScreen => 'Վերականգնել';

  @override
  String get fontUsesAppDefault => 'Նույնը, ինչ հավելվածի տառատեսակը';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count մաքսային ոճեր';
  }

  @override
  String get fontCustomizeGroupCalls => 'Զանգեր և մարդիկ';

  @override
  String get fontCustomizeGroupDialer => 'Dialer';

  @override
  String get fontCustomizeGroupApp => 'Հավելված և համակարգ';

  @override
  String get fontCustomizeEditScreens => 'Խմբագրել մեկ էկրանի տառատեսակները';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Հպեք էկրանին, այնուհետև կարգավորեք տեքստի ոճերը';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count էկրանները հարմարեցված են';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Տառատեսակ $role-ի համար';
  }

  @override
  String get fontChipSystem => 'Համակարգ';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Սերիֆ';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Էջի վերնագիր';

  @override
  String get fontRoleSectionHeader => 'Բաժնի վերնագիր';

  @override
  String get fontRolePrimary => 'Առաջնային տեքստ';

  @override
  String get fontRoleSecondary => 'Երկրորդական տեքստ';

  @override
  String get fontRoleButton => 'Կոճակներ';

  @override
  String get fontRoleDialKey => 'Dialpad ստեղներ';

  @override
  String get fontSurfaceRecents => 'Վերջերս';

  @override
  String get fontSurfaceContacts => 'Կոնտակտներ';

  @override
  String get fontSurfaceSettings => 'Կարգավորումներ';

  @override
  String get fontSurfaceDialpad => 'Dialpad';

  @override
  String get fontSurfaceShell => 'Նավիգացիա';

  @override
  String get fontSurfaceDefaultDialer => 'Կանխադրված հավաքիչի հուշում';

  @override
  String get fontSurfaceFavourites => 'Ֆավորիտներ';

  @override
  String get fontSurfaceBlocked => 'Արգելափակված համարներ';

  @override
  String get fontSurfaceContactDetail => 'Կոնտակտային տվյալ';

  @override
  String get fontSurfaceCallHistory => 'Զանգերի պատմություն';

  @override
  String get fontSurfaceSheets => 'Թերթեր և ընտրողներ';

  @override
  String get fontSurfaceInCall => 'Զանգի էկրան';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - ամբողջ հավելվածը';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - միայն վերնագրեր';
  }

  @override
  String get fontSubtitleCustomize => 'Պատվերով մեկ էկրանին';

  @override
  String get fontTextSizeSection => 'Տեքստի չափը';

  @override
  String get fontTextSizeTitle => 'Վերնագրեր';

  @override
  String get fontTextSizeSubtitle => 'Ենթագրեր';

  @override
  String get fontTextSizeContent => 'Հիմնական տեքստ';

  @override
  String get fontTextSizeHint =>
      'Ընթացիկ չափը գտնվում է մեջտեղում: Անհրաժեշտության դեպքում ցատկեք ավելի փոքր կամ մեծ:';

  @override
  String get fontTextSizeDefault => 'Կանխադրված';

  @override
  String get fontTextSizeCustom => 'Պատվերով չափսեր';

  @override
  String get fontTextSizeReset => 'Վերականգնել լռելյայն';

  @override
  String get fontTextSizePreviewLabel => 'Նախադիտում';

  @override
  String get background => 'Նախապատմություն';

  @override
  String get accent => 'Առոգանություն';

  @override
  String get lightBackground => 'Թեթև ֆոն';

  @override
  String get lightAccent => 'Թեթև շեշտ';

  @override
  String get darkBackground => 'Մուգ ֆոն';

  @override
  String get darkAccent => 'Մուգ առոգանություն';

  @override
  String get callBackground => 'Զանգի ֆոն';

  @override
  String get contactPhotos => 'Կոնտակտային լուսանկարներ';

  @override
  String get contactPhotoDisplayMode => 'Ցուցադրման ռեժիմ';

  @override
  String get contactPhotoModeOff => 'Անջատված';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Ցույց տալ միայն սկզբնատառերը, առանց կոնտակտային լուսանկարների';

  @override
  String get contactPhotoModeAvatar => 'Անձնանշան';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Ցուցադրել ցուցակներում և զանգերում կտրված լուսանկարները';

  @override
  String get contactPhotoModeFullscreen => 'Ամբողջ էկրանով';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Օգտագործեք կոնտակտային լուսանկարը որպես ֆոն մանրամասների և զանգի էկրանների վրա';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Ֆոնի դիրք';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Ամբողջ էկրան';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Լուսանկարը լրացնում է ամբողջ էկրանը բովանդակության հետևում';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Վերին հատված';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Լուսանկարը վերին կեսում, ավելի քիչ խոշորացում, դեմքը ավելի տեսանելի է';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Կենտրոն';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Լուսանկարը ուղղահայաց կենտրոնացված է էկրանին';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Ստորին հատված';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Լուսանկարը էկրանի ստորին կեսում';

  @override
  String get contactAvatarShape => 'Ավատարի ձևը';

  @override
  String get contactAvatarShapeSubtitle =>
      'Ձևը, որն օգտագործվում է կոնտակտների, ընտրյալների և զանգի էկրանի ավատարների համար';

  @override
  String get contactAvatarShapeCircle => 'Շրջանակ';

  @override
  String get contactAvatarShapeRoundedSquare => 'Կլորացված քառակուսի';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Ադամանդ';

  @override
  String get contactAvatarShapeHexagon => 'Վեցանկյուն';

  @override
  String get contactAvatarShapeOctagon => 'Ութանկյուն';

  @override
  String get contactAvatarShapeStar => 'Աստղ';

  @override
  String get contactAvatarShapeShield => 'Վահան';

  @override
  String get contactAvatarShapePentagon => 'Պենտագոն';

  @override
  String get recentsContactPhotosSection => 'Վերջերս';

  @override
  String get recentsShowContactPhotos => 'Ցուցադրել լուսանկարները վերջիններում';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Ցուցադրել կոնտակտային լուսանկարները Վերջինների էկրանին: Լռելյայն անջատված է:';

  @override
  String get recentsAvatarShape => 'Ավատարի վերջին ձևը';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Ձևը, որն օգտագործվում է ավատարների համար միայն վերջինների էկրանին';

  @override
  String get contactAvatarSize => 'Կոնտակտի ավատարի չափը';

  @override
  String get contactAvatarSizeSubtitle =>
      'Ավատարների չափը կոնտակտներում, ընտրանիներում և կոնտակտի մանրամասներում';

  @override
  String get recentsAvatarSize => 'Վերջինների ավատարի չափը';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Ավատարների չափը «Վերջինները» ցանկում';

  @override
  String get openDialpadOnLaunch =>
      'Բացել հավաքման վահանակը գործարկման ժամանակ';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Ցույց տալ հավաքման ստեղնախումբը հավելվածը բացելիս';

  @override
  String get dialpadDeleteButton => 'Ջնջելու կոճակ';

  @override
  String get dialpadDeleteColorDefault => 'Թեմայի գույն';

  @override
  String get dialpadDeleteSize => 'Չափ';

  @override
  String get customDialpadDeletePicker => 'Ջնջելու կոճակի գույն';

  @override
  String get contactPhotoPreviewContacts => 'Կոնտակտներ';

  @override
  String get contactPhotoPreviewRecents => 'Վերջերս';

  @override
  String get contactPhotoPreviewBothOn =>
      'Լուսանկարները ցուցադրված են կոնտակտներում և վերջին';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Լուսանկարները միայն կոնտակտներում - Վերջինները ցույց են տալիս սկզբնատառերը';

  @override
  String get contactPhotoPickFromGallery => 'Ընտրեք պատկերասրահից';

  @override
  String get contactPhotoRemove => 'Հեռացնել լուսանկարը';

  @override
  String get contactPhotoUpdated => 'Կոնտակտային լուսանկարը թարմացվել է';

  @override
  String get contactPhotoRemoved => 'Կոնտակտային լուսանկարը հեռացվել է';

  @override
  String get contactPhotoPickError =>
      'Չհաջողվեց թարմացնել կոնտակտային լուսանկարը';

  @override
  String get contactPhotoCropTitle => 'Կտրել լուսանկարը';

  @override
  String get contactPhotoCropDone => 'Կատարված է';

  @override
  String get contactPhotoCropCancel => 'Չեղարկել';

  @override
  String get appIcon => 'Հավելվածի պատկերակ';

  @override
  String get answerMethod => 'Պատասխանի մեթոդ';

  @override
  String get answerSlide => 'Սահեցրեք պատասխանելու համար';

  @override
  String get answerSlideSubtitle =>
      'Սահեցրեք ձախ/աջ գծի վրա, ինչպես Google Phone-ը';

  @override
  String get answerButton => 'Կոճակի հպում';

  @override
  String get answerButtonSubtitle => 'Հպեք պատասխանի կամ մերժման կոճակներին';

  @override
  String get answerHuawei => 'Huawei ոճը';

  @override
  String get answerHuaweiSubtitle =>
      'Քաշեք շրջանակը դեպի կանաչ հեռախոս՝ պատասխանելու համար';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - քաշել կանաչ / կարմիր';

  @override
  String get answerWithVolumeKey => 'Պատասխանելու կոճակ';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Ձայնի կոճակները պատասխանում են մուտքային զանգին';

  @override
  String get endCallWithPowerKey => 'Զանգն ավարտելու կոճակ';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Սնուցման կոճակը մերժում է մուտքային զանգը կամ ավարտում ընթացիկ զանգը';

  @override
  String get calling => 'Զանգահարելով';

  @override
  String get callDisplay => 'Զանգի ցուցադրում';

  @override
  String get callDisplaySubtitleDefault => 'Ցույց տալ անունը և համարը';

  @override
  String get callDisplaySubtitleNameOnlyIncoming =>
      'Անունը միայն մուտքի դեպքում';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Անունը միայն ելքային';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Անվանեք միայն զանգի ժամանակ';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM քարտը թաքնված է մուտքի վրա';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing =>
      'SIM քարտը թաքցված է ելքային ժամանակ';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'SIM քարտը թաքնված է զանգի ընթացքում';

  @override
  String get incomingUi => 'Մուտքային զանգ';

  @override
  String get incomingUiSubtitleDefault =>
      'Ամբողջ էկրանով կողպված և ապակողպված վիճակում';

  @override
  String get incomingUiSheetTitle => 'Մուտքային զանգ';

  @override
  String get incomingUiWhenLocked => 'Երբ հեռախոսը կողպված է';

  @override
  String get incomingUiWhenUnlocked => 'Գլխավոր էկրանին կամ այլ հավելվածներում';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Մինչ դուք Nothing Dialer-ի ներսում եք, մուտքային զանգերն օգտագործում են ներհավելվածային քարտ։ Համակարգային ելնող պատուհանը օգտագործվում է գլխավոր էկրանին կամ այլ հավելվածներում։';

  @override
  String get incomingUiStyleFullscreen => 'Ամբողջ էկրան';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Պատասխանել կողպէկրանի կամ ընթացիկ հավելվածի վրա';

  @override
  String get incomingUiStylePopup => 'Ելնող պատուհան';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Վերին քարտ՝ պատասխանելու և մերժելու կոճակներով';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Կողպէկրանը՝ ամբողջ էկրանով';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android-ը պետք է թույլատրի ամբողջ էկրանով ծանուցումները Nothing Dialer-ի համար, հակառակ դեպքում զանգերը չեն ծածկի կողպէկրանը։';

  @override
  String get incomingUiFullScreenPermissionAction =>
      'Թույլատրել Կարգավորումներում';

  @override
  String get callDisplaySheetTitle => 'Զանգի ցուցադրում';

  @override
  String get callDisplayHideNumberSection => 'Թաքցնել համարը';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Միայն պահպանված կոնտակտների համար: Անհայտ թվերը դեռ ցույց են տալիս համարը:';

  @override
  String get callDisplayHideSimSection => 'Թաքցնել զանգող SIM-ը';

  @override
  String get callDisplayHideNumberIncoming => 'Մուտքային զանգեր';

  @override
  String get callDisplayHideNumberOutgoing => 'Ելքային զանգեր';

  @override
  String get callDisplayHideNumberInCall => 'Զանգի ժամանակ';

  @override
  String get callDisplayHideSimIncoming => 'Մուտքային զանգեր';

  @override
  String get callDisplayHideSimOutgoing => 'Ելքային զանգեր';

  @override
  String get callDisplayHideSimInCall => 'Զանգի ժամանակ';

  @override
  String get defaultSim => 'Կանխադրված SIM';

  @override
  String get simIconColor => 'SIM պատկերակի գույները';

  @override
  String simIconColorFor(String label) {
    return '$label պատկերակի գույնը';
  }

  @override
  String get simIconColorSubtitle => 'Զանգերի պատմության կրծքանշան';

  @override
  String get simIconColorDefault => 'Թեմայի լռելյայն';

  @override
  String get simIconStyleOutline => 'Ուրվագիծ';

  @override
  String get simIconStyleFill => 'Լրացրեք';

  @override
  String get simIconStyleSection => 'Ոճ';

  @override
  String get simIconBadgeColor => 'Գույն';

  @override
  String get customSimIconColorPicker => 'Պատվերով SIM պատկերակի գույնը';

  @override
  String get askEveryTime => 'Հարցրեք ամեն անգամ';

  @override
  String get askEveryTimeSubtitle =>
      'Ցույց տալ SIM ընտրիչը յուրաքանչյուր զանգից առաջ';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'SIM քարտեր չեն գտնվել';

  @override
  String couldNotLoadSims(String error) {
    return 'Չհաջողվեց բեռնել SIM քարտերը՝ $error';
  }

  @override
  String get allFavourites => 'Բոլոր ֆավորիտները';

  @override
  String get allFavouritesSubtitle =>
      'Վերադասավորեք, հեռացրեք և ավելացրեք կոնտակտներից';

  @override
  String get blockedNumbers => 'Արգելափակված համարներ';

  @override
  String get blockedNumbersSubtitle => 'Դիտեք և ապաշրջափակեք համարները';

  @override
  String get soundsAndVibration => 'Ձայններ և թրթռում';

  @override
  String get soundsAndVibrationSubtitle =>
      'Զանգի, թրթռման, հավաքման պահոցի ձայներ';

  @override
  String couldNotOpenSettings(String error) {
    return 'Չհաջողվեց բացել կարգավորումները՝ $error';
  }

  @override
  String get frequentlyContacted => 'Հաճախակի շփվել';

  @override
  String get numberOfRecords => 'Գրառումների քանակը';

  @override
  String get timePeriod => 'Ժամանակահատվածը';

  @override
  String get periodLast24Hours => 'Վերջին 24 ժամը';

  @override
  String get periodLast24HoursSubtitle => 'Զանգեր անցյալ օրվանից';

  @override
  String get periodLast7Days => 'Վերջին 7 օրը';

  @override
  String get periodLast7DaysSubtitle => 'Անցած շաբաթվա զանգեր';

  @override
  String get periodLast30Days => 'Վերջին 30 օրը';

  @override
  String get periodLast30DaysSubtitle => 'Անցած ամսվա զանգեր';

  @override
  String get periodLast12Months => 'Վերջին 12 ամիսները';

  @override
  String get periodLast12MonthsSubtitle => 'Զանգեր անցած տարվանից';

  @override
  String get periodAllTime => 'Ամբողջ ժամանակ';

  @override
  String get periodAllTimeSubtitle => 'Զանգերի ամբողջ պատմությունը';

  @override
  String get frequentMaxOff => 'Անջատված';

  @override
  String frequentMaxCount(int count) {
    return '$count կոնտակտներ';
  }

  @override
  String get torchBlink => 'Ջահը թարթել';

  @override
  String get torchIncomingCall => 'Մուտքային զանգի ջահը';

  @override
  String get torchOutgoingCall => 'Ելքային զանգի ջահը';

  @override
  String get torchOngoingCall => 'Շարունակական զանգի ջահը';

  @override
  String get torchIncomingInterval => 'Մուտքային թարթման միջակայքը';

  @override
  String get torchOutgoingInterval => 'Թարթման ելքային միջակայքը';

  @override
  String get torchOngoingInterval => 'Շարունակվող թարթման ընդմիջում';

  @override
  String get torchOff => 'Անջատված';

  @override
  String get torchOffIncomingSubtitle => 'Զանգի ընթացքում ջահ չկա';

  @override
  String get torchOffOutgoingSubtitle => 'Չկա ջահը հավաքելիս';

  @override
  String get torchOffOngoingSubtitle => 'Ակտիվ զանգի ժամանակ ջահ չկա';

  @override
  String get torchFixedInterval => 'Հաստատուն միջակայք';

  @override
  String get torchFixedIntervalSubtitle => 'Թարթել սահմանված արագությամբ';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds վ';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds թարթել';
  }

  @override
  String get flashlightUnavailable => 'Լապտերը հասանելի չէ այս սարքում';

  @override
  String get glyphLights => 'Glyph Lights';

  @override
  String get glyphCallingAnimation => 'Գլիֆ կանչող անիմացիա';

  @override
  String get glyphOngoingAnimation => 'Շարունակական զանգերի անիմացիա';

  @override
  String get glyphNone => 'Ոչ մեկը';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Անջատեք Glyph լույսերը ելքային զանգերի համար';

  @override
  String get glyphNoneInCallSubtitle =>
      'Անջատեք Glyph լույսերը, երբ ակտիվ զանգահարեք';

  @override
  String get glyphBreathProgress => 'Շունչ և առաջընթաց';

  @override
  String get glyphBreathProgressSubtitle =>
      'Լույսերը շնչում են, մինչ գիծը լցվում է ավելի քան 65 վայրկյան';

  @override
  String get glyphAccumulate => 'Կուտակել';

  @override
  String get glyphAccumulateSubtitle =>
      'C1-C4 լույսերի վրա անիմացիայի կուտակում';

  @override
  String get glyphSingle => 'Միայնակ';

  @override
  String get glyphSingleSubtitle => 'Մեկ լույս, որը շարժվում է C1-C4-ով';

  @override
  String get glyphBreath => 'Շունչ';

  @override
  String get glyphBreathSubtitle => 'Ընտրեք լույսեր և արագություն';

  @override
  String get glyphSteady => 'Կայուն';

  @override
  String get glyphSteadySubtitle => 'Ընտրված լույսերը մնում են վառ';

  @override
  String get breathSettings => 'Շնչառության կարգավորումներ';

  @override
  String get activeLights => 'Ակտիվ լույսեր';

  @override
  String lightsCount(int count) {
    return '$count լույսեր';
  }

  @override
  String get speedSettings => 'Արագության կարգավորումներ';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms ուշացում';
  }

  @override
  String get durationAndSpeed => 'Տևողություն և արագություն';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '$durationվ տևողություն, $intervalմ միջակայք';
  }

  @override
  String get cancel => 'Չեղարկել';

  @override
  String get done => 'Կատարված է';

  @override
  String get save => 'Պահպանել';

  @override
  String get block => 'Արգելափակել';

  @override
  String get delete => 'Ջնջել';

  @override
  String get recents => 'Վերջերս';

  @override
  String get contacts => 'Կոնտակտներ';

  @override
  String get hideFavouritesOnRecents => 'Թաքցնել ընտրյալները Recents-ում';

  @override
  String get showFavouritesOnRecents => 'Ցույց տալ ֆավորիտները Recents-ում';

  @override
  String get ongoingCall => 'Ընթացիկ զանգ';

  @override
  String get setAsDefaultTitle => 'SET AS\nԼԱՆԿԱԴՐՎԱԾ';

  @override
  String get setAsDefaultBody =>
      'Nothing Dialer-ն օգտագործելու համար այն պետք է սահմանվի որպես ձեր կանխադրված հեռախոսի հավելված: Սա թույլ է տալիս կառավարել զանգերը, դիտել պատմությունը և օգտագործել Glyph-ի անիմացիաները:';

  @override
  String get setAsDefaultButton => 'ՍՏԵՂԾԵԼ ՈՐՊԵՍ ԼԱՆԿԱԴՐՎԱԾ';

  @override
  String get nothingDialerBrand => 'ՈՉԻՆՉ ՀԱՄԱՐ 1';

  @override
  String get favourites => 'Ֆավորիտներ';

  @override
  String get addFavourite => 'Ավելացնել սիրելի';

  @override
  String get favouritesDrawerHint =>
      'Կոնտակտներ ավելացնելու համար օգտագործեք ընտրացանկը: Հպեք դարակից դուրս կամ սահեցրեք այն փակված: Աստղանշեք կոնտակտը նրանց մանրամասներից կամ երկար սեղմեք զանգը վերջինների մեջ:';

  @override
  String get menu => 'Մենյու';

  @override
  String get noFavouritesYet =>
      'Դեռևս ֆավորիտներ չկան:\nԲացեք ընտրացանկը՝ մեկը ավելացնելու համար կամ աստղանշեք կոնտակտ:';

  @override
  String get contactsPermissionNeeded =>
      'Անհրաժեշտ է կոնտակտների թույլտվություն';

  @override
  String get chooseContact => 'Ընտրեք կոնտակտ';

  @override
  String get noPhone => 'Հեռախոս չկա';

  @override
  String get pickNumber => 'Ընտրեք համարը';

  @override
  String get contactHasNoPhone => 'Այս կոնտակտը հեռախոսահամար չունի';

  @override
  String get blockNumber => 'Արգելափակման համարը';

  @override
  String get enterPhoneNumber => 'Մուտքագրեք հեռախոսահամարը';

  @override
  String unblockedDisplay(String display) {
    return 'Արգելափակված է $display';
  }

  @override
  String get couldNotUnblockNumber => 'Չհաջողվեց ապաարգելափակել համարը';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked արգելափակված է • $matched համընկնում է';
  }

  @override
  String get contactsPermissionMissing =>
      'Կոնտակտների թույլտվությունը բացակայում է: Հպեք՝ ուղղելու համար:';

  @override
  String get noBlockedNumbers => 'Արգելափակված համարներ չկան';

  @override
  String get unknownContact => 'Անհայտ կոնտակտ';

  @override
  String get unblock => 'Ապաշրջափակել';

  @override
  String get permissionNeeded => 'Անհրաժեշտ է թույլտվություն';

  @override
  String get grantPhonePermission =>
      'Հեռախոսին թույլտվություն տվեք տեսնել ձեր զանգերի պատմությունը:';

  @override
  String get grantContactsPermission =>
      'Կոնտակտներին թույլտվություն տվեք տեսնել ձեր հասցեագիրքը:';

  @override
  String get openSettings => 'Բացեք Պարամետրերը';

  @override
  String get tryAgain => 'Նորից փորձեք';

  @override
  String get couldNotLoadContacts => 'Չհաջողվեց բեռնել կոնտակտները';

  @override
  String get contactsLoadError =>
      'Ինչ-որ սխալ առաջացավ ձեր հասցեագիրքը կարդալիս:';

  @override
  String get noContactsFound => 'Կոնտակտներ չեն գտնվել';

  @override
  String get contactsEmptySubtitle => 'Ձեր սարքի կոնտակտները կհայտնվեն այստեղ:';

  @override
  String get searchContacts => 'Որոնել կոնտակտներ…';

  @override
  String get searchRecentCalls => 'Որոնեք վերջին զանգերը';

  @override
  String get fromContacts => 'Կոնտակտներից';

  @override
  String get recentsSearchSection => 'Վերջին որոնումները';

  @override
  String get recentsSearchShowContacts => 'Ցույց տալ կոնտակտները որոնման մեջ';

  @override
  String get recentsSearchShowContactsSubtitle =>
      '«Վերջիններ» որոնելիս, զանգերի պատմության արդյունքների տակ ցույց տվեք նաև ձեր հասցեագրքից համապատասխան մարդկանց:';

  @override
  String get showMailSyncedContacts =>
      'Ցուցադրել փոստով համաժամեցված կոնտակտները';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Ներառել առանց հեռախոսահամարի էլ. փոստից ավելացված մարդկանց։';

  @override
  String get voiceSearch => 'Ձայնային որոնում';

  @override
  String get createNewContact => 'Ստեղծեք նոր կոնտակտ';

  @override
  String callError(String error) {
    return 'Զանգի սխալ՝ $error';
  }

  @override
  String get noRecentCalls => 'Վերջին զանգեր չկան';

  @override
  String get callHistoryEmpty => 'Ձեր զանգերի պատմությունը կհայտնվի այստեղ:';

  @override
  String get loadMore => 'Բեռնել ավելին';

  @override
  String get frequentlyContactedHeader => 'Հաճախակի շփվել';

  @override
  String get recentHistory => 'Վերջին պատմություն';

  @override
  String get noFavouritesRecentsHint =>
      'Դեռևս ֆավորիտներ չկան: Աստղանշեք կոնտակտը, երկար սեղմեք զանգը կամ օգտագործեք «Ընտրյալներ» ներդիրը:';

  @override
  String get copyNumber => 'Պատճենել համարը';

  @override
  String get editNumberBeforeCall => 'Խմբագրել համարը զանգից առաջ';

  @override
  String get removeFromFavourites => 'Հեռացնել ընտրյալներից';

  @override
  String get addToFavourites => 'Ավելացնել ընտրյալների մեջ';

  @override
  String get blockNumberQuestion => 'Արգելափակե՞լ համարը:';

  @override
  String blockNumberConfirm(String number) {
    return 'Դուք այլևս չեք ստանա զանգեր կամ հաղորդագրություններ $number-ից:';
  }

  @override
  String get blocked => 'Արգելափակված';

  @override
  String get couldNotBlock => 'Չհաջողվեց արգելափակել';

  @override
  String get contactNotOnDevice => 'Կոնտակտը պահված չէ այս սարքում';

  @override
  String get unblocked => 'Արգելափակված է';

  @override
  String get numberCopied => 'Համարը պատճենված է';

  @override
  String get showLess => 'Ցույց տալ ավելի քիչ';

  @override
  String get showAllTimes => 'Ցույց տալ բոլոր ժամանակները';

  @override
  String mostRecent(String time) {
    return 'Ամենավերջին · $time';
  }

  @override
  String get videoCall => 'Տեսազանգ';

  @override
  String get couldNotPlaceVideoCall => 'Չհաջողվեց տեսազանգ կատարել';

  @override
  String get message => 'Հաղորդագրություն';

  @override
  String get couldNotOpenMessaging =>
      'Չհաջողվեց բացել հաղորդագրությունների հավելվածը';

  @override
  String get history => 'Պատմություն';

  @override
  String get viewContact => 'Դիտել կոնտակտը';

  @override
  String get addToContact => 'Ավելացնել կոնտակտում';

  @override
  String get callTypeMissed => 'Բաց թողած';

  @override
  String get callTypeRejected => 'Մերժված է';

  @override
  String get callTypeIncoming => 'Մուտքային';

  @override
  String get callTypeOutgoing => 'Արտագնա';

  @override
  String get today => 'Այսօր';

  @override
  String get yesterday => 'Երեկ';

  @override
  String get justNow => 'Հենց հիմա';

  @override
  String minutesAgo(int count) {
    return '$count րոպե առաջ';
  }

  @override
  String hoursAgo(int count) {
    return '$count ժամ առաջ';
  }

  @override
  String get filterAll => 'Բոլորը';

  @override
  String get filterMissed => 'Բաց թողած';

  @override
  String get filterContacts => 'Կոնտակտներ';

  @override
  String get filterNonContacts => 'Ոչ կոնտակտներ';

  @override
  String get iconUpdated =>
      'Պատկերակը թարմացվել է: Ձեր հիմնական էկրանը կարող է մի պահ տևել թարմացման համար:';

  @override
  String get iconSavedRelease =>
      'Ընտրությունը պահպանված է: Հիմնական էկրանի պատկերակը թարմացվում է թողարկման ձևաչափերում:';

  @override
  String couldNotChangeIcon(String error) {
    return 'Չհաջողվեց փոխել պատկերակը. $error';
  }

  @override
  String get launcherClassicBlack => 'Դասական (սև)';

  @override
  String get launcherLight => 'Լույս';

  @override
  String get launcherNothingRed => 'Կարմիր ոչինչ';

  @override
  String get launcherNothingBlue => 'Nothing կապույտ';

  @override
  String get launcherNothingGreen => 'Nothing կանաչ';

  @override
  String get launcherSolidGreen => 'Հոծ կանաչ';

  @override
  String get launcherSolidBlue => 'Հոծ կապույտ';

  @override
  String get launcherDarkGrey => 'Մուգ մոխրագույն';

  @override
  String get launcherCream => 'Կրեմ';

  @override
  String get launcherRetroPhone => 'Ռետրո հեռախոս';

  @override
  String get launcherRetroPhoneLight => 'Ռետրո հեռախոս (թեթև)';

  @override
  String get voiceSearchUnavailable =>
      'Ձայնային որոնումը հասանելի չէ այս սարքում:';

  @override
  String voiceSearchFailed(String error) {
    return 'Ձայնային որոնումը ձախողվեց՝ $error';
  }

  @override
  String get customColor => 'Պատվերով';

  @override
  String get selectColor => 'Ընտրեք գույնը';

  @override
  String get reset => 'Վերականգնել';

  @override
  String get simPickerTitle => 'Ընտրեք SIM';

  @override
  String get simChooseForCall => 'Ընտրեք SIM քարտ այս զանգի համար';

  @override
  String get defaultSimAsk => 'Հարցրեք ամեն անգամ';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Կոնտակտային տվյալներ';

  @override
  String get call => 'Զանգահարեք';

  @override
  String get share => 'Կիսվել';

  @override
  String get favourite => 'Սիրված';

  @override
  String get unfavourite => 'Անսիրելի';

  @override
  String get blockContact => 'Արգելափակել կոնտակտը';

  @override
  String get unblockContact => 'Արգելափակել կոնտակտը';

  @override
  String get deleteContact => 'Ջնջել կոնտակտը';

  @override
  String get phone => 'Հեռախոս';

  @override
  String get email => 'Էլ';

  @override
  String get ringtone => 'Ringtone';

  @override
  String get defaultRingtone => 'Կանխադրված';

  @override
  String get simForContact => 'SIM այս կոնտակտի համար';

  @override
  String get callHistoryTitle => 'Զանգերի պատմություն';

  @override
  String get noCallsWithNumber => 'Այս համարով զանգեր չկան';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m $secondsվրկ';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds վրկ';
  }

  @override
  String get glyphAnimationStyle => 'Գլիֆի անիմացիա';

  @override
  String get inCallGlyphAnimationStyle => 'In-call Glyph անիմացիան';

  @override
  String get recordsOff => 'Անջատված';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Կանխադրված SIM';

  @override
  String get nothingPhoneOnly => 'Ոչինչ Միայն հեռախոս';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Գլիֆի առանձնահատկությունները պահանջում են Nothing Phone';

  @override
  String get custom => 'Պատվերով';

  @override
  String presetColorHex(String hex) {
    return 'Նախադրված · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Պատվերով · $hex';
  }

  @override
  String get oneContact => '1 կոնտակտ';

  @override
  String upToContacts(int count) {
    return 'Մինչև $count կոնտակտ';
  }

  @override
  String get answerButtonTapSubtitle => 'Պատասխանելու համար սեղմեք կոճակը';

  @override
  String get filterCalls => 'Զտել զանգերը';

  @override
  String get filterTooltip => 'Զտել';

  @override
  String get settingsTooltip => 'Կարգավորումներ';

  @override
  String get filterAllSubtitle => 'Ամբողջական զանգերի մատյան';

  @override
  String get filterMissedSubtitle => 'Բաց թողնված և մերժված';

  @override
  String get filterContactsSubtitle =>
      'Զանգերը համընկնում են պահված կոնտակտի հետ';

  @override
  String get filterNonContactsSubtitle => 'Թվերը ձեր հասցեագրքում չկան';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Ընթացիկ զանգ՝ $detail';
  }

  @override
  String get defaultSimForCalls => 'Կանխադրված SIM զանգերի համար';

  @override
  String get blinkInterval => 'Թարթման ընդմիջում';

  @override
  String get close => 'Փակել';

  @override
  String get frequentlyContactedInfoBody =>
      'Ցույց է տալիս ձեր ամենաշատ զանգահարած հեռախոսահամարները «Վերջիններ» ներդիրի վերևում՝ հիմնվելով ձեր ընտրած ժամանակահատվածում յուրաքանչյուր համարի հետ մուտքային, ելքային, բաց թողնված կամ մերժված զանգերի վրա:\n\nԳրառումների քանակը՝ սա անջատելու համար սահմանեք 0: Օգտագործեք 1–20՝ ցույց տալու համար, որ շատ վերին կոնտակտներ:\n\nԺամկետը կիրառվում է միայն այն դեպքում, երբ ցուցադրվում է առնվազն մեկ կոնտակտ:';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count լույսեր, ${ms}ms արագություն';
  }

  @override
  String get deleteContactQuestion => 'Ջնջե՞լ կոնտակտը';

  @override
  String get deleteContactBody => 'Այս կոնտակտն ընդմիշտ կջնջվի ձեր սարքից:';

  @override
  String get blockContactQuestion => 'Արգելափակե՞լ կոնտակտը';

  @override
  String get unblockContactQuestion => 'Արգելահանե՞լ կոնտակտը';

  @override
  String get blockContactBody =>
      'Դուք այլևս զանգեր կամ հաղորդագրություններ չեք ստանա այս կոնտակտից:';

  @override
  String get unblockContactBody =>
      'Դուք կսկսեք ստանալ զանգեր և հաղորդագրություններ այս կոնտակտից:';

  @override
  String get contactBlocked => 'Կապն արգելափակված է';

  @override
  String get contactUnblocked => 'Կոնտակտն ապաարգելափակված է';

  @override
  String get noPhoneNumbersToBlock =>
      'Հեռախոսահամարներ չկան արգելափակելու համար';

  @override
  String get simSameAsSystem => 'Նույնը, ինչ համակարգը';

  @override
  String get simSameAsSystemSubtitle =>
      'Կարգավորումներում հետևում է կանխադրված SIM քարտին';

  @override
  String get simAskEveryTimeForContact =>
      'Միշտ ցուցադրել SIM քարտի ընտրիչը այս կոնտակտի համար';

  @override
  String get ringtoneSetForContact =>
      'Այս կոնտակտի համար գլոբալ զանգի հնչյուն է սահմանվել';

  @override
  String get ringtoneClearedForContact =>
      'Կոնտակտային զանգը վերականգնվել է լռելյայն';

  @override
  String get ringtoneSilent => 'Լուռ';

  @override
  String failedPickRingtone(String error) {
    return 'Չհաջողվեց ընտրել զանգի հնչյուն՝ $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Չհաջողվեց սահմանել զանգի ձայնը՝ $error';
  }

  @override
  String genericError(String error) {
    return 'Սխալ՝ $error';
  }

  @override
  String get noCallHistoryFound => 'Զանգերի պատմություն չի գտնվել';

  @override
  String get speedDialVoicemail => 'Արագ հավաքում՝ ձայնային փոստ';

  @override
  String shareContactSubject(String name) {
    return 'Կապ՝ $name';
  }

  @override
  String get contactInfo => 'Կոնտակտային տվյալներ';

  @override
  String get dontAskAgainSim => 'Այլևս մի հարցրու';

  @override
  String get simDontAskAgainSubtitle =>
      'Օգտագործեք այս SIM քարտը որպես լռելյայն (փոփոխեք Կարգավորումներում)';

  @override
  String get addContact => 'Ավելացնել կոնտակտ';

  @override
  String get createContact => 'Ստեղծեք կոնտակտ';

  @override
  String get paste => 'Կպցնել';

  @override
  String get clear => 'Պարզ';

  @override
  String get returnToCall => 'Վերադառնալ զանգին';

  @override
  String get numberOfRecordsTitle => 'Գրառումների քանակը';

  @override
  String get recordsPickerSubtitle =>
      'Քանի՞ հաճախակի շփվող գրառում պետք է ցուցադրվի (0 = անջատված)';

  @override
  String get torchInfoTitle => 'Ջահը թարթում է';

  @override
  String get torchInfoBody =>
      'Թարթում է տեսախցիկի ֆլեշը մուտքային, ելքային կամ ընթացիկ զանգերի ժամանակ: Գլիֆի լույսերից անկախ:';

  @override
  String get glyphMapTitle => 'Գլիֆի դասավորությունը';

  @override
  String get glyphMapBody =>
      'Ոչինչ Հեռախոս 1 Glyph LED գոտիներ. Այս ալիքներն օգտագործում են ելքային և զանգի անիմացիաները:';

  @override
  String get answerMethodTitle => 'Պատասխանի մեթոդ';

  @override
  String get glyphOutgoingCallStyleTitle => 'Ելքային զանգի ոճը';

  @override
  String get glyphInCallAnimationTitle => 'Glyph in-call անիմացիա';

  @override
  String get themePickerTitle => 'Թեմա';

  @override
  String get torchIncomingTitle => 'Մուտքային զանգի ջահը';

  @override
  String get torchOutgoingTitle => 'Ելքային զանգի ջահը';

  @override
  String get torchOngoingTitle => 'Շարունակական զանգի ջահը';

  @override
  String get timePeriodTitle => 'Ժամանակահատվածը';

  @override
  String get ok => 'լավ';

  @override
  String get confirmDeleteCall => 'Ջնջե՞լ այս զանգը պատմությունից:';

  @override
  String get confirmDeleteAllCalls => 'Ջնջե՞լ այս համարով բոլոր զանգերը:';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Ուղարկել հաղորդագրություն';

  @override
  String get addToExistingContactAction => 'Ավելացնել կոնտակտում';

  @override
  String get mobileLabel => 'Բջջային';

  @override
  String get callingSimForContactTitle => 'Զանգել SIM քարտ այս կոնտակտի համար';

  @override
  String get contactSettings => 'Կոնտակտային կարգավորումներ';

  @override
  String get setCallingSim => 'Սահմանել զանգի SIM-ը';

  @override
  String get contactRingtone => 'Կոնտակտային զանգ';

  @override
  String get shareContact => 'Կիսվեք կոնտակտով';

  @override
  String get blockNumbers => 'Արգելափակել համարները';

  @override
  String get unblockNumbers => 'Արգելափակել համարները';

  @override
  String get connectedApps => 'Կապակցված հավելվածներ';

  @override
  String get simNotSet => 'Սահմանված չէ';

  @override
  String get ringtoneDefault => 'Կանխադրված';

  @override
  String get customRingtone => 'Պատվերով';

  @override
  String get aboutSection => 'Մոտ';

  @override
  String get aboutFeedbackSection => 'Մասին և կարծիքը';

  @override
  String get aboutDescription =>
      'Nothing Dialer-ը բաց կոդով է: Եթե ​​դուք ծրագրավորող եք, կարող եք ուսումնասիրել կոդը և ներդրում կատարել:';

  @override
  String get aboutViewSource => 'Դիտել GitHub-ում';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Չհաջողվեց բացել հղումը';

  @override
  String get reviewSection => 'Վերանայում';

  @override
  String get reviewDescription =>
      'Վայելո՞ւմ եք Nothing Dialer-ը: Ձեր վարկանիշը Google Play-ում օգնում է ուրիշներին գտնել հավելվածը:';

  @override
  String get reviewRateOnPlay => 'Գնահատեք Google Play-ում';

  @override
  String get reviewRateOnPlaySubtitle => 'Բացում է Play Store-ի ցանկը';

  @override
  String get reviewCouldNotOpen => 'Չհաջողվեց բացել Google Play-ը';

  @override
  String get breathSpeed => 'Շնչառության արագություն';

  @override
  String get breathSpeedBlinkHint =>
      'Ստորին = Թարթել, Բարձրագույն = Դանդաղ շունչ';

  @override
  String get speedSliderHint => 'Ստորին = Ավելի արագ, Բարձրագույն = Դանդաղ';

  @override
  String get swatchDefault => 'Կանխադրված';

  @override
  String get customAccentColorPicker => 'Հատուկ շեշտադրման գույն';

  @override
  String get customLightBackgroundPicker => 'Պատվերով թեթև ֆոն';

  @override
  String get customDarkBackgroundPicker => 'Պատվերով մուգ ֆոն';

  @override
  String get customCallBackgroundPicker => 'Հատուկ զանգի ֆոն';

  @override
  String get ongoingCallStyleTitle => 'Շարունակական զանգի ոճը';

  @override
  String get glyphMapUnavailable => 'Գլիֆի քարտեզը անհասանելի է';

  @override
  String get animationDelayRange => 'Անիմացիայի հետաձգում (1-ից 10 վրկ)';

  @override
  String get animationDelayRangeSingle => 'Անիմացիայի հետաձգում (0,1 - 10 վրկ)';

  @override
  String get inCallMute => 'Խլացնել';

  @override
  String get inCallKeypad => 'Ստեղնաշար';

  @override
  String get inCallSpeaker => 'խոսնակ';

  @override
  String get inCallMore => 'Ավելին';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Հեռախոս';

  @override
  String get inCallAddCall => 'Ավելացնել զանգ';

  @override
  String get inCallChangeSim => 'Փոխել SIM քարտը';

  @override
  String get inCallDecline => 'Անկում';

  @override
  String get inCallAnswer => 'Պատասխանել';

  @override
  String get inCallMessage => 'Հաղորդագրություն';

  @override
  String get inCallCalling => 'Զանգում…';

  @override
  String get inCallIncoming => 'Մուտքային զանգ';

  @override
  String get inCallSelectSim => 'Ընտրեք SIM…';

  @override
  String get inCallSwitchingSim => 'SIM-ի փոխարկում…';

  @override
  String get inCallCallEnded => 'Զանգն ավարտվեց';

  @override
  String inCallCallingVia(String sim) {
    return 'Զանգահարել $sim համարով';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Զանգահարել <b>$sim</b> համարով';
  }

  @override
  String get inCallChooseSim => 'Ընտրեք SIM քարտ այս զանգի համար';

  @override
  String get inCallDragAnswerDecline =>
      'Քաշեք աջ՝ պատասխանելու համար · Քաշեք ձախ՝ մերժելու համար';

  @override
  String inCallMobileNumber(String number) {
    return 'Բջջային $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (ներկայիս)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Զանգահարեք <b>$sim</b>-ից';
  }

  @override
  String get inCallCallFrom => 'Զանգահարեք';

  @override
  String get inCallUnknown => 'Անհայտ';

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
  String get selectContactRingtone => 'Ընտրեք կոնտակտային զանգ';

  @override
  String get speakToSearchPrompt => 'Խոսեք որոնման համար';

  @override
  String get phonePermissionRequired => 'Պահանջվում է հեռախոսի թույլտվություն';

  @override
  String callFailed(String error) {
    return 'Զանգը ձախողվեց. $error';
  }

  @override
  String get callPermissionDenied => 'Զանգի թույլտվությունը մերժվել է';

  @override
  String get alreadyDefaultDialer => 'Արդեն սահմանված է որպես լռելյայն հավաքող';

  @override
  String get resetCustomization => 'Վերականգնել հարմարեցումը';

  @override
  String get resetCustomizationSubtitle =>
      'Վերականգնել ընտրված կարգավորումները լռելյայն';

  @override
  String get resetCustomizationInfoTitle => 'Ինչը վերականգնվում է';

  @override
  String get resetCustomizationInfoBody =>
      'Սրանք վերադառնում են իրենց լռելյայններին՝\n\n• Լեզուն (սարքի լռելյայն)\n• Թեմայի, ֆոնի, շեշտադրման և զանգերի ֆոնի գույները\n• Տառատեսակներ և հավելվածի պատկերակ\n• SIM կրծքանշանի գույներն ու ոճերը\n• Պատասխանելու եղանակը\n• Լապտերը թարթում են զանգերի ժամանակ\n• Գլիֆային զանգեր և զանգերի ժամանակի հաշվառում (\nև հաճախակի կոնտակտային ժամանակաշրջան\n) Չի փոխվել. լռելյայն SIM, արգելափակված համարներ, վերջինների որոնում և ընտրյալներ:';

  @override
  String get resetCustomizationConfirmTitle => 'Վերակայե՞լ անհատականացումը:';

  @override
  String get resetCustomizationConfirmBody =>
      'Ընտրված կարգավորումները կվերադառնան իրենց լռելյայն: Կանխադրված SIM-ը, արգելափակված համարները, վերջին տվյալները և ընտրյալները մնում են այնպես, ինչպես կան:';

  @override
  String get resetCustomizationDone =>
      'Կարգավորումները վերականգնվել են լռելյայն';

  @override
  String get defaultDialerTitle => 'ՍԱՀՄԱՆԵԼ\nՈՐՊԵՍ ՀԻՄՆԱԿԱՆ';

  @override
  String get defaultDialerBody =>
      'Nothing Dialer-ն օգտագործելու համար այն պետք է սահմանվի որպես ձեր հիմնական հեռախոսային հավելված։ Սա թույլ է տալիս կառավարել զանգերը, դիտել պատմությունը և օգտագործել Glyph անիմացիաները։';

  @override
  String get defaultDialerButton => 'ՍԱՀՄԱՆԵԼ ՈՐՊԵՍ ՀԻՄՆԱԿԱՆ';

  @override
  String get appIconPickerTitle => 'Հավելվածի պատկերակ';

  @override
  String get iconUpdatedApplied =>
      'Պատկերակը թարմացվել է։ Գլխավոր էկրանը կարող է մի պահ պահանջել թարմացման համար։';

  @override
  String get iconUpdatedSaved =>
      'Ընտրությունը պահպանվել է։ Գլխավոր էկրանի պատկերակը թարմացվում է թողարկման տարբերակներում։';

  @override
  String get contactAvatarStyleNormal => 'Սովորական';

  @override
  String get contactAvatarStyleNothing => 'Nothing ոճ';

  @override
  String contactsCount(int count) {
    return '$count կոնտակտ';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count զանգ ընտրված ժամանակահատվածում';
  }

  @override
  String get notifChannelOngoingCalls => 'Ընթացիկ զանգեր';

  @override
  String get notifChannelIncomingCalls => 'Մուտքային զանգեր';

  @override
  String get notifChannelMissedCalls => 'Բաց թողնված զանգեր';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Մուտքային զանգ $number-ից';
  }

  @override
  String get notifTapToReturn => 'Հպեք՝ զանգին վերադառնալու համար';

  @override
  String get inCallUnmute => 'Միացնել ձայնը';

  @override
  String get inCallEnd => 'Ավարտել';

  @override
  String get missedCallSingle => 'Բաց թողնված զանգ';

  @override
  String missedCallCount(int count) {
    return '$count բաց թողնված զանգ';
  }

  @override
  String get missedCallBack => 'Հետ զանգել';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Տրամադրեք հեռախոսի թույլտվություն՝ հետ զանգելու համար';

  @override
  String get nativeCannotPlaceCall => 'Հնարավոր չէ զանգ կատարել';

  @override
  String get nativeCallFailedGeneric => 'Զանգը ձախողվեց';

  @override
  String get quickReplyInClass => 'Դասի եմ';

  @override
  String get quickReplyCallBack => 'Ես ձեզ հետ կզանգեմ։';

  @override
  String get quickReplyCallLater => 'Ես ձեզ ավելի ուշ կզանգեմ։';

  @override
  String get quickReplyInBus => 'Ավտոբուսում եմ';

  @override
  String get quickReplyWriteOwn => 'Գրեք ձեր սեփականը...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Այս սարքում խոսքի ճանաչիչ տեղադրված չէ։ Տեղադրեք Google հավելվածը կամ միացրեք Device Speech Services-ը։';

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
