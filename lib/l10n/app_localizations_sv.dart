// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Ingenting Dialer';

  @override
  String get settings => 'Inställningar';

  @override
  String get settingsSearchHint => 'Sökinställningar';

  @override
  String get settingsSearchNoResults => 'Inga inställningar hittades';

  @override
  String get general => 'Allmän';

  @override
  String get appearanceSection => 'Utseende';

  @override
  String get inCallScreenSection => 'Skärm för samtal';

  @override
  String get simAndCallsSection => 'SIM & samtal';

  @override
  String get callListsSection => 'Samtalslistor';

  @override
  String get contactsAndRecentsSection => 'Kontakter och senaste';

  @override
  String get glyphCallingSection => 'Glyf - ringer';

  @override
  String get glyphOngoingSection => 'Glyf - under samtal';

  @override
  String get torchIncomingGroup => 'Inkommande';

  @override
  String get torchOutgoingGroup => 'Utgående';

  @override
  String get torchDuringCallGroup => 'Under samtal';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'System Standard';

  @override
  String get themeLight => 'Ljus';

  @override
  String get themeDark => 'Mörk';

  @override
  String get themeFollowSystem => 'Följ systeminställningarna';

  @override
  String get themeAlwaysLight => 'Använd alltid lätta tema';

  @override
  String get themeAlwaysDark => 'Använd alltid mörkt tema';

  @override
  String get language => 'Språk';

  @override
  String get languageDeviceDefault => 'Enhetens standard';

  @override
  String get languagePickerTitle => 'Språk';

  @override
  String get languageSearchHint => 'Sök efter språk';

  @override
  String get font => 'Font';

  @override
  String get fontSystem => 'Systemstandard';

  @override
  String get fontNdot => 'Ingenting (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Vissa teckensnitt stöder inte alla skriftsystem. Ladda ner detta paket så att alla språk visas korrekt.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Dessa teckensnitt är redan nedladdade på den här enheten.';

  @override
  String get fontNotoDownload => 'Flerspråkiga teckensnitt';

  @override
  String get fontNotoDownloading => 'Laddar ner…';

  @override
  String get fontNotoReady => 'Nedladdad';

  @override
  String get fontNotoDownloadFailed =>
      'Nedladdning av teckensnitt misslyckades. Kontrollera din anslutning och försök igen.';

  @override
  String get fontNotoUseAfterDownload =>
      'Ladda ner flerspråkiga teckensnitt för fullt språkstöd';

  @override
  String get fontPickerTitle => 'Font';

  @override
  String get fontPreviewSample => 'Ingenting Dialer';

  @override
  String get fontAppWide => 'App-typsnitt';

  @override
  String get fontApplyTo => 'Ansök till';

  @override
  String get fontApplyEntireApp => 'Hela appen';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Samma typsnitt överallt, inklusive under samtal';

  @override
  String get fontApplyTitlesOnly => 'Titlar och rubriker';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Endast stora titlar och avsnittsrubriker';

  @override
  String get fontApplyCustomize => 'Anpassa';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Välj typsnitt per skärm och texttyp';

  @override
  String get fontCustomizeSection => 'Anpassa efter skärm';

  @override
  String get fontCustomizeScreenHint =>
      'Välj ett teckensnitt för varje textstil. Oförändrade stilar använder apptypsnittet ovan.';

  @override
  String get fontResetScreen => 'Återställ';

  @override
  String get fontUsesAppDefault => 'Samma som app-font';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count anpassade stilar';
  }

  @override
  String get fontCustomizeGroupCalls => 'Samtal & människor';

  @override
  String get fontCustomizeGroupDialer => 'Uppringare';

  @override
  String get fontCustomizeGroupApp => 'App & system';

  @override
  String get fontCustomizeEditScreens => 'Redigera teckensnitt per skärm';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Tryck på en skärm och justera sedan textstilar';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count-skärmar anpassade';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Teckensnitt för $role';
  }

  @override
  String get fontChipSystem => 'System';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Sidans titel';

  @override
  String get fontRoleSectionHeader => 'Sektionshuvud';

  @override
  String get fontRolePrimary => 'Primär text';

  @override
  String get fontRoleSecondary => 'Sekundär text';

  @override
  String get fontRoleButton => 'Knappar';

  @override
  String get fontRoleDialKey => 'Knappar på knappsatsen';

  @override
  String get fontSurfaceRecents => 'Senaste';

  @override
  String get fontSurfaceContacts => 'Kontakter';

  @override
  String get fontSurfaceSettings => 'Inställningar';

  @override
  String get fontSurfaceDialpad => 'Knappsats';

  @override
  String get fontSurfaceShell => 'Navigering';

  @override
  String get fontSurfaceDefaultDialer => 'Standarduppringningsprompt';

  @override
  String get fontSurfaceFavourites => 'Favoriter';

  @override
  String get fontSurfaceBlocked => 'Spärrade nummer';

  @override
  String get fontSurfaceContactDetail => 'Kontaktinformation';

  @override
  String get fontSurfaceCallHistory => 'Samtalshistorik';

  @override
  String get fontSurfaceSheets => 'Lakan & plockare';

  @override
  String get fontSurfaceInCall => 'Under samtalsskärm';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - hela appen';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - endast titlar';
  }

  @override
  String get fontSubtitleCustomize => 'Anpassad per skärm';

  @override
  String get fontTextSizeSection => 'Textstorlek';

  @override
  String get fontTextSizeTitle => 'Titlar';

  @override
  String get fontTextSizeSubtitle => 'Undertexter';

  @override
  String get fontTextSizeContent => 'Brödtext';

  @override
  String get fontTextSizeHint =>
      'Nuvarande storlek är i mitten. Knuffa mindre eller större efter behov.';

  @override
  String get fontTextSizeDefault => 'Standard';

  @override
  String get fontTextSizeCustom => 'Anpassade storlekar';

  @override
  String get fontTextSizeReset => 'Återställ till standard';

  @override
  String get fontTextSizePreviewLabel => 'Förhandsgranska';

  @override
  String get background => 'Bakgrund';

  @override
  String get accent => 'Accent';

  @override
  String get lightBackground => 'Ljus bakgrund';

  @override
  String get lightAccent => 'Lätt accent';

  @override
  String get darkBackground => 'Mörk bakgrund';

  @override
  String get darkAccent => 'Mörk accent';

  @override
  String get callBackground => 'Samtalsbakgrund';

  @override
  String get contactPhotos => 'Kontaktbilder';

  @override
  String get contactPhotoDisplayMode => 'Visningsläge';

  @override
  String get contactPhotoModeOff => 'Av';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Visa endast initialer, inga kontaktbilder';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Visa foton klippta till en form i listor och samtal';

  @override
  String get contactPhotoModeFullscreen => 'Helskärm';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Använd kontaktfoto som bakgrund på detalj- och samtalsskärmar';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Bakgrundsposition';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Helskärm';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Fotot fyller hela skärmen bakom innehållet';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Övre område';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto i övre halvan, mindre zoom, mer av ansiktet synligt';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Mitten';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Fotot centrerat vertikalt på skärmen';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Nedre område';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto i nedre halvan av skärmen';

  @override
  String get contactAvatarShape => 'Avatar form';

  @override
  String get contactAvatarShapeSubtitle =>
      'Form som används för avatarer i kontakter, favoriter och på samtalsskärmen';

  @override
  String get contactAvatarShapeCircle => 'Cirkel';

  @override
  String get contactAvatarShapeRoundedSquare => 'Rundad fyrkant';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Diamant';

  @override
  String get contactAvatarShapeHexagon => 'Hexagon';

  @override
  String get contactAvatarShapeOctagon => 'Oktagon';

  @override
  String get contactAvatarShapeStar => 'Stjärna';

  @override
  String get contactAvatarShapeShield => 'Sköld';

  @override
  String get contactAvatarShapePentagon => 'Pentagon';

  @override
  String get recentsContactPhotosSection => 'Senaste';

  @override
  String get recentsShowContactPhotos => 'Visa foton i Senaste';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Visa kontaktfoton på skärmen Senaste. Av som standard.';

  @override
  String get recentsAvatarShape => 'Senaste avatarformen';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Formen används endast för avatarer på skärmen Senaste';

  @override
  String get contactAvatarSize => 'Kontaktavatarens storlek';

  @override
  String get contactAvatarSizeSubtitle =>
      'Storlek på avatarer i Kontakter, Favoriter och kontaktuppgifter';

  @override
  String get recentsAvatarSize => 'Storlek på avatar i Senaste';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Storlek på avatarer i listan Senaste';

  @override
  String get openDialpadOnLaunch => 'Öppna knappsats vid start';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Visa knappsatsen när du öppnar appen';

  @override
  String get dialpadDeleteButton => 'Raderingsknapp';

  @override
  String get dialpadDeleteColorDefault => 'Temafärg';

  @override
  String get dialpadDeleteSize => 'Storlek';

  @override
  String get customDialpadDeletePicker => 'Färg på raderingsknapp';

  @override
  String get contactPhotoPreviewContacts => 'Kontakter';

  @override
  String get contactPhotoPreviewRecents => 'Senaste';

  @override
  String get contactPhotoPreviewBothOn => 'Foton visas i kontakter och senaste';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Foton endast i kontakter - Senaste visar initialer';

  @override
  String get contactPhotoPickFromGallery => 'Välj från galleri';

  @override
  String get contactPhotoRemove => 'Ta bort foto';

  @override
  String get contactPhotoUpdated => 'Kontaktbild uppdaterad';

  @override
  String get contactPhotoRemoved => 'Kontaktbild har tagits bort';

  @override
  String get contactPhotoPickError => 'Kunde inte uppdatera kontaktfoto';

  @override
  String get contactPhotoCropTitle => 'Beskär foto';

  @override
  String get contactPhotoCropDone => 'Klart';

  @override
  String get contactPhotoCropCancel => 'Avbryt';

  @override
  String get appIcon => 'App-ikon';

  @override
  String get answerMethod => 'Svarsmetod';

  @override
  String get answerSlide => 'Skjut för att svara';

  @override
  String get answerSlideSubtitle =>
      'Svep åt vänster/höger på fältet, som Google Phone';

  @override
  String get answerButton => 'Knapptryckning';

  @override
  String get answerButtonSubtitle => 'Tryck på svara eller avvisa knapparna';

  @override
  String get answerHuawei => 'Huawei stil';

  @override
  String get answerHuaweiSubtitle =>
      'Dra cirkeln till den gröna telefonen för att svara';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - dra till grönt/rött';

  @override
  String get answerWithVolumeKey => 'Svarsknapp';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Volymknapparna svarar på ett inkommande samtal';

  @override
  String get endCallWithPowerKey => 'Avsluta samtal-knapp';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Strömknappen avvisar ett inkommande samtal eller avslutar det aktuella samtalet';

  @override
  String get calling => 'Kallelse';

  @override
  String get callDisplay => 'Samtalsdisplay';

  @override
  String get callDisplaySubtitleDefault => 'Visa namn och nummer';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Namn endast på inkommande';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Namn endast på utgående';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Namn endast under samtal';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM dolt vid inkommande';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM dolt vid utgående';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM dolt under samtal';

  @override
  String get incomingUi => 'Inkommande samtal';

  @override
  String get incomingUiSubtitleDefault => 'Helskärm när låst och upplåst';

  @override
  String get incomingUiSheetTitle => 'Inkommande samtal';

  @override
  String get incomingUiWhenLocked => 'När telefonen är låst';

  @override
  String get incomingUiWhenUnlocked => 'På startskärmen eller i andra appar';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'När du är i Nothing Dialer använder inkommande samtal ett kort i appen. Systemets popup används på startskärmen eller i andra appar.';

  @override
  String get incomingUiStyleFullscreen => 'Helskärm';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Svara över låsskärmen eller den aktuella appen';

  @override
  String get incomingUiStylePopup => 'Popup';

  @override
  String get incomingUiStylePopupSubtitle => 'Övre kort med svara och avvisa';

  @override
  String get incomingUiFullScreenPermissionTitle => 'Låsskärm i helskärm';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android måste tillåta helskärmsaviseringar för Nothing Dialer, annars täcker samtal inte låsskärmen.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Tillåt i Inställningar';

  @override
  String get callDisplaySheetTitle => 'Samtalsdisplay';

  @override
  String get callDisplayHideNumberSection => 'Dölj nummer';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Endast för sparade kontakter. Okända nummer visar fortfarande numret.';

  @override
  String get callDisplayHideSimSection => 'Dölj samtals-SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Inkommande samtal';

  @override
  String get callDisplayHideNumberOutgoing => 'Utgående samtal';

  @override
  String get callDisplayHideNumberInCall => 'Under samtal';

  @override
  String get callDisplayHideSimIncoming => 'Inkommande samtal';

  @override
  String get callDisplayHideSimOutgoing => 'Utgående samtal';

  @override
  String get callDisplayHideSimInCall => 'Under samtal';

  @override
  String get defaultSim => 'Standard SIM';

  @override
  String get simIconColor => 'SIM-ikonens färger';

  @override
  String simIconColorFor(String label) {
    return '$label ikonfärg';
  }

  @override
  String get simIconColorSubtitle => 'Märke på samtalshistorik';

  @override
  String get simIconColorDefault => 'Tema standard';

  @override
  String get simIconStyleOutline => 'Disposition';

  @override
  String get simIconStyleFill => 'Fyll';

  @override
  String get simIconStyleSection => 'Stil';

  @override
  String get simIconBadgeColor => 'Färg';

  @override
  String get customSimIconColorPicker => 'Anpassad SIM-ikonfärg';

  @override
  String get askEveryTime => 'Fråga varje gång';

  @override
  String get askEveryTimeSubtitle => 'Visa SIM-väljaren före varje samtal';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Inga SIM-kort hittades';

  @override
  String couldNotLoadSims(String error) {
    return 'Kunde inte ladda SIM-kort: $error';
  }

  @override
  String get allFavourites => 'Alla favoriter';

  @override
  String get allFavouritesSubtitle =>
      'Ordna om, ta bort och lägg till från kontakter';

  @override
  String get blockedNumbers => 'Spärrade nummer';

  @override
  String get blockedNumbersSubtitle => 'Visa och avblockera nummer';

  @override
  String get soundsAndVibration => 'Ljud och vibrationer';

  @override
  String get soundsAndVibrationSubtitle =>
      'Ringsignal, vibrationer, knappsatstoner';

  @override
  String couldNotOpenSettings(String error) {
    return 'Kunde inte öppna inställningarna: $error';
  }

  @override
  String get frequentlyContacted => 'Ofta kontaktad';

  @override
  String get numberOfRecords => 'Antal poster';

  @override
  String get timePeriod => 'Tidsperiod';

  @override
  String get periodLast24Hours => 'Senaste 24 timmarna';

  @override
  String get periodLast24HoursSubtitle => 'Samtal från den senaste dagen';

  @override
  String get periodLast7Days => 'Senaste 7 dagarna';

  @override
  String get periodLast7DaysSubtitle => 'Samtal från den senaste veckan';

  @override
  String get periodLast30Days => 'Senaste 30 dagarna';

  @override
  String get periodLast30DaysSubtitle => 'Samtal från den senaste månaden';

  @override
  String get periodLast12Months => 'Senaste 12 månaderna';

  @override
  String get periodLast12MonthsSubtitle => 'Samtal från det senaste året';

  @override
  String get periodAllTime => 'Hela tiden';

  @override
  String get periodAllTimeSubtitle => 'Hela samtalshistoriken';

  @override
  String get frequentMaxOff => 'Av';

  @override
  String frequentMaxCount(int count) {
    return '$count kontakter';
  }

  @override
  String get torchBlink => 'Facklan blinkar';

  @override
  String get torchIncomingCall => 'Inkommande samtal ficklampa';

  @override
  String get torchOutgoingCall => 'Ficklampa för utgående samtal';

  @override
  String get torchOngoingCall => 'Pågående samtalsfackla';

  @override
  String get torchIncomingInterval => 'Inkommande blinkintervall';

  @override
  String get torchOutgoingInterval => 'Utgående blinkintervall';

  @override
  String get torchOngoingInterval => 'Pågående blinkintervall';

  @override
  String get torchOff => 'Av';

  @override
  String get torchOffIncomingSubtitle => 'Ingen ficklampa när det ringer';

  @override
  String get torchOffOutgoingSubtitle => 'Ingen ficklampa när du ringer';

  @override
  String get torchOffOngoingSubtitle => 'Ingen ficklampa under aktivt samtal';

  @override
  String get torchFixedInterval => 'Fast intervall';

  @override
  String get torchFixedIntervalSubtitle => 'Blinka med en inställd hastighet';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds blinkar';
  }

  @override
  String get flashlightUnavailable =>
      'Ficklampa är inte tillgänglig på den här enheten';

  @override
  String get glyphLights => 'Glyfljus';

  @override
  String get glyphCallingAnimation => 'Glyf-anropsanimation';

  @override
  String get glyphOngoingAnimation => 'Glyph pågående samtalsanimering';

  @override
  String get glyphNone => 'Ingen';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Inaktivera glyph-ljus för utgående samtal';

  @override
  String get glyphNoneInCallSubtitle =>
      'Inaktivera glyph-ljus under aktivt samtal';

  @override
  String get glyphBreathProgress => 'Andning & framsteg';

  @override
  String get glyphBreathProgressSubtitle =>
      'Ljus andas medan linjen fylls över 65s';

  @override
  String get glyphAccumulate => 'Ackumulera';

  @override
  String get glyphAccumulateSubtitle =>
      'Ackumulerande animation på lamporna C1-C4';

  @override
  String get glyphSingle => 'Enda';

  @override
  String get glyphSingleSubtitle => 'Enkelt ljus som rör sig över C1-C4';

  @override
  String get glyphBreath => 'Andetag';

  @override
  String get glyphBreathSubtitle => 'Välj ljus och hastighet';

  @override
  String get glyphSteady => 'Stadig';

  @override
  String get glyphSteadySubtitle => 'Utvalda lampor förblir tända';

  @override
  String get breathSettings => 'Andningsinställningar';

  @override
  String get activeLights => 'Aktiva lampor';

  @override
  String lightsCount(int count) {
    return '$count lampor';
  }

  @override
  String get speedSettings => 'Hastighetsinställningar';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms fördröjning';
  }

  @override
  String get durationAndSpeed => 'Varaktighet & hastighet';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s varaktighet, ${interval}ms intervall';
  }

  @override
  String get cancel => 'Avboka';

  @override
  String get done => 'Gjort';

  @override
  String get save => 'Spara';

  @override
  String get block => 'Blockera';

  @override
  String get delete => 'Radera';

  @override
  String get recents => 'Senaste';

  @override
  String get contacts => 'Kontakter';

  @override
  String get hideFavouritesOnRecents => 'Dölj favoriter på Senaste';

  @override
  String get showFavouritesOnRecents => 'Visa favoriter på Senaste';

  @override
  String get ongoingCall => 'Pågående samtal';

  @override
  String get setAsDefaultTitle => 'STÄLL SOM\nSTANDARD';

  @override
  String get setAsDefaultBody =>
      'För att använda Nothing Dialer måste den vara inställd som din standardapp för telefon. Detta låter dig hantera samtal, visa historik och använda Glyph-animationer.';

  @override
  String get setAsDefaultButton => 'STÄLL IN SOM STANDARD';

  @override
  String get nothingDialerBrand => 'INGENTING DIALER 1';

  @override
  String get favourites => 'Favoriter';

  @override
  String get addFavourite => 'Lägg till favorit';

  @override
  String get favouritesDrawerHint =>
      'Använd menyn för att lägga till kontakter. Knacka utanför lådan eller svep den stängd. Stjärnmärk en kontakt från deras uppgifter eller tryck länge på ett samtal i Senaste.';

  @override
  String get menu => 'Meny';

  @override
  String get noFavouritesYet =>
      'Inga favoriter än.\nÖppna menyn för att lägga till en eller stjärnmärk en kontakt.';

  @override
  String get contactsPermissionNeeded => 'Kontaktbehörighet krävs';

  @override
  String get chooseContact => 'Välj kontakt';

  @override
  String get noPhone => 'Ingen telefon';

  @override
  String get pickNumber => 'Välj nummer';

  @override
  String get contactHasNoPhone => 'Den här kontakten har inget telefonnummer';

  @override
  String get blockNumber => 'Blocknummer';

  @override
  String get enterPhoneNumber => 'Ange telefonnummer';

  @override
  String unblockedDisplay(String display) {
    return 'Avblockerad $display';
  }

  @override
  String get couldNotUnblockNumber => 'Kunde inte avblockera nummer';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked blockerad • $matched matchade';
  }

  @override
  String get contactsPermissionMissing =>
      'Kontaktbehörighet saknas. Tryck för att fixa.';

  @override
  String get noBlockedNumbers => 'Inga spärrade nummer';

  @override
  String get unknownContact => 'Okänd kontakt';

  @override
  String get unblock => 'Avblockera';

  @override
  String get permissionNeeded => 'Tillstånd behövs';

  @override
  String get grantPhonePermission =>
      'Ge telefonbehörighet att se din samtalshistorik.';

  @override
  String get grantContactsPermission =>
      'Ge kontakter behörighet att se din adressbok.';

  @override
  String get openSettings => 'Öppna Inställningar';

  @override
  String get tryAgain => 'Försök igen';

  @override
  String get couldNotLoadContacts => 'Kunde inte ladda kontakter';

  @override
  String get contactsLoadError => 'Något gick fel när du läste din adressbok.';

  @override
  String get noContactsFound => 'Inga kontakter hittades';

  @override
  String get contactsEmptySubtitle => 'Kontakter från din enhet visas här.';

  @override
  String get searchContacts => 'Sök kontakter...';

  @override
  String get searchRecentCalls => 'Sök efter senaste samtal';

  @override
  String get fromContacts => 'Från kontakter';

  @override
  String get recentsSearchSection => 'Senaste sökningen';

  @override
  String get recentsSearchShowContacts => 'Visa kontakter i sökningen';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'När du söker på Senaste, visa även matchande personer från din adressbok nedanför samtalshistorikresultat.';

  @override
  String get showMailSyncedContacts => 'Visa e-postsynkroniserade kontakter';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Inkludera personer som lagts till från e-post utan telefonnummer.';

  @override
  String get voiceSearch => 'Röstsökning';

  @override
  String get createNewContact => 'Skapa ny kontakt';

  @override
  String callError(String error) {
    return 'Samtalsfel: $error';
  }

  @override
  String get noRecentCalls => 'Inga senaste samtal';

  @override
  String get callHistoryEmpty => 'Din samtalshistorik kommer att visas här.';

  @override
  String get loadMore => 'Ladda mer';

  @override
  String get frequentlyContactedHeader => 'Ofta kontaktad';

  @override
  String get recentHistory => 'Senaste historien';

  @override
  String get noFavouritesRecentsHint =>
      'Inga favoriter än. Stjärnmärk en kontakt, tryck länge på ett samtal eller använd fliken Favoriter.';

  @override
  String get copyNumber => 'Kopiera nummer';

  @override
  String get editNumberBeforeCall => 'Redigera nummer före samtal';

  @override
  String get removeFromFavourites => 'Ta bort från favoriter';

  @override
  String get addToFavourites => 'Lägg till i favoriter';

  @override
  String get blockNumberQuestion => 'Blocknummer?';

  @override
  String blockNumberConfirm(String number) {
    return 'Du kommer inte längre att ta emot samtal eller sms från $number.';
  }

  @override
  String get blocked => 'Blockerad';

  @override
  String get couldNotBlock => 'Kunde inte blockera';

  @override
  String get contactNotOnDevice =>
      'Kontakten har inte sparats på den här enheten';

  @override
  String get unblocked => 'Avblockerad';

  @override
  String get numberCopied => 'Nummer kopierat';

  @override
  String get showLess => 'Visa mindre';

  @override
  String get showAllTimes => 'Visa alla tider';

  @override
  String mostRecent(String time) {
    return 'Senaste · $time';
  }

  @override
  String get videoCall => 'Videosamtal';

  @override
  String get couldNotPlaceVideoCall => 'Det gick inte att ringa videosamtal';

  @override
  String get message => 'Meddelande';

  @override
  String get couldNotOpenMessaging => 'Det gick inte att öppna meddelandeappen';

  @override
  String get history => 'Historia';

  @override
  String get viewContact => 'Visa kontakt';

  @override
  String get addToContact => 'Lägg till i kontakt';

  @override
  String get callTypeMissed => 'Saknad';

  @override
  String get callTypeRejected => 'Avvisad';

  @override
  String get callTypeIncoming => 'Inkommande';

  @override
  String get callTypeOutgoing => 'Utgående';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get justNow => 'Just nu';

  @override
  String minutesAgo(int count) {
    return '$count min sedan';
  }

  @override
  String hoursAgo(int count) {
    return '$count tim sedan';
  }

  @override
  String get filterAll => 'Alla';

  @override
  String get filterMissed => 'Saknad';

  @override
  String get filterContacts => 'Kontakter';

  @override
  String get filterNonContacts => 'Icke-kontakter';

  @override
  String get iconUpdated =>
      'Ikonen uppdaterad. Det kan ta en stund att uppdatera startskärmen.';

  @override
  String get iconSavedRelease =>
      'Valet sparat. Hemskärmsikonen uppdateras i versioner.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Kunde inte ändra ikonen: $error';
  }

  @override
  String get launcherClassicBlack => 'Klassisk (svart)';

  @override
  String get launcherLight => 'Ljus';

  @override
  String get launcherNothingRed => 'Inget rött';

  @override
  String get launcherNothingBlue => 'Nothing blå';

  @override
  String get launcherNothingGreen => 'Nothing grön';

  @override
  String get launcherSolidGreen => 'Enfärgad grön';

  @override
  String get launcherSolidBlue => 'Enfärgad blå';

  @override
  String get launcherDarkGrey => 'Mörkgrå';

  @override
  String get launcherCream => 'Grädde';

  @override
  String get launcherRetroPhone => 'Retro telefon';

  @override
  String get launcherRetroPhoneLight => 'Retro telefon (ljus)';

  @override
  String get voiceSearchUnavailable =>
      'Röstsökning är inte tillgängligt på den här enheten.';

  @override
  String voiceSearchFailed(String error) {
    return 'Röstsökning misslyckades: $error';
  }

  @override
  String get customColor => 'Beställnings';

  @override
  String get selectColor => 'Välj färg';

  @override
  String get reset => 'Återställa';

  @override
  String get simPickerTitle => 'Välj SIM';

  @override
  String get simChooseForCall => 'Välj SIM för det här samtalet';

  @override
  String get defaultSimAsk => 'Fråga varje gång';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Kontaktuppgifter';

  @override
  String get call => 'Samtal';

  @override
  String get share => 'Dela';

  @override
  String get favourite => 'Favorit';

  @override
  String get unfavourite => 'Ofavorit';

  @override
  String get blockContact => 'Blockera kontakt';

  @override
  String get unblockContact => 'Avblockera kontakt';

  @override
  String get deleteContact => 'Ta bort kontakt';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-post';

  @override
  String get ringtone => 'Ringsignal';

  @override
  String get defaultRingtone => 'Standard';

  @override
  String get simForContact => 'SIM för denna kontakt';

  @override
  String get callHistoryTitle => 'Samtalshistorik';

  @override
  String get noCallsWithNumber => 'Inga samtal med detta nummer';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Glyph animation';

  @override
  String get inCallGlyphAnimationStyle => 'In-call Glyph-animation';

  @override
  String get recordsOff => 'Av';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Standard SIM';

  @override
  String get nothingPhoneOnly => 'Ingenting Endast telefon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Glyph-funktioner kräver en Nothing Phone';

  @override
  String get custom => 'Beställnings';

  @override
  String presetColorHex(String hex) {
    return 'Förinställd · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Anpassad · $hex';
  }

  @override
  String get oneContact => '1 kontakt';

  @override
  String upToContacts(int count) {
    return 'Upp till $count kontakter';
  }

  @override
  String get answerButtonTapSubtitle => 'Tryck på knappen för att svara';

  @override
  String get filterCalls => 'Filtrera samtal';

  @override
  String get filterTooltip => 'Filtrera';

  @override
  String get settingsTooltip => 'Inställningar';

  @override
  String get filterAllSubtitle => 'Hela samtalsloggen';

  @override
  String get filterMissedSubtitle => 'Missad och avvisad';

  @override
  String get filterContactsSubtitle => 'Samtal matchade med en sparad kontakt';

  @override
  String get filterNonContactsSubtitle => 'Numren finns inte i din adressbok';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Pågående samtal: $detail';
  }

  @override
  String get defaultSimForCalls => 'Standard SIM för samtal';

  @override
  String get blinkInterval => 'Blinkintervall';

  @override
  String get close => 'Nära';

  @override
  String get frequentlyContactedInfoBody =>
      'Visar dina mest uppringda telefonnummer högst upp på fliken Senaste, baserat på hur många inkommande, utgående, missade eller avvisade samtal du hade med varje nummer under den tidsperiod du väljer.\n\nAntal poster: ställ in på 0 för att stänga av detta. Använd 1–20 för att visa så många toppkontakter.\n\nTidsperioden gäller endast när minst en kontakt visas.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count lampor, ${ms}ms hastighet';
  }

  @override
  String get deleteContactQuestion => 'Ta bort kontakt?';

  @override
  String get deleteContactBody =>
      'Den här kontakten kommer att raderas permanent från din enhet.';

  @override
  String get blockContactQuestion => 'Blockera kontakt?';

  @override
  String get unblockContactQuestion => 'Avblockera kontakt?';

  @override
  String get blockContactBody =>
      'Du kommer inte längre att ta emot samtal eller sms från den här kontakten.';

  @override
  String get unblockContactBody =>
      'Du kommer att börja ta emot samtal och sms från den här kontakten.';

  @override
  String get contactBlocked => 'Kontakt blockerad';

  @override
  String get contactUnblocked => 'Kontakt avblockerad';

  @override
  String get noPhoneNumbersToBlock => 'Inga telefonnummer att blockera';

  @override
  String get simSameAsSystem => 'Samma som system';

  @override
  String get simSameAsSystemSubtitle => 'Följer Standard SIM i Inställningar';

  @override
  String get simAskEveryTimeForContact =>
      'Visa alltid SIM-väljaren för den här kontakten';

  @override
  String get ringtoneSetForContact =>
      'Ringsignal inställd globalt för denna kontakt';

  @override
  String get ringtoneClearedForContact =>
      'Ringsignal för kontakt återställd till standard';

  @override
  String get ringtoneSilent => 'Tyst';

  @override
  String failedPickRingtone(String error) {
    return 'Det gick inte att välja ringsignal: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Det gick inte att ställa in ringsignal: $error';
  }

  @override
  String genericError(String error) {
    return 'Fel: $error';
  }

  @override
  String get noCallHistoryFound => 'Ingen samtalshistorik hittades';

  @override
  String get speedDialVoicemail => 'Snabbuppringning: Röstbrevlåda';

  @override
  String shareContactSubject(String name) {
    return 'Kontakt: $name';
  }

  @override
  String get contactInfo => 'Kontaktinformation';

  @override
  String get dontAskAgainSim => 'Fråga inte igen';

  @override
  String get simDontAskAgainSubtitle =>
      'Använd detta SIM-kort som standard (ändra i Inställningar)';

  @override
  String get addContact => 'Lägg till kontakt';

  @override
  String get createContact => 'Skapa kontakt';

  @override
  String get paste => 'Klistra';

  @override
  String get clear => 'Rensa';

  @override
  String get returnToCall => 'Återgå till samtalet';

  @override
  String get numberOfRecordsTitle => 'Antal poster';

  @override
  String get recordsPickerSubtitle =>
      'Hur många ofta kontaktade poster som ska visas (0 = av)';

  @override
  String get torchInfoTitle => 'Facklan blinkar';

  @override
  String get torchInfoBody =>
      'Blinkar kamerablixten under inkommande, utgående eller pågående samtal. Oberoende av glyph-ljus.';

  @override
  String get glyphMapTitle => 'Glyf layout';

  @override
  String get glyphMapBody =>
      'Ingenting Telefon 1 Glyph LED-zoner. Utgående och ingående animationer använder dessa kanaler.';

  @override
  String get answerMethodTitle => 'Svarsmetod';

  @override
  String get glyphOutgoingCallStyleTitle => 'Utgående samtalsstil';

  @override
  String get glyphInCallAnimationTitle => 'Glyph in-call-animation';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Inkommande samtal ficklampa';

  @override
  String get torchOutgoingTitle => 'Ficklampa för utgående samtal';

  @override
  String get torchOngoingTitle => 'Pågående samtalsfackla';

  @override
  String get timePeriodTitle => 'Tidsperiod';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall =>
      'Vill du ta bort det här samtalet från historiken?';

  @override
  String get confirmDeleteAllCalls =>
      'Vill du radera alla samtal med detta nummer?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Skicka ett meddelande';

  @override
  String get addToExistingContactAction => 'Lägg till i en kontakt';

  @override
  String get mobileLabel => 'Mobil';

  @override
  String get callingSimForContactTitle => 'Ringer SIM för den här kontakten';

  @override
  String get contactSettings => 'Kontaktinställningar';

  @override
  String get setCallingSim => 'Ställ in samtals-SIM';

  @override
  String get contactRingtone => 'Kontakta ringsignal';

  @override
  String get shareContact => 'Dela kontakt';

  @override
  String get blockNumbers => 'Blockera nummer';

  @override
  String get unblockNumbers => 'Avblockera nummer';

  @override
  String get connectedApps => 'Anslutna appar';

  @override
  String get simNotSet => 'Inte inställt';

  @override
  String get ringtoneDefault => 'Standard';

  @override
  String get customRingtone => 'Beställnings';

  @override
  String get aboutSection => 'Om';

  @override
  String get aboutFeedbackSection => 'Om & feedback';

  @override
  String get aboutDescription =>
      'Nothing Dialer är öppen källkod. Om du är en utvecklare är du välkommen att utforska koden och bidra.';

  @override
  String get aboutViewSource => 'Visa på GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Det gick inte att öppna länken';

  @override
  String get reviewSection => 'Recension';

  @override
  String get reviewDescription =>
      'Gillar du Nothing Dialer? Ditt betyg på Google Play hjälper andra att hitta appen.';

  @override
  String get reviewRateOnPlay => 'Betygsätt på Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Öppnar listan i Play Butik';

  @override
  String get reviewCouldNotOpen => 'Det gick inte att öppna Google Play';

  @override
  String get breathSpeed => 'Andningshastighet';

  @override
  String get breathSpeedBlinkHint => 'Lägre = Blinka, Högre = Långsam andetag';

  @override
  String get speedSliderHint => 'Lägre = snabbare, högre = långsammare';

  @override
  String get swatchDefault => 'Standard';

  @override
  String get customAccentColorPicker => 'Anpassad accentfärg';

  @override
  String get customLightBackgroundPicker => 'Anpassad ljus bakgrund';

  @override
  String get customDarkBackgroundPicker => 'Anpassad mörk bakgrund';

  @override
  String get customCallBackgroundPicker => 'Anpassad samtalsbakgrund';

  @override
  String get ongoingCallStyleTitle => 'Pågående samtalsstil';

  @override
  String get glyphMapUnavailable => 'Glyfkartan är inte tillgänglig';

  @override
  String get animationDelayRange => 'Animationsfördröjning (1s - 10s)';

  @override
  String get animationDelayRangeSingle =>
      'Animationsfördröjning (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Stum';

  @override
  String get inCallKeypad => 'Knappsats';

  @override
  String get inCallSpeaker => 'Högtalare';

  @override
  String get inCallMore => 'Mer';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefon';

  @override
  String get inCallAddCall => 'Lägg till samtal';

  @override
  String get inCallChangeSim => 'Byt SIM';

  @override
  String get inCallDecline => 'Nedgång';

  @override
  String get inCallAnswer => 'Svar';

  @override
  String get inCallMessage => 'Meddelande';

  @override
  String get inCallCalling => 'Kallelse…';

  @override
  String get inCallIncoming => 'Inkommande samtal';

  @override
  String get inCallSelectSim => 'Välj SIM...';

  @override
  String get inCallSwitchingSim => 'Byter SIM...';

  @override
  String get inCallCallEnded => 'Samtalet avslutades';

  @override
  String inCallCallingVia(String sim) {
    return 'Ringer via $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Ringer via <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Välj SIM för det här samtalet';

  @override
  String get inCallDragAnswerDecline =>
      'Dra åt höger för att svara · Dra åt vänster för att avböja';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (nuvarande)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Ring via <b>$sim</b> från';
  }

  @override
  String get inCallCallFrom => 'Ring från';

  @override
  String get inCallUnknown => 'Okänd';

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
  String get selectContactRingtone => 'Välj kontakt ringsignal';

  @override
  String get speakToSearchPrompt => 'Tala för att söka';

  @override
  String get phonePermissionRequired => 'Telefontillstånd krävs';

  @override
  String callFailed(String error) {
    return 'Samtalet misslyckades: $error';
  }

  @override
  String get callPermissionDenied => 'Samtalstillstånd nekad';

  @override
  String get alreadyDefaultDialer => 'Redan inställd som standarduppringare';

  @override
  String get resetCustomization => 'Återställ anpassning';

  @override
  String get resetCustomizationSubtitle =>
      'Återställ valda inställningar till standardvärden';

  @override
  String get resetCustomizationInfoTitle => 'Vad återställs';

  @override
  String get resetCustomizationInfoBody =>
      'Dessa återgår till sina standardinställningar:\n\n• Språk (enhetsstandard)\n• Tema-, bakgrunds-, accent- och samtalsbakgrundsfärger\n• Teckensnitt och appikon\n• SIM-märkets färger och stilar\n• Svarsmetod\n• Facklan blinkar under samtal\n• Glyfanrop och samtal under samtal\nkontaktas ofta och animeringar\n(Räknas ofta och BR>)\nändrat: standard-SIM, blockerade nummer, senaste sökning och favoriter.';

  @override
  String get resetCustomizationConfirmTitle => 'Återställa anpassning?';

  @override
  String get resetCustomizationConfirmBody =>
      'Valda inställningar återgår till sina standardinställningar. Standard-SIM, blockerade nummer, senaste och favoriter förblir som de är.';

  @override
  String get resetCustomizationDone =>
      'Inställningarna återställs till standardinställningarna';

  @override
  String get defaultDialerTitle => 'ANGE SOM\nSTANDARD';

  @override
  String get defaultDialerBody =>
      'För att använda Nothing Dialer måste den anges som din standardtelefonapp. Detta låter dig hantera samtal, se historik och använda Glyph-animationer.';

  @override
  String get defaultDialerButton => 'ANGE SOM STANDARD';

  @override
  String get appIconPickerTitle => 'Appikon';

  @override
  String get iconUpdatedApplied =>
      'Ikonen uppdaterades. Startskärmen kan ta en stund att uppdateras.';

  @override
  String get iconUpdatedSaved =>
      'Valet har sparats. Startskärmsikonen uppdateras i utgivningsversioner.';

  @override
  String get contactAvatarStyleNormal => 'Normal';

  @override
  String get contactAvatarStyleNothing => 'Nothing-stil';

  @override
  String contactsCount(int count) {
    return '$count kontakter';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count samtal under vald period';
  }

  @override
  String get notifChannelOngoingCalls => 'Pågående samtal';

  @override
  String get notifChannelIncomingCalls => 'Inkommande samtal';

  @override
  String get notifChannelMissedCalls => 'Missade samtal';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Inkommande samtal från $number';
  }

  @override
  String get notifTapToReturn => 'Tryck för att återgå till samtalet';

  @override
  String get inCallUnmute => 'Slå på ljudet';

  @override
  String get inCallEnd => 'Avsluta';

  @override
  String get missedCallSingle => 'Missat samtal';

  @override
  String missedCallCount(int count) {
    return '$count missade samtal';
  }

  @override
  String get missedCallBack => 'Ring tillbaka';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Ge telefonbehörighet för att ringa tillbaka';

  @override
  String get nativeCannotPlaceCall => 'Kan inte ringa samtal';

  @override
  String get nativeCallFailedGeneric => 'Samtalet misslyckades';

  @override
  String get quickReplyInClass => 'På lektion';

  @override
  String get quickReplyCallBack => 'Jag ringer tillbaka.';

  @override
  String get quickReplyCallLater => 'Jag ringer dig senare.';

  @override
  String get quickReplyInBus => 'På bussen';

  @override
  String get quickReplyWriteOwn => 'Skriv eget...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Ingen taligenkänning är installerad på den här enheten. Installera Google-appen eller aktivera Device Speech Services.';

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
