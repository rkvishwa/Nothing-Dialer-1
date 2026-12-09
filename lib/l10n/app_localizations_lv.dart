// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get appTitle => 'Nothing Dialer';

  @override
  String get settings => 'Iestatījumi';

  @override
  String get settingsSearchHint => 'Meklēšanas iestatījumi';

  @override
  String get settingsSearchNoResults => 'Iestatījumi nav atrasti';

  @override
  String get general => 'Ģenerālis';

  @override
  String get appearanceSection => 'Izskats';

  @override
  String get inCallScreenSection => 'Sarunas ekrāns';

  @override
  String get simAndCallsSection => 'SIM un zvani';

  @override
  String get callListsSection => 'Zvanu saraksti';

  @override
  String get contactsAndRecentsSection => 'Kontaktpersonas un jaunākās ziņas';

  @override
  String get glyphCallingSection => 'Glifs - zvanīšana';

  @override
  String get glyphOngoingSection => 'Glifs - zvana laikā';

  @override
  String get torchIncomingGroup => 'Ienākošie';

  @override
  String get torchOutgoingGroup => 'Izejošais';

  @override
  String get torchDuringCallGroup => 'Sarunas laikā';

  @override
  String get theme => 'Tēma';

  @override
  String get themeSystemDefault => 'Sistēmas noklusējums';

  @override
  String get themeLight => 'Gaisma';

  @override
  String get themeDark => 'Tumšs';

  @override
  String get themeFollowSystem => 'Sekojiet sistēmas iestatījumiem';

  @override
  String get themeAlwaysLight => 'Vienmēr izmantojiet gaišu tēmu';

  @override
  String get themeAlwaysDark => 'Vienmēr izmantojiet tumšo motīvu';

  @override
  String get language => 'Valoda';

  @override
  String get languageDeviceDefault => 'Ierīces noklusējums';

  @override
  String get languagePickerTitle => 'Valoda';

  @override
  String get languageSearchHint => 'Meklēt valodas';

  @override
  String get font => 'Fonts';

  @override
  String get fontSystem => 'Sistēmas noklusējums';

  @override
  String get fontNdot => 'Nekas (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Daži fonti neietver visas rakstības sistēmas. Lejupielādējiet šo pakotni, lai visas valodas tiktu rādītas pareizi.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Šie fonti jau ir lejupielādēti šajā ierīcē.';

  @override
  String get fontNotoDownload => 'Daudzvalodu fonti';

  @override
  String get fontNotoDownloading => 'Lejupielādē…';

  @override
  String get fontNotoReady => 'Lejupielādēts';

  @override
  String get fontNotoDownloadFailed =>
      'Fonta lejupielāde neizdevās. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String get fontNotoUseAfterDownload =>
      'Lejupielādējiet daudzvalodu fontus pilnam valodu atbalstam';

  @override
  String get fontPickerTitle => 'Fonts';

  @override
  String get fontPreviewSample => 'Nothing Dialer';

  @override
  String get fontAppWide => 'Lietotnes fonts';

  @override
  String get fontApplyTo => 'Pieteikties uz';

  @override
  String get fontApplyEntireApp => 'Visa lietotne';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Tas pats fonts visur, tostarp zvana laikā';

  @override
  String get fontApplyTitlesOnly => 'Virsraksti un galvenes';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Tikai lieli nosaukumi un sadaļu galvenes';

  @override
  String get fontApplyCustomize => 'Pielāgot';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Izvēlieties fontu katram ekrānam un teksta veidam';

  @override
  String get fontCustomizeSection => 'Pielāgot pēc ekrāna';

  @override
  String get fontCustomizeScreenHint =>
      'Izvēlieties fontu katram teksta stilam. Nemainītos stilos tiek izmantots iepriekš minētais lietotnes fonts.';

  @override
  String get fontResetScreen => 'Atiestatīt';

  @override
  String get fontUsesAppDefault => 'Tāds pats kā lietotnes fonts';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count pielāgotie stili';
  }

  @override
  String get fontCustomizeGroupCalls => 'Zvani un cilvēki';

  @override
  String get fontCustomizeGroupDialer => 'Numura sastādītājs';

  @override
  String get fontCustomizeGroupApp => 'Lietotne un sistēma';

  @override
  String get fontCustomizeEditScreens => 'Rediģēt katra ekrāna fontus';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Pieskarieties ekrānam un pēc tam pielāgojiet teksta stilus';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count ekrāni pielāgoti';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fonts $role';
  }

  @override
  String get fontChipSystem => 'Sistēma';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serifs';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Lapas nosaukums';

  @override
  String get fontRoleSectionHeader => 'Sadaļas galvene';

  @override
  String get fontRolePrimary => 'Primārais teksts';

  @override
  String get fontRoleSecondary => 'Sekundārais teksts';

  @override
  String get fontRoleButton => 'Pogas';

  @override
  String get fontRoleDialKey => 'Numura sastādīšanas tastatūras taustiņi';

  @override
  String get fontSurfaceRecents => 'Nesen';

  @override
  String get fontSurfaceContacts => 'Kontakti';

  @override
  String get fontSurfaceSettings => 'Iestatījumi';

  @override
  String get fontSurfaceDialpad => 'Numura sastādīšanas tastatūra';

  @override
  String get fontSurfaceShell => 'Navigācija';

  @override
  String get fontSurfaceDefaultDialer =>
      'Noklusējuma numura sastādītāja uzvedne';

  @override
  String get fontSurfaceFavourites => 'Izlase';

  @override
  String get fontSurfaceBlocked => 'Bloķēti numuri';

  @override
  String get fontSurfaceContactDetail => 'Kontaktinformācija';

  @override
  String get fontSurfaceCallHistory => 'Zvanu vēsture';

  @override
  String get fontSurfaceSheets => 'Loksnes un savācēji';

  @override
  String get fontSurfaceInCall => 'Sarunas ekrāns';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - visa lietotne';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - tikai nosaukumi';
  }

  @override
  String get fontSubtitleCustomize => 'Pielāgots katram ekrānam';

  @override
  String get fontTextSizeSection => 'Teksta lielums';

  @override
  String get fontTextSizeTitle => 'Nosaukumi';

  @override
  String get fontTextSizeSubtitle => 'Subtitri';

  @override
  String get fontTextSizeContent => 'Pamatteksts';

  @override
  String get fontTextSizeHint =>
      'Pašreizējais izmērs ir vidū. Pēc vajadzības pabīdiet mazāku vai lielāku.';

  @override
  String get fontTextSizeDefault => 'Noklusējums';

  @override
  String get fontTextSizeCustom => 'Pielāgoti izmēri';

  @override
  String get fontTextSizeReset => 'Atiestatīt uz noklusējuma vērtību';

  @override
  String get fontTextSizePreviewLabel => 'Priekšskatījums';

  @override
  String get background => 'Fons';

  @override
  String get accent => 'Akcents';

  @override
  String get lightBackground => 'Gaišs fons';

  @override
  String get lightAccent => 'Viegls akcents';

  @override
  String get darkBackground => 'Tumšs fons';

  @override
  String get darkAccent => 'Tumšs akcents';

  @override
  String get callBackground => 'Zvana fons';

  @override
  String get contactPhotos => 'Kontaktpersonu fotogrāfijas';

  @override
  String get contactPhotoDisplayMode => 'Displeja režīms';

  @override
  String get contactPhotoModeOff => 'Izslēgts';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Rādīt tikai iniciāļus, bez kontaktpersonu fotoattēliem';

  @override
  String get contactPhotoModeAvatar => 'Iemiesojums';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Rādīt fotoattēlus, kas apgriezti pēc formas sarakstos un zvanos';

  @override
  String get contactPhotoModeFullscreen => 'Pilnekrāna režīms';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Izmantojiet kontaktpersonas fotoattēlu kā fonu detaļās un zvana ekrānos';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Fona pozīcija';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Pilnekrāns';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Fotoattēls aizpilda visu ekrānu aiz satura';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Augšējā daļa';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Fotoattēls augšējā pusē, mazāks mērogs, labāk redzama seja';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Vidū';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Fotoattēls vertikāli centrēts ekrānā';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Apakšējā daļa';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Fotoattēls ekrāna apakšējā pusē';

  @override
  String get contactAvatarShape => 'Avatara forma';

  @override
  String get contactAvatarShapeSubtitle =>
      'Forma, ko izmanto iemiesojumiem kontaktos, izlasē un zvana ekrānā';

  @override
  String get contactAvatarShapeCircle => 'Aplis';

  @override
  String get contactAvatarShapeRoundedSquare => 'Noapaļots kvadrāts';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Dimants';

  @override
  String get contactAvatarShapeHexagon => 'Sešstūris';

  @override
  String get contactAvatarShapeOctagon => 'Astoņstūris';

  @override
  String get contactAvatarShapeStar => 'Zvaigzne';

  @override
  String get contactAvatarShapeShield => 'Vairogs';

  @override
  String get contactAvatarShapePentagon => 'Pentagons';

  @override
  String get recentsContactPhotosSection => 'Nesen';

  @override
  String get recentsShowContactPhotos => 'Rādīt fotoattēlus sadaļā Nesenie';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Parādiet kontaktpersonu fotoattēlus ekrānā Pēdējie. Pēc noklusējuma izslēgts.';

  @override
  String get recentsAvatarShape => 'Nesenā iemiesojuma forma';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma tiek izmantota tikai iemiesojumiem ekrānā Nesenie';

  @override
  String get contactAvatarSize => 'Kontaktpersonas profila attēla izmērs';

  @override
  String get contactAvatarSizeSubtitle =>
      'Avataru izmērs kontaktpersonās, izlasē un kontaktpersonas informācijā';

  @override
  String get recentsAvatarSize => 'Nesen izmantoto avataru izmērs';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Avataru izmērs sarakstā \"Nesen izmantotie\"';

  @override
  String get openDialpadOnLaunch =>
      'Atvērt numura sastādīšanas paneli, palaižot lietotni';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Atverot lietotni, rādīt numura sastādīšanas tastatūru';

  @override
  String get dialpadDeleteButton => 'Dzēšanas poga';

  @override
  String get dialpadDeleteColorDefault => 'Motīva krāsa';

  @override
  String get dialpadDeleteSize => 'Izmērs';

  @override
  String get customDialpadDeletePicker => 'Dzēšanas pogas krāsa';

  @override
  String get contactPhotoPreviewContacts => 'Kontakti';

  @override
  String get contactPhotoPreviewRecents => 'Nesen';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotogrāfijas, kas parādītas kontaktos un Nesenie';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotoattēli tikai kontaktos - Nesenie parāda iniciāļus';

  @override
  String get contactPhotoPickFromGallery => 'Izvēlieties no galerijas';

  @override
  String get contactPhotoRemove => 'Noņemt fotoattēlu';

  @override
  String get contactPhotoUpdated => 'Kontaktpersonas fotoattēls ir atjaunināts';

  @override
  String get contactPhotoRemoved => 'Kontaktpersonas fotoattēls ir noņemts';

  @override
  String get contactPhotoPickError =>
      'Nevarēja atjaunināt kontaktpersonas fotoattēlu';

  @override
  String get contactPhotoCropTitle => 'Apgriezt fotoattēlu';

  @override
  String get contactPhotoCropDone => 'Gatavs';

  @override
  String get contactPhotoCropCancel => 'Atcelt';

  @override
  String get appIcon => 'Lietotnes ikona';

  @override
  String get answerMethod => 'Atbildes metode';

  @override
  String get answerSlide => 'Slidiniet, lai atbildētu';

  @override
  String get answerSlideSubtitle =>
      'Velciet pa kreisi/pa labi pa joslu, piemēram, Google Phone';

  @override
  String get answerButton => 'Pieskarieties pogai';

  @override
  String get answerButtonSubtitle =>
      'Pieskarieties atbildes vai noraidīšanas pogām';

  @override
  String get answerHuawei => 'Huawei stilā';

  @override
  String get answerHuaweiSubtitle =>
      'Lai atbildētu, velciet apli uz zaļo tālruni';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - velciet uz zaļu/sarkanu';

  @override
  String get answerWithVolumeKey => 'Atbildes taustiņš';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Skaļuma taustiņi atbild uz ienākošo zvanu';

  @override
  String get endCallWithPowerKey => 'Zvana beigšanas taustiņš';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Barošanas poga noraida ienākošo zvanu vai beidz pašreizējo zvanu';

  @override
  String get calling => 'Zvana';

  @override
  String get callDisplay => 'Zvanu displejs';

  @override
  String get callDisplaySubtitleDefault => 'Parādiet vārdu un numuru';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nosaukums tikai ienākošos';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Vārds tikai izejot';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Vārds tikai zvana laikā';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM paslēpta ienākošajam';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing =>
      'SIM karte ir paslēpta izejošajos ziņojumos';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'Sarunas laikā paslēpta SIM karte';

  @override
  String get incomingUi => 'Ienākošais zvans';

  @override
  String get incomingUiSubtitleDefault =>
      'Pilnekrāns bloķētā un atbloķētā stāvoklī';

  @override
  String get incomingUiSheetTitle => 'Ienākošais zvans';

  @override
  String get incomingUiWhenLocked => 'Kad tālrunis ir bloķēts';

  @override
  String get incomingUiWhenUnlocked => 'Sākuma ekrānā vai citās lietotnēs';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Kamēr esat lietotnē Nothing Dialer, ienākošie zvani izmanto lietotnes kartīti. Sākuma ekrānā vai citās lietotnēs tiek izmantots sistēmas uznirstošais logs.';

  @override
  String get incomingUiStyleFullscreen => 'Pilnekrāns';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Atbildiet virs bloķēšanas ekrāna vai pašreizējās lietotnes';

  @override
  String get incomingUiStylePopup => 'Uznirstošais logs';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Augšējā kartīte ar atbildēšanu un noraidīšanu';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Pilnekrāns bloķēšanas ekrānā';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android ir jāatļauj pilnekrāna paziņojumi lietotnei Nothing Dialer, pretējā gadījumā zvani neaizsegs bloķēšanas ekrānu.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Atļaut iestatījumos';

  @override
  String get callDisplaySheetTitle => 'Zvanu displejs';

  @override
  String get callDisplayHideNumberSection => 'Slēpt numuru';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Tikai saglabātajiem kontaktiem. Nezināmi numuri joprojām parāda numuru.';

  @override
  String get callDisplayHideSimSection => 'Slēpt zvanīšanas SIM karti';

  @override
  String get callDisplayHideNumberIncoming => 'Ienākošie zvani';

  @override
  String get callDisplayHideNumberOutgoing => 'Izejošie zvani';

  @override
  String get callDisplayHideNumberInCall => 'Sarunas laikā';

  @override
  String get callDisplayHideSimIncoming => 'Ienākošie zvani';

  @override
  String get callDisplayHideSimOutgoing => 'Izejošie zvani';

  @override
  String get callDisplayHideSimInCall => 'Sarunas laikā';

  @override
  String get defaultSim => 'Noklusējuma SIM';

  @override
  String get simIconColor => 'SIM ikonas krāsas';

  @override
  String simIconColorFor(String label) {
    return '$label ikonas krāsa';
  }

  @override
  String get simIconColorSubtitle => 'Emblēma zvanu vēsturē';

  @override
  String get simIconColorDefault => 'Motīva noklusējuma';

  @override
  String get simIconStyleOutline => 'Kontūra';

  @override
  String get simIconStyleFill => 'Aizpildiet';

  @override
  String get simIconStyleSection => 'Stils';

  @override
  String get simIconBadgeColor => 'Krāsa';

  @override
  String get customSimIconColorPicker => 'Pielāgota SIM ikonas krāsa';

  @override
  String get askEveryTime => 'Jautājiet katru reizi';

  @override
  String get askEveryTimeSubtitle => 'Rādīt SIM atlasītāju pirms katra zvana';

  @override
  String simSlot(int slot) {
    return 'SIM karte $slot';
  }

  @override
  String get noSimCardsFound => 'Nav atrasta neviena SIM karte';

  @override
  String couldNotLoadSims(String error) {
    return 'Nevarēja ielādēt SIM kartes: $error';
  }

  @override
  String get allFavourites => 'Visi favorīti';

  @override
  String get allFavouritesSubtitle =>
      'Pārkārtot, noņemt un pievienot no kontaktpersonām';

  @override
  String get blockedNumbers => 'Bloķēti numuri';

  @override
  String get blockedNumbersSubtitle => 'Skatiet un atbloķējiet numurus';

  @override
  String get soundsAndVibration => 'Skaņas un vibrācijas';

  @override
  String get soundsAndVibrationSubtitle =>
      'Zvana signāls, vibrācija, numura sastādīšanas tastatūras toņi';

  @override
  String couldNotOpenSettings(String error) {
    return 'Nevarēja atvērt iestatījumus: $error';
  }

  @override
  String get frequentlyContacted => 'Bieži sazināties';

  @override
  String get numberOfRecords => 'Ierakstu skaits';

  @override
  String get timePeriod => 'Laika periods';

  @override
  String get periodLast24Hours => 'Pēdējās 24 stundas';

  @override
  String get periodLast24HoursSubtitle => 'Zvani no pagājušās dienas';

  @override
  String get periodLast7Days => 'Pēdējās 7 dienas';

  @override
  String get periodLast7DaysSubtitle => 'Zvani no pagājušās nedēļas';

  @override
  String get periodLast30Days => 'Pēdējās 30 dienas';

  @override
  String get periodLast30DaysSubtitle => 'Zvani no pagājušā mēneša';

  @override
  String get periodLast12Months => 'Pēdējie 12 mēneši';

  @override
  String get periodLast12MonthsSubtitle => 'Zvani no pagājušā gada';

  @override
  String get periodAllTime => 'Visu laiku';

  @override
  String get periodAllTimeSubtitle => 'Visa zvanu vēsture';

  @override
  String get frequentMaxOff => 'Izslēgts';

  @override
  String frequentMaxCount(int count) {
    return '$count kontaktpersonas';
  }

  @override
  String get torchBlink => 'Lāpas mirgošana';

  @override
  String get torchIncomingCall => 'Ienākošā zvana lāpa';

  @override
  String get torchOutgoingCall => 'Izejošo zvanu lāpa';

  @override
  String get torchOngoingCall => 'Notiekošā zvana lāpa';

  @override
  String get torchIncomingInterval => 'Ienākošā mirgošanas intervāls';

  @override
  String get torchOutgoingInterval => 'Izejošā mirkšķināšanas intervāls';

  @override
  String get torchOngoingInterval => 'Notiek mirkšķināšanas intervāls';

  @override
  String get torchOff => 'Izslēgts';

  @override
  String get torchOffIncomingSubtitle => 'Zvana laikā nav lāpas';

  @override
  String get torchOffOutgoingSubtitle => 'Zvanīšanas laikā nav lāpas';

  @override
  String get torchOffOngoingSubtitle => 'Aktīvās sarunas laikā nav lāpas';

  @override
  String get torchFixedInterval => 'Fiksēts intervāls';

  @override
  String get torchFixedIntervalSubtitle => 'Mirkšķiniet ar iestatīto ātrumu';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds mirgo';
  }

  @override
  String get flashlightUnavailable => 'Lukturis nav pieejams šajā ierīcē';

  @override
  String get glyphLights => 'Glifu gaismas';

  @override
  String get glyphCallingAnimation => 'Glifu izsaukšanas animācija';

  @override
  String get glyphOngoingAnimation => 'Glyph notiekošā zvana animācija';

  @override
  String get glyphNone => 'Nav';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Izejošajiem zvaniem atspējot Glyph gaismas';

  @override
  String get glyphNoneInCallSubtitle =>
      'Aktīvas sarunas laikā atspējojiet Glyph gaismas';

  @override
  String get glyphBreathProgress => 'Elpa un progress';

  @override
  String get glyphBreathProgressSubtitle =>
      'Gaismas elpo, kamēr rinda piepildās pēc 65 sekundēm';

  @override
  String get glyphAccumulate => 'Uzkrāties';

  @override
  String get glyphAccumulateSubtitle =>
      'Animācijas uzkrāšanās uz gaismām C1-C4';

  @override
  String get glyphSingle => 'Vientuļa';

  @override
  String get glyphSingleSubtitle => 'Viena gaisma, kas pārvietojas pāri C1-C4';

  @override
  String get glyphBreath => 'Elpa';

  @override
  String get glyphBreathSubtitle => 'Izvēlieties gaismas un ātrumu';

  @override
  String get glyphSteady => 'Stabils';

  @override
  String get glyphSteadySubtitle => 'Izvēlētās gaismas paliek ieslēgtas';

  @override
  String get breathSettings => 'Elpošanas iestatījumi';

  @override
  String get activeLights => 'Aktīvās gaismas';

  @override
  String lightsCount(int count) {
    return '$count gaismas';
  }

  @override
  String get speedSettings => 'Ātruma iestatījumi';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms aizkave';
  }

  @override
  String get durationAndSpeed => 'Ilgums un ātrums';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s ilgums, ${interval}ms intervāls';
  }

  @override
  String get cancel => 'Atcelt';

  @override
  String get done => 'Gatavs';

  @override
  String get save => 'Saglabāt';

  @override
  String get block => 'Bloķēt';

  @override
  String get delete => 'Dzēst';

  @override
  String get recents => 'Nesen';

  @override
  String get contacts => 'Kontakti';

  @override
  String get hideFavouritesOnRecents => 'Paslēpt izlasi vietnē Nesenie';

  @override
  String get showFavouritesOnRecents => 'Rādīt izlasi vietnē Nesenie';

  @override
  String get ongoingCall => 'Notiek zvans';

  @override
  String get setAsDefaultTitle => 'IESTATĪT KĀ\nNOKLUSĒJUMS';

  @override
  String get setAsDefaultBody =>
      'Lai izmantotu Nothing Dialer, tā ir jāiestata kā noklusējuma tālruņa lietotne. Tas ļauj pārvaldīt zvanus, skatīt vēsturi un izmantot Glyph animācijas.';

  @override
  String get setAsDefaultButton => 'IESTATĪT KĀ NOKLUSĒJUMU';

  @override
  String get nothingDialerBrand => 'NEKAS zvanītājprogramma 1';

  @override
  String get favourites => 'Izlase';

  @override
  String get addFavourite => 'Pievienot izlasi';

  @override
  String get favouritesDrawerHint =>
      'Izmantojiet izvēlni, lai pievienotu kontaktpersonas. Pieskarieties ārpus atvilktnes vai velciet to aizvērtu. Atzīmējiet kontaktpersonu ar zvaigznīti tās detaļās vai turiet nospiestu zvanu sadaļā Nesenie.';

  @override
  String get menu => 'Izvēlne';

  @override
  String get noFavouritesYet =>
      'Izlases vēl nav.\nAtveriet izvēlni, lai to pievienotu, vai ar zvaigznīti kontaktpersonu.';

  @override
  String get contactsPermissionNeeded => 'Nepieciešama kontaktpersonu atļauja';

  @override
  String get chooseContact => 'Izvēlieties kontaktpersonu';

  @override
  String get noPhone => 'Nav tālruņa';

  @override
  String get pickNumber => 'Izvēlieties numuru';

  @override
  String get contactHasNoPhone => 'Šai kontaktpersonai nav tālruņa numura';

  @override
  String get blockNumber => 'Bloķēt numuru';

  @override
  String get enterPhoneNumber => 'Ievadiet tālruņa numuru';

  @override
  String unblockedDisplay(String display) {
    return 'Atbloķēts $display';
  }

  @override
  String get couldNotUnblockNumber => 'Nevarēja atbloķēt numuru';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloķēts • $matched atbilst';
  }

  @override
  String get contactsPermissionMissing =>
      'Trūkst kontaktpersonu atļaujas. Pieskarieties, lai labotu.';

  @override
  String get noBlockedNumbers => 'Nav bloķētu numuru';

  @override
  String get unknownContact => 'Nezināma kontaktpersona';

  @override
  String get unblock => 'Atbloķēt';

  @override
  String get permissionNeeded => 'Nepieciešama atļauja';

  @override
  String get grantPhonePermission =>
      'Piešķiriet tālruņa atļauju skatīt zvanu vēsturi.';

  @override
  String get grantContactsPermission =>
      'Piešķiriet kontaktpersonām atļauju skatīt jūsu adrešu grāmatu.';

  @override
  String get openSettings => 'Atveriet iestatījumus';

  @override
  String get tryAgain => 'Mēģiniet vēlreiz';

  @override
  String get couldNotLoadContacts => 'Nevarēja ielādēt kontaktpersonas';

  @override
  String get contactsLoadError => 'Lasot jūsu adrešu grāmatu, radās kļūda.';

  @override
  String get noContactsFound => 'Netika atrasta neviena kontaktpersona';

  @override
  String get contactsEmptySubtitle =>
      'Šeit tiks parādītas kontaktpersonas no jūsu ierīces.';

  @override
  String get searchContacts => 'Meklēt kontaktpersonas…';

  @override
  String get searchRecentCalls => 'Meklēt pēdējos zvanus';

  @override
  String get fromContacts => 'No kontaktiem';

  @override
  String get recentsSearchSection => 'Nesenā meklēšana';

  @override
  String get recentsSearchShowContacts => 'Rādīt kontaktpersonas meklēšanā';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Meklējot jaunākos, zem zvanu vēstures rezultātiem rādiet arī atbilstošas ​​personas no jūsu adrešu grāmatas.';

  @override
  String get showMailSyncedContacts => 'Rādīt ar pastu sinhronizētos kontaktus';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Iekļaut personas, kas pievienotas no e-pasta bez tālruņa numura.';

  @override
  String get voiceSearch => 'Balss meklēšana';

  @override
  String get createNewContact => 'Izveidot jaunu kontaktu';

  @override
  String callError(String error) {
    return 'Zvana kļūda: $error';
  }

  @override
  String get noRecentCalls => 'Nav pēdējo zvanu';

  @override
  String get callHistoryEmpty => 'Šeit tiks parādīta jūsu zvanu vēsture.';

  @override
  String get loadMore => 'Ielādēt vairāk';

  @override
  String get frequentlyContactedHeader => 'Bieži sazinājās';

  @override
  String get recentHistory => 'Jaunākā vēsture';

  @override
  String get noFavouritesRecentsHint =>
      'Izlases vēl nav. Ar zvaigznīti kontaktpersonu, turiet nospiestu zvanu vai izmantojiet cilni Izlase.';

  @override
  String get copyNumber => 'Kopēt numuru';

  @override
  String get editNumberBeforeCall => 'Rediģējiet numuru pirms zvanīšanas';

  @override
  String get removeFromFavourites => 'Noņemt no izlases';

  @override
  String get addToFavourites => 'Pievienot izlasei';

  @override
  String get blockNumberQuestion => 'Bloķēt numuru?';

  @override
  String blockNumberConfirm(String number) {
    return 'Jūs vairs nesaņemsit zvanus vai īsziņas no $number.';
  }

  @override
  String get blocked => 'Bloķēts';

  @override
  String get couldNotBlock => 'Nevarēja bloķēt';

  @override
  String get contactNotOnDevice => 'Kontaktpersona nav saglabāta šajā ierīcē';

  @override
  String get unblocked => 'Atbloķēts';

  @override
  String get numberCopied => 'Numurs nokopēts';

  @override
  String get showLess => 'Rādīt mazāk';

  @override
  String get showAllTimes => 'Rādīt visu laiku';

  @override
  String mostRecent(String time) {
    return 'Jaunākais · $time';
  }

  @override
  String get videoCall => 'Videozvans';

  @override
  String get couldNotPlaceVideoCall => 'Nevarēja veikt videozvanu';

  @override
  String get message => 'Ziņa';

  @override
  String get couldNotOpenMessaging =>
      'Nevarēja atvērt ziņojumapmaiņas lietotni';

  @override
  String get history => 'Vēsture';

  @override
  String get viewContact => 'Skatīt kontaktpersonu';

  @override
  String get addToContact => 'Pievienot kontaktam';

  @override
  String get callTypeMissed => 'Nokavēts';

  @override
  String get callTypeRejected => 'Noraidīts';

  @override
  String get callTypeIncoming => 'Ienākošie';

  @override
  String get callTypeOutgoing => 'Izejošais';

  @override
  String get today => 'Šodien';

  @override
  String get yesterday => 'vakar';

  @override
  String get justNow => 'Tikai tagad';

  @override
  String minutesAgo(int count) {
    return 'pirms $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'pirms $count h';
  }

  @override
  String get filterAll => 'Visi';

  @override
  String get filterMissed => 'Nokavēts';

  @override
  String get filterContacts => 'Kontakti';

  @override
  String get filterNonContacts => 'Bezkontakti';

  @override
  String get iconUpdated =>
      'Ikona atjaunināta. Sākuma ekrāna atsvaidzināšana var aizņemt kādu brīdi.';

  @override
  String get iconSavedRelease =>
      'Izvēle saglabāta. Sākuma ekrāna ikona tiek atjaunināta izlaiduma versijās.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Nevarēja mainīt ikonu: $error';
  }

  @override
  String get launcherClassicBlack => 'Klasisks (melns)';

  @override
  String get launcherLight => 'Gaisma';

  @override
  String get launcherNothingRed => 'Nekas sarkans';

  @override
  String get launcherNothingBlue => 'Nothing zils';

  @override
  String get launcherNothingGreen => 'Nothing zaļš';

  @override
  String get launcherSolidGreen => 'Viendabīgi zaļš';

  @override
  String get launcherSolidBlue => 'Viendabīgi zils';

  @override
  String get launcherDarkGrey => 'Tumši pelēks';

  @override
  String get launcherCream => 'Krēms';

  @override
  String get launcherRetroPhone => 'Retro tālrunis';

  @override
  String get launcherRetroPhoneLight => 'Retro tālrunis (gaisma)';

  @override
  String get voiceSearchUnavailable =>
      'Balss meklēšana šajā ierīcē nav pieejama.';

  @override
  String voiceSearchFailed(String error) {
    return 'Balss meklēšana neizdevās: $error';
  }

  @override
  String get customColor => 'Pielāgots';

  @override
  String get selectColor => 'Izvēlieties krāsu';

  @override
  String get reset => 'Atiestatīt';

  @override
  String get simPickerTitle => 'Izvēlieties SIM';

  @override
  String get simChooseForCall => 'Šim zvanam izvēlieties SIM karti';

  @override
  String get defaultSimAsk => 'Jautājiet katru reizi';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM karte $slot';
  }

  @override
  String get contactDetails => 'Kontaktinformācija';

  @override
  String get call => 'Zvaniet';

  @override
  String get share => 'Dalīties';

  @override
  String get favourite => 'Mīļākais';

  @override
  String get unfavourite => 'Neiecienīts';

  @override
  String get blockContact => 'Bloķēt kontaktpersonu';

  @override
  String get unblockContact => 'Atbloķēt kontaktpersonu';

  @override
  String get deleteContact => 'Dzēst kontaktpersonu';

  @override
  String get phone => 'Tālrunis';

  @override
  String get email => 'E-pasts';

  @override
  String get ringtone => 'Zvana signāls';

  @override
  String get defaultRingtone => 'Noklusējums';

  @override
  String get simForContact => 'SIM karte šai kontaktpersonai';

  @override
  String get callHistoryTitle => 'Zvanu vēsture';

  @override
  String get noCallsWithNumber => 'Nav zvanu ar šo numuru';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Glifu animācija';

  @override
  String get inCallGlyphAnimationStyle => 'Glyph animācija zvana laikā';

  @override
  String get recordsOff => 'Izslēgts';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Noklusējuma SIM';

  @override
  String get nothingPhoneOnly => 'Nekas Tikai telefons';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Glyph funkcijām ir nepieciešams Nothing Phone';

  @override
  String get custom => 'Pielāgots';

  @override
  String presetColorHex(String hex) {
    return 'Iepriekš iestatīts · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Pielāgots · $hex';
  }

  @override
  String get oneContact => '1 kontaktpersona';

  @override
  String upToContacts(int count) {
    return 'Līdz $count kontaktpersonām';
  }

  @override
  String get answerButtonTapSubtitle => 'Pieskarieties pogai, lai atbildētu';

  @override
  String get filterCalls => 'Filtrēt zvanus';

  @override
  String get filterTooltip => 'Filtrs';

  @override
  String get settingsTooltip => 'Iestatījumi';

  @override
  String get filterAllSubtitle => 'Viss zvanu žurnāls';

  @override
  String get filterMissedSubtitle => 'Nokavēts un noraidīts';

  @override
  String get filterContactsSubtitle =>
      'Zvani tika saskaņoti ar saglabāto kontaktpersonu';

  @override
  String get filterNonContactsSubtitle => 'Numuri nav jūsu adrešu grāmatā';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Pašreizējais zvans: $detail';
  }

  @override
  String get defaultSimForCalls => 'Noklusējuma SIM karte zvaniem';

  @override
  String get blinkInterval => 'Mirkšķināšanas intervāls';

  @override
  String get close => 'Aizvērt';

  @override
  String get frequentlyContactedInfoBody =>
      'Cilnes Pēdējie augšdaļā tiek rādīti jūsu visbiežāk zvanītie tālruņu numuri, pamatojoties uz to, cik ienākošo, izejošo, neatbildēto vai noraidīto zvanu esat saņēmis ar katru numuru izvēlētajā laika periodā.\n\nIerakstu skaits: iestatiet uz 0, lai to izslēgtu. Izmantojiet 1–20, lai parādītu, cik daudz populārāko kontaktpersonu.\n\nLaika periods ir spēkā tikai tad, ja ir parādīts vismaz viens kontakts.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count gaismas, ${ms}ms ātrums';
  }

  @override
  String get deleteContactQuestion => 'Vai dzēst kontaktpersonu?';

  @override
  String get deleteContactBody =>
      'Šī kontaktpersona tiks neatgriezeniski izdzēsta no jūsu ierīces.';

  @override
  String get blockContactQuestion => 'Vai bloķēt kontaktpersonu?';

  @override
  String get unblockContactQuestion => 'Vai atbloķēt kontaktpersonu?';

  @override
  String get blockContactBody =>
      'Jūs vairs nesaņemsit zvanus vai īsziņas no šīs kontaktpersonas.';

  @override
  String get unblockContactBody =>
      'Jūs sāksit saņemt zvanus un īsziņas no šīs kontaktpersonas.';

  @override
  String get contactBlocked => 'Kontaktpersona ir bloķēta';

  @override
  String get contactUnblocked => 'Kontaktpersona ir atbloķēta';

  @override
  String get noPhoneNumbersToBlock => 'Nav bloķējamo tālruņa numuru';

  @override
  String get simSameAsSystem => 'Tāda pati kā sistēma';

  @override
  String get simSameAsSystemSubtitle =>
      'Iestatījumos ievēro noklusējuma SIM karti';

  @override
  String get simAskEveryTimeForContact =>
      'Vienmēr rādīt šīs kontaktpersonas SIM atlasītāju';

  @override
  String get ringtoneSetForContact =>
      'Šai kontaktpersonai globāli iestatīts zvana signāls';

  @override
  String get ringtoneClearedForContact =>
      'Kontaktpersonas zvana signāls ir atiestatīts uz noklusējuma iestatījumu';

  @override
  String get ringtoneSilent => 'Kluss';

  @override
  String failedPickRingtone(String error) {
    return 'Neizdevās izvēlēties zvana signālu: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Neizdevās iestatīt zvana signālu: $error';
  }

  @override
  String genericError(String error) {
    return 'Kļūda: $error';
  }

  @override
  String get noCallHistoryFound => 'Netika atrasta zvanu vēsture';

  @override
  String get speedDialVoicemail => 'Ātrie zvani: balss pasts';

  @override
  String shareContactSubject(String name) {
    return 'Kontaktpersona: $name';
  }

  @override
  String get contactInfo => 'Kontaktinformācija';

  @override
  String get dontAskAgainSim => 'Nejautājiet vēlreiz';

  @override
  String get simDontAskAgainSubtitle =>
      'Izmantot šo SIM karti kā noklusējumu (mainīt iestatījumu sadaļā)';

  @override
  String get addContact => 'Pievienojiet kontaktpersonu';

  @override
  String get createContact => 'Izveidot kontaktu';

  @override
  String get paste => 'Ielīmēt';

  @override
  String get clear => 'Skaidrs';

  @override
  String get returnToCall => 'Atgriezties uz zvanu';

  @override
  String get numberOfRecordsTitle => 'Ierakstu skaits';

  @override
  String get recordsPickerSubtitle =>
      'Cik bieži sazinātos ierakstus rādīt (0 = izslēgts)';

  @override
  String get torchInfoTitle => 'Lāpas mirgošana';

  @override
  String get torchInfoBody =>
      'Mirgo kameras zibspuldze ienākošo, izejošo vai notiekošo zvanu laikā. Neatkarīgs no Glyph gaismām.';

  @override
  String get glyphMapTitle => 'Glifu izkārtojums';

  @override
  String get glyphMapBody =>
      'Nekas Tālrunis 1 Glyph LED zonas. Šos kanālus izmanto izejošo un zvanu animācijas.';

  @override
  String get answerMethodTitle => 'Atbildes metode';

  @override
  String get glyphOutgoingCallStyleTitle => 'Izejošo zvanu stils';

  @override
  String get glyphInCallAnimationTitle => 'Glifa animācija zvana laikā';

  @override
  String get themePickerTitle => 'Tēma';

  @override
  String get torchIncomingTitle => 'Ienākošā zvana lāpa';

  @override
  String get torchOutgoingTitle => 'Izejošo zvanu lāpa';

  @override
  String get torchOngoingTitle => 'Notiekošā zvana lāpa';

  @override
  String get timePeriodTitle => 'Laika periods';

  @override
  String get ok => 'labi';

  @override
  String get confirmDeleteCall => 'Vai dzēst šo zvanu no vēstures?';

  @override
  String get confirmDeleteAllCalls => 'Vai dzēst visus zvanus ar šo numuru?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Nosūtiet ziņu';

  @override
  String get addToExistingContactAction => 'Pievienot kontaktpersonai';

  @override
  String get mobileLabel => 'Mobilais';

  @override
  String get callingSimForContactTitle => 'Zvana SIM kartei šim kontaktam';

  @override
  String get contactSettings => 'Kontaktpersonu iestatījumi';

  @override
  String get setCallingSim => 'Iestatīt zvanīšanas SIM karti';

  @override
  String get contactRingtone => 'Kontakta zvana signāls';

  @override
  String get shareContact => 'Kopīgojiet kontaktu';

  @override
  String get blockNumbers => 'Bloķēt numurus';

  @override
  String get unblockNumbers => 'Atbloķējiet numurus';

  @override
  String get connectedApps => 'Saistītās lietotnes';

  @override
  String get simNotSet => 'Nav iestatīts';

  @override
  String get ringtoneDefault => 'Noklusējums';

  @override
  String get customRingtone => 'Pielāgots';

  @override
  String get aboutSection => 'Par';

  @override
  String get aboutFeedbackSection => 'Par un atsauksmes';

  @override
  String get aboutDescription =>
      'Nothing Dialer ir atvērtā koda. Ja esat izstrādātājs, varat izpētīt kodu un sniegt ieguldījumu.';

  @override
  String get aboutViewSource => 'Skatīt vietnē GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Nevarēja atvērt saiti';

  @override
  String get reviewSection => 'Pārskats';

  @override
  String get reviewDescription =>
      'Izbaudi Nothing Dialer? Jūsu vērtējums pakalpojumā Google Play palīdz citiem atrast lietotni.';

  @override
  String get reviewRateOnPlay => 'Novērtējiet pakalpojumā Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Tiek atvērts Play veikala ieraksts';

  @override
  String get reviewCouldNotOpen => 'Nevarēja atvērt pakalpojumu Google Play';

  @override
  String get breathSpeed => 'Elpas ātrums';

  @override
  String get breathSpeedBlinkHint => 'Zemāk = mirgo, augstāk = lēna elpošana';

  @override
  String get speedSliderHint => 'Zemāk = ātrāk, augstāk = lēnāk';

  @override
  String get swatchDefault => 'Noklusējums';

  @override
  String get customAccentColorPicker => 'Pielāgota akcenta krāsa';

  @override
  String get customLightBackgroundPicker => 'Pielāgots gaišs fons';

  @override
  String get customDarkBackgroundPicker => 'Pielāgots tumšs fons';

  @override
  String get customCallBackgroundPicker => 'Pielāgots zvana fons';

  @override
  String get ongoingCallStyleTitle => 'Notiekošā zvana stils';

  @override
  String get glyphMapUnavailable => 'Glifu karte nav pieejama';

  @override
  String get animationDelayRange => 'Animācijas aizkave (1 s–10 s)';

  @override
  String get animationDelayRangeSingle => 'Animācijas aizkave (0,1 s–10 s)';

  @override
  String get inCallMute => 'Izslēgt skaņu';

  @override
  String get inCallKeypad => 'Tastatūra';

  @override
  String get inCallSpeaker => 'Skaļrunis';

  @override
  String get inCallMore => 'Vairāk';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Tālrunis';

  @override
  String get inCallAddCall => 'Pievienot zvanu';

  @override
  String get inCallChangeSim => 'Mainiet SIM karti';

  @override
  String get inCallDecline => 'Noraidīt';

  @override
  String get inCallAnswer => 'Atbilde';

  @override
  String get inCallMessage => 'Ziņa';

  @override
  String get inCallCalling => 'Zvana…';

  @override
  String get inCallIncoming => 'Ienākošais zvans';

  @override
  String get inCallSelectSim => 'Atlasiet SIM karti…';

  @override
  String get inCallSwitchingSim => 'Notiek SIM kartes maiņa…';

  @override
  String get inCallCallEnded => 'Zvans beidzās';

  @override
  String inCallCallingVia(String sim) {
    return 'Zvanīt pa $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Zvanīt pa <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Šim zvanam izvēlieties SIM karti';

  @override
  String get inCallDragAnswerDecline =>
      'Velciet pa labi, lai atbildētu · Velciet pa kreisi, lai noraidītu';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobilais $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (pašreizējais)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Zvaniet pa <b>$sim</b> no plkst';
  }

  @override
  String get inCallCallFrom => 'Zvans no';

  @override
  String get inCallUnknown => 'Nezināms';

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
  String get selectContactRingtone =>
      'Izvēlieties kontaktpersonas zvana signālu';

  @override
  String get speakToSearchPrompt => 'Runājiet, lai meklētu';

  @override
  String get phonePermissionRequired => 'Nepieciešama tālruņa atļauja';

  @override
  String callFailed(String error) {
    return 'Zvans neizdevās: $error';
  }

  @override
  String get callPermissionDenied => 'Zvana atļauja liegta';

  @override
  String get alreadyDefaultDialer =>
      'Jau iestatīts kā noklusējuma numura sastādītājs';

  @override
  String get resetCustomization => 'Atiestatīt pielāgošanu';

  @override
  String get resetCustomizationSubtitle =>
      'Atjaunojiet atlasītos iestatījumus uz noklusējuma iestatījumiem';

  @override
  String get resetCustomizationInfoTitle => 'Kas tiek atiestatīts';

  @override
  String get resetCustomizationInfoBody =>
      'Atgriežas uz noklusējuma iestatījumiem:\n\n• Valoda (ierīces noklusējuma vērtība)\n• Motīva, fona, akcenta un zvana fona krāsas\n• Fonti un lietotnes ikona\n• SIM  emblēmas krāsas un stili\n• Atbildes metode\n• Zvanu laikā mirgo lāpa\n• Glifa zvana un sarunas laikā animācijas\n• Br laiks\nnetiek mainīts. noklusējuma SIM, bloķētie numuri, jaunākā meklēšana un izlase.';

  @override
  String get resetCustomizationConfirmTitle => 'Vai atiestatīt pielāgošanu?';

  @override
  String get resetCustomizationConfirmBody =>
      'Atlasītajiem iestatījumiem tiks atjaunoti noklusējuma iestatījumi. Noklusējuma SIM karte, bloķētie numuri, jaunākie un iecienītie numuri paliek tādi paši, kādi tie ir.';

  @override
  String get resetCustomizationDone =>
      'Iestatījumi ir atiestatīti uz noklusējuma iestatījumiem';

  @override
  String get defaultDialerTitle => 'IESTATĪT KĀ\nNOKLUSĒJUMU';

  @override
  String get defaultDialerBody =>
      'Lai izmantotu Nothing Dialer, tā ir jāiestata kā noklusējuma tālruņa lietotne. Tas ļauj pārvaldīt zvanus, skatīt vēsturi un izmantot Glyph animācijas.';

  @override
  String get defaultDialerButton => 'IESTATĪT KĀ NOKLUSĒJUMU';

  @override
  String get appIconPickerTitle => 'Lietotnes ikona';

  @override
  String get iconUpdatedApplied =>
      'Ikona atjaunināta. Sākuma ekrāna atsvaidzināšana var aizņemt brīdi.';

  @override
  String get iconUpdatedSaved =>
      'Izvēle saglabāta. Sākuma ekrāna ikona tiek atjaunināta izlaides versijās.';

  @override
  String get contactAvatarStyleNormal => 'Parasts';

  @override
  String get contactAvatarStyleNothing => 'Nothing stils';

  @override
  String contactsCount(int count) {
    return '$count kontakti';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count zvani atlasītajā periodā';
  }

  @override
  String get notifChannelOngoingCalls => 'Pašreizējie zvani';

  @override
  String get notifChannelIncomingCalls => 'Ienākošie zvani';

  @override
  String get notifChannelMissedCalls => 'Neatbildētie zvani';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Ienākošais zvans no $number';
  }

  @override
  String get notifTapToReturn => 'Pieskarieties, lai atgrieztos pie zvana';

  @override
  String get inCallUnmute => 'Ieslēgt skaņu';

  @override
  String get inCallEnd => 'Beigt';

  @override
  String get missedCallSingle => 'Neatbildēts zvans';

  @override
  String missedCallCount(int count) {
    return '$count neatbildēti zvani';
  }

  @override
  String get missedCallBack => 'Atzvanīt';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Piešķiriet tālruņa atļauju, lai atzvanītu';

  @override
  String get nativeCannotPlaceCall => 'Nevar veikt zvanu';

  @override
  String get nativeCallFailedGeneric => 'Zvans neizdevās';

  @override
  String get quickReplyInClass => 'Nodarbībā';

  @override
  String get quickReplyCallBack => 'Es jums atzvanīšu.';

  @override
  String get quickReplyCallLater => 'Es jums piezvanīšu vēlāk.';

  @override
  String get quickReplyInBus => 'Autobusā';

  @override
  String get quickReplyWriteOwn => 'Uzrakstīt savu...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Šajā ierīcē nav instalēts runas atpazīšanas rīks. Instalējiet lietotni Google vai iespējojiet Device Speech Services.';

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
