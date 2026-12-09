// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Intet Dialer';

  @override
  String get settings => 'Indstillinger';

  @override
  String get settingsSearchHint => 'Søgeindstillinger';

  @override
  String get settingsSearchNoResults => 'Ingen indstillinger fundet';

  @override
  String get general => 'Generel';

  @override
  String get appearanceSection => 'Udseende';

  @override
  String get inCallScreenSection => 'Opkaldsskærm';

  @override
  String get simAndCallsSection => 'SIM & opkald';

  @override
  String get callListsSection => 'Opkaldslister';

  @override
  String get contactsAndRecentsSection => 'Kontakter og seneste';

  @override
  String get glyphCallingSection => 'Glyph - ringer';

  @override
  String get glyphOngoingSection => 'Glyf - under opkald';

  @override
  String get torchIncomingGroup => 'Indkommende';

  @override
  String get torchOutgoingGroup => 'Udgående';

  @override
  String get torchDuringCallGroup => 'Under opkald';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Systemstandard';

  @override
  String get themeLight => 'Lys';

  @override
  String get themeDark => 'Mørk';

  @override
  String get themeFollowSystem => 'Følg systemindstillingerne';

  @override
  String get themeAlwaysLight => 'Brug altid let tema';

  @override
  String get themeAlwaysDark => 'Brug altid mørkt tema';

  @override
  String get language => 'Sprog';

  @override
  String get languageDeviceDefault => 'Enhedens standard';

  @override
  String get languagePickerTitle => 'Sprog';

  @override
  String get languageSearchHint => 'Søg efter sprog';

  @override
  String get font => 'Skrifttype';

  @override
  String get fontSystem => 'System standard';

  @override
  String get fontNdot => 'Intet (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Nogle skrifttyper indeholder ikke alle skriftsystemer. Download denne pakke, så alle sprog vises korrekt.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Disse skrifttyper er allerede downloadet på denne enhed.';

  @override
  String get fontNotoDownload => 'Flersprogede skrifttyper';

  @override
  String get fontNotoDownloading => 'Downloader…';

  @override
  String get fontNotoReady => 'Downloadet';

  @override
  String get fontNotoDownloadFailed =>
      'Skrifttypeoverførsel mislykkedes. Tjek din forbindelse, og prøv igen.';

  @override
  String get fontNotoUseAfterDownload =>
      'Download flersprogede skrifttyper for fuld sprogunderstøttelse';

  @override
  String get fontPickerTitle => 'Skrifttype';

  @override
  String get fontPreviewSample => 'Intet Dialer';

  @override
  String get fontAppWide => 'App skrifttype';

  @override
  String get fontApplyTo => 'Ansøg til';

  @override
  String get fontApplyEntireApp => 'Hele appen';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Samme skrifttype overalt, inklusive under opkald';

  @override
  String get fontApplyTitlesOnly => 'Titler og overskrifter';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Kun store titler og sektionsoverskrifter';

  @override
  String get fontApplyCustomize => 'Tilpas';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Vælg skrifttype pr. skærm og teksttype';

  @override
  String get fontCustomizeSection => 'Tilpas efter skærm';

  @override
  String get fontCustomizeScreenHint =>
      'Vælg en skrifttype til hver tekststil. Uændrede stilarter bruger app-skrifttypen ovenfor.';

  @override
  String get fontResetScreen => 'Nulstil';

  @override
  String get fontUsesAppDefault => 'Samme som app font';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count brugerdefinerede stilarter';
  }

  @override
  String get fontCustomizeGroupCalls => 'Opkald & mennesker';

  @override
  String get fontCustomizeGroupDialer => 'Dialer';

  @override
  String get fontCustomizeGroupApp => 'App & system';

  @override
  String get fontCustomizeEditScreens => 'Rediger skrifttyper pr. skærm';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Tryk på en skærm, og juster derefter tekststile';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count skærme tilpasset';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Skrifttype til $role';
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
  String get fontRolePageTitle => 'Sidetitel';

  @override
  String get fontRoleSectionHeader => 'Sektionsoverskrift';

  @override
  String get fontRolePrimary => 'Primær tekst';

  @override
  String get fontRoleSecondary => 'Sekundær tekst';

  @override
  String get fontRoleButton => 'Knapper';

  @override
  String get fontRoleDialKey => 'Taster på tastaturet';

  @override
  String get fontSurfaceRecents => 'Seneste';

  @override
  String get fontSurfaceContacts => 'Kontaktpersoner';

  @override
  String get fontSurfaceSettings => 'Indstillinger';

  @override
  String get fontSurfaceDialpad => 'Opkaldstastatur';

  @override
  String get fontSurfaceShell => 'Navigation';

  @override
  String get fontSurfaceDefaultDialer => 'Standard opkaldsprompt';

  @override
  String get fontSurfaceFavourites => 'Favoritter';

  @override
  String get fontSurfaceBlocked => 'Spærrede numre';

  @override
  String get fontSurfaceContactDetail => 'Kontaktoplysninger';

  @override
  String get fontSurfaceCallHistory => 'Opkaldshistorik';

  @override
  String get fontSurfaceSheets => 'Ark & plukkere';

  @override
  String get fontSurfaceInCall => 'Opkaldsskærm';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - hele appen';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - kun titler';
  }

  @override
  String get fontSubtitleCustomize => 'Brugerdefineret pr. skærm';

  @override
  String get fontTextSizeSection => 'Tekststørrelse';

  @override
  String get fontTextSizeTitle => 'Titler';

  @override
  String get fontTextSizeSubtitle => 'Undertekster';

  @override
  String get fontTextSizeContent => 'Brødtekst';

  @override
  String get fontTextSizeHint =>
      'Nuværende størrelse er i midten. Skub mindre eller større efter behov.';

  @override
  String get fontTextSizeDefault => 'Standard';

  @override
  String get fontTextSizeCustom => 'Brugerdefinerede størrelser';

  @override
  String get fontTextSizeReset => 'Nulstil til standard';

  @override
  String get fontTextSizePreviewLabel => 'Forhåndsvisning';

  @override
  String get background => 'Baggrund';

  @override
  String get accent => 'Accent';

  @override
  String get lightBackground => 'Lys baggrund';

  @override
  String get lightAccent => 'Let accent';

  @override
  String get darkBackground => 'Mørk baggrund';

  @override
  String get darkAccent => 'Mørk accent';

  @override
  String get callBackground => 'Opkaldsbaggrund';

  @override
  String get contactPhotos => 'Kontakt billeder';

  @override
  String get contactPhotoDisplayMode => 'Visningstilstand';

  @override
  String get contactPhotoModeOff => 'Fra';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Vis kun initialer, ingen kontaktbilleder';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Vis fotos klippet til en form i lister og opkald';

  @override
  String get contactPhotoModeFullscreen => 'Fuld skærm';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Brug kontaktfoto som baggrund på detaljer og skærme under opkald';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Baggrundsposition';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Fuld skærm';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Billedet fylder hele skærmen bag indholdet';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Øverste område';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Billedet i øverste halvdel, mindre zoom, mere af ansigtet synligt';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Midte';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Billedet centreret lodret på skærmen';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Nederste område';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Billedet i nederste halvdel af skærmen';

  @override
  String get contactAvatarShape => 'Avatar form';

  @override
  String get contactAvatarShapeSubtitle =>
      'Form bruges til avatarer i kontakter, favoritter og på opkaldsskærmen';

  @override
  String get contactAvatarShapeCircle => 'Cirkel';

  @override
  String get contactAvatarShapeRoundedSquare => 'Afrundet firkant';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Diamant';

  @override
  String get contactAvatarShapeHexagon => 'Sekskant';

  @override
  String get contactAvatarShapeOctagon => 'Oktagon';

  @override
  String get contactAvatarShapeStar => 'Stjerne';

  @override
  String get contactAvatarShapeShield => 'Skjold';

  @override
  String get contactAvatarShapePentagon => 'Pentagon';

  @override
  String get recentsContactPhotosSection => 'Seneste';

  @override
  String get recentsShowContactPhotos => 'Vis billeder i Seneste';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Vis kontaktbilleder på skærmen Seneste. Fra som standard.';

  @override
  String get recentsAvatarShape => 'Seneste avatar form';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Form bruges kun til avatarer på skærmen Seneste';

  @override
  String get contactAvatarSize => 'Størrelse på kontaktavatar';

  @override
  String get contactAvatarSizeSubtitle =>
      'Størrelsen på avatarer i kontakter, favoritter og kontaktoplysninger';

  @override
  String get recentsAvatarSize => 'Størrelse på avatarer under Seneste';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Størrelsen på avatarer på listen Seneste';

  @override
  String get openDialpadOnLaunch => 'Åbn tastaturet ved opstart';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Vis tastaturet, når du åbner appen';

  @override
  String get dialpadDeleteButton => 'Slet-knap';

  @override
  String get dialpadDeleteColorDefault => 'Temafarve';

  @override
  String get dialpadDeleteSize => 'Størrelse';

  @override
  String get customDialpadDeletePicker => 'Farve på slet-knap';

  @override
  String get contactPhotoPreviewContacts => 'Kontaktpersoner';

  @override
  String get contactPhotoPreviewRecents => 'Seneste';

  @override
  String get contactPhotoPreviewBothOn =>
      'Billeder vist i Kontakter og Seneste';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Kun billeder i kontakter - Seneste viser initialer';

  @override
  String get contactPhotoPickFromGallery => 'Vælg fra galleri';

  @override
  String get contactPhotoRemove => 'Fjern foto';

  @override
  String get contactPhotoUpdated => 'Kontaktbillede opdateret';

  @override
  String get contactPhotoRemoved => 'Kontaktfoto fjernet';

  @override
  String get contactPhotoPickError => 'Kontaktbilledet kunne ikke opdateres';

  @override
  String get contactPhotoCropTitle => 'Beskær foto';

  @override
  String get contactPhotoCropDone => 'Færdig';

  @override
  String get contactPhotoCropCancel => 'Annuller';

  @override
  String get appIcon => 'App-ikon';

  @override
  String get answerMethod => 'Svarmetode';

  @override
  String get answerSlide => 'Skub for at svare';

  @override
  String get answerSlideSubtitle =>
      'Stryg til venstre/højre på bjælken, som Google Phone';

  @override
  String get answerButton => 'Tryk på knappen';

  @override
  String get answerButtonSubtitle => 'Tryk på knapperne svar eller afvis';

  @override
  String get answerHuawei => 'Huawei stil';

  @override
  String get answerHuaweiSubtitle =>
      'Træk cirklen til den grønne telefon for at svare';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - træk til grøn/rød';

  @override
  String get answerWithVolumeKey => 'Svartast';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Lydstyrketaster besvarer et indgående opkald';

  @override
  String get endCallWithPowerKey => 'Afslut opkald-tast';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Tænd/sluk-knappen afviser et indgående opkald eller afslutter det aktuelle opkald';

  @override
  String get calling => 'Ringer';

  @override
  String get callDisplay => 'Opkaldsdisplay';

  @override
  String get callDisplaySubtitleDefault => 'Vis navn og nummer';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Navn kun ved indgående';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Navn kun ved udgående';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Navn kun under opkald';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM skjult ved indgående';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM skjult ved udgående';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM skjult under opkald';

  @override
  String get incomingUi => 'Indgående opkald';

  @override
  String get incomingUiSubtitleDefault => 'Fuld skærm når låst og låst op';

  @override
  String get incomingUiSheetTitle => 'Indgående opkald';

  @override
  String get incomingUiWhenLocked => 'Når telefonen er låst';

  @override
  String get incomingUiWhenUnlocked => 'På startskærmen eller i andre apps';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Mens du er i Nothing Dialer, bruger indgående opkald et kort i appen. Systemets pop-up bruges på startskærmen eller i andre apps.';

  @override
  String get incomingUiStyleFullscreen => 'Fuld skærm';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Besvar over låseskærmen eller den aktuelle app';

  @override
  String get incomingUiStylePopup => 'Pop-up';

  @override
  String get incomingUiStylePopupSubtitle => 'Øverste kort med svar og afvis';

  @override
  String get incomingUiFullScreenPermissionTitle => 'Låseskærm fuld skærm';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android skal tillade fuldskærmsnotifikationer for Nothing Dialer, ellers dækker opkald ikke låseskærmen.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Tillad i Indstillinger';

  @override
  String get callDisplaySheetTitle => 'Opkaldsdisplay';

  @override
  String get callDisplayHideNumberSection => 'Skjul nummer';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Kun for gemte kontakter. Ukendte tal viser stadig nummeret.';

  @override
  String get callDisplayHideSimSection => 'Skjul opkalds-SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Indgående opkald';

  @override
  String get callDisplayHideNumberOutgoing => 'Udgående opkald';

  @override
  String get callDisplayHideNumberInCall => 'Under opkald';

  @override
  String get callDisplayHideSimIncoming => 'Indgående opkald';

  @override
  String get callDisplayHideSimOutgoing => 'Udgående opkald';

  @override
  String get callDisplayHideSimInCall => 'Under opkald';

  @override
  String get defaultSim => 'Standard SIM';

  @override
  String get simIconColor => 'SIM-ikonets farver';

  @override
  String simIconColorFor(String label) {
    return '$label ikon farve';
  }

  @override
  String get simIconColorSubtitle => 'Badge på opkaldshistorik';

  @override
  String get simIconColorDefault => 'Tema standard';

  @override
  String get simIconStyleOutline => 'Disposition';

  @override
  String get simIconStyleFill => 'Fyld';

  @override
  String get simIconStyleSection => 'Stil';

  @override
  String get simIconBadgeColor => 'Farve';

  @override
  String get customSimIconColorPicker => 'Brugerdefineret SIM-ikonfarve';

  @override
  String get askEveryTime => 'Spørg hver gang';

  @override
  String get askEveryTimeSubtitle => 'Vis SIM-vælger før hvert opkald';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Ingen SIM-kort fundet';

  @override
  String couldNotLoadSims(String error) {
    return 'Kunne ikke indlæse SIM\'er: $error';
  }

  @override
  String get allFavourites => 'Alle favoritter';

  @override
  String get allFavouritesSubtitle =>
      'Omarranger, fjern og tilføj fra kontakter';

  @override
  String get blockedNumbers => 'Spærrede numre';

  @override
  String get blockedNumbersSubtitle => 'Se og fjern blokering af numre';

  @override
  String get soundsAndVibration => 'Lyde og vibrationer';

  @override
  String get soundsAndVibrationSubtitle =>
      'Ringetone, vibration, tastaturtoner';

  @override
  String couldNotOpenSettings(String error) {
    return 'Kunne ikke åbne indstillinger: $error';
  }

  @override
  String get frequentlyContacted => 'Ofte kontaktet';

  @override
  String get numberOfRecords => 'Antal poster';

  @override
  String get timePeriod => 'Tidsperiode';

  @override
  String get periodLast24Hours => 'Sidste 24 timer';

  @override
  String get periodLast24HoursSubtitle => 'Opkald fra det seneste døgn';

  @override
  String get periodLast7Days => 'Sidste 7 dage';

  @override
  String get periodLast7DaysSubtitle => 'Opkald fra den seneste uge';

  @override
  String get periodLast30Days => 'Sidste 30 dage';

  @override
  String get periodLast30DaysSubtitle => 'Opkald fra den seneste måned';

  @override
  String get periodLast12Months => 'Sidste 12 måneder';

  @override
  String get periodLast12MonthsSubtitle => 'Opkald fra det seneste år';

  @override
  String get periodAllTime => 'Hele tiden';

  @override
  String get periodAllTimeSubtitle => 'Hele opkaldshistorikken';

  @override
  String get frequentMaxOff => 'Slukket';

  @override
  String frequentMaxCount(int count) {
    return '$count kontakter';
  }

  @override
  String get torchBlink => 'Fakkel Blink';

  @override
  String get torchIncomingCall => 'Indgående opkald lommelygte';

  @override
  String get torchOutgoingCall => 'Udgående opkaldslygte';

  @override
  String get torchOngoingCall => 'Løbende opkald fakkel';

  @override
  String get torchIncomingInterval => 'Indgående blinkinterval';

  @override
  String get torchOutgoingInterval => 'Udgående blinkinterval';

  @override
  String get torchOngoingInterval => 'Igangværende blinkinterval';

  @override
  String get torchOff => 'Slukket';

  @override
  String get torchOffIncomingSubtitle => 'Ingen lommelygte, mens der ringer';

  @override
  String get torchOffOutgoingSubtitle => 'Ingen lommelygte under opkald';

  @override
  String get torchOffOngoingSubtitle => 'Ingen lommelygte under aktivt opkald';

  @override
  String get torchFixedInterval => 'Fast interval';

  @override
  String get torchFixedIntervalSubtitle => 'Blink ved en indstillet hastighed';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds blink';
  }

  @override
  String get flashlightUnavailable =>
      'Lommelygte er ikke tilgængelig på denne enhed';

  @override
  String get glyphLights => 'Glyph lys';

  @override
  String get glyphCallingAnimation => 'Glyph kaldende animation';

  @override
  String get glyphOngoingAnimation => 'Glyph igangværende opkaldsanimation';

  @override
  String get glyphNone => 'Ingen';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Deaktiver Glyph-lys for udgående opkald';

  @override
  String get glyphNoneInCallSubtitle =>
      'Deaktiver Glyph-lys, mens du er på opkald';

  @override
  String get glyphBreathProgress => 'Åndedræt og fremskridt';

  @override
  String get glyphBreathProgressSubtitle =>
      'Lys ånder, mens linjen fyldes op over 65s';

  @override
  String get glyphAccumulate => 'Ophobe';

  @override
  String get glyphAccumulateSubtitle =>
      'Akkumulerende animation på lysene C1-C4';

  @override
  String get glyphSingle => 'Enkelt';

  @override
  String get glyphSingleSubtitle => 'Enkelt lys bevæger sig hen over C1-C4';

  @override
  String get glyphBreath => 'Ånde';

  @override
  String get glyphBreathSubtitle => 'Vælg lys og hastighed';

  @override
  String get glyphSteady => 'Stabil';

  @override
  String get glyphSteadySubtitle => 'Udvalgte lys forbliver tændt';

  @override
  String get breathSettings => 'Åndedrætsindstillinger';

  @override
  String get activeLights => 'Aktive lys';

  @override
  String lightsCount(int count) {
    return '$count lyser';
  }

  @override
  String get speedSettings => 'Hastighedsindstillinger';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms forsinkelse';
  }

  @override
  String get durationAndSpeed => 'Varighed & hastighed';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s varighed, ${interval}ms interval';
  }

  @override
  String get cancel => 'Ophæve';

  @override
  String get done => 'Færdig';

  @override
  String get save => 'Spare';

  @override
  String get block => 'Blok';

  @override
  String get delete => 'Slet';

  @override
  String get recents => 'Seneste';

  @override
  String get contacts => 'Kontaktpersoner';

  @override
  String get hideFavouritesOnRecents => 'Skjul favoritter på Seneste';

  @override
  String get showFavouritesOnRecents => 'Vis favoritter på Seneste';

  @override
  String get ongoingCall => 'Løbende opkald';

  @override
  String get setAsDefaultTitle => 'SÆT SOM\nSTANDARD';

  @override
  String get setAsDefaultBody =>
      'For at bruge Nothing Dialer skal den være indstillet som din standardtelefonapp. Dette giver dig mulighed for at administrere opkald, se historik og bruge Glyph-animationer.';

  @override
  String get setAsDefaultButton => 'INDSTILLES SOM STANDARD';

  @override
  String get nothingDialerBrand => 'INTET OPKADER 1';

  @override
  String get favourites => 'Favoritter';

  @override
  String get addFavourite => 'Tilføj favorit';

  @override
  String get favouritesDrawerHint =>
      'Brug menuen til at tilføje kontakter. Tryk uden for skuffen, eller skub den lukket. Stjernemarkér en kontakt fra vedkommendes detaljer, eller tryk længe på et opkald i Seneste.';

  @override
  String get menu => 'Menu';

  @override
  String get noFavouritesYet =>
      'Ingen favoritter endnu.\nÅbn menuen for at tilføje en, eller stjerne en kontakt.';

  @override
  String get contactsPermissionNeeded =>
      'Kontaktpersoners tilladelse er nødvendig';

  @override
  String get chooseContact => 'Vælg kontakt';

  @override
  String get noPhone => 'Ingen telefon';

  @override
  String get pickNumber => 'Vælg nummer';

  @override
  String get contactHasNoPhone => 'Denne kontakt har ikke noget telefonnummer';

  @override
  String get blockNumber => 'Blok nummer';

  @override
  String get enterPhoneNumber => 'Indtast telefonnummer';

  @override
  String unblockedDisplay(String display) {
    return 'Fjernet blokering $display';
  }

  @override
  String get couldNotUnblockNumber =>
      'Kunne ikke fjerne blokeringen af ​​nummeret';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked blokeret • $matched matchet';
  }

  @override
  String get contactsPermissionMissing =>
      'Kontaktpersoners tilladelse mangler. Tryk for at rette.';

  @override
  String get noBlockedNumbers => 'Ingen spærrede numre';

  @override
  String get unknownContact => 'Ukendt kontakt';

  @override
  String get unblock => 'Fjern blokering';

  @override
  String get permissionNeeded => 'Tilladelse nødvendig';

  @override
  String get grantPhonePermission =>
      'Giv telefontilladelse til at se din opkaldshistorik.';

  @override
  String get grantContactsPermission =>
      'Giv kontaktpersoner tilladelse til at se din adressebog.';

  @override
  String get openSettings => 'Åbn Indstillinger';

  @override
  String get tryAgain => 'Prøv igen';

  @override
  String get couldNotLoadContacts => 'Kunne ikke indlæse kontakter';

  @override
  String get contactsLoadError => 'Noget gik galt med at læse din adressebog.';

  @override
  String get noContactsFound => 'Ingen kontakter fundet';

  @override
  String get contactsEmptySubtitle => 'Kontakter fra din enhed vises her.';

  @override
  String get searchContacts => 'Søg kontakter...';

  @override
  String get searchRecentCalls => 'Søg efter seneste opkald';

  @override
  String get fromContacts => 'Fra kontakter';

  @override
  String get recentsSearchSection => 'Seneste søgning';

  @override
  String get recentsSearchShowContacts => 'Vis kontakter i søgning';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Mens du søger i Seneste, kan du også vise matchende personer fra din adressebog under resultaterne af opkaldshistorikken.';

  @override
  String get showMailSyncedContacts => 'Vis mail-synkroniserede kontakter';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Inkluder personer tilføjet fra e-mail uden telefonnummer.';

  @override
  String get voiceSearch => 'Stemmesøgning';

  @override
  String get createNewContact => 'Opret ny kontakt';

  @override
  String callError(String error) {
    return 'Opkaldsfejl: $error';
  }

  @override
  String get noRecentCalls => 'Ingen seneste opkald';

  @override
  String get callHistoryEmpty => 'Din opkaldshistorik vises her.';

  @override
  String get loadMore => 'Indlæs mere';

  @override
  String get frequentlyContactedHeader => 'Ofte kontaktet';

  @override
  String get recentHistory => 'Nyere historie';

  @override
  String get noFavouritesRecentsHint =>
      'Ingen favoritter endnu. Stjernemarkér en kontakt, tryk længe på et opkald, eller brug fanen Favoritter.';

  @override
  String get copyNumber => 'Kopiér nummer';

  @override
  String get editNumberBeforeCall => 'Rediger nummer før opkald';

  @override
  String get removeFromFavourites => 'Fjern fra favoritter';

  @override
  String get addToFavourites => 'Tilføj til favoritter';

  @override
  String get blockNumberQuestion => 'Bloker nummer?';

  @override
  String blockNumberConfirm(String number) {
    return 'Du vil ikke længere modtage opkald eller sms\'er fra $number.';
  }

  @override
  String get blocked => 'Blokeret';

  @override
  String get couldNotBlock => 'Kunne ikke blokere';

  @override
  String get contactNotOnDevice => 'Kontakten er ikke gemt på denne enhed';

  @override
  String get unblocked => 'Blokeret ophævet';

  @override
  String get numberCopied => 'Nummer kopieret';

  @override
  String get showLess => 'Vis mindre';

  @override
  String get showAllTimes => 'Vis alle tider';

  @override
  String mostRecent(String time) {
    return 'Seneste · $time';
  }

  @override
  String get videoCall => 'Videoopkald';

  @override
  String get couldNotPlaceVideoCall => 'Kunne ikke foretage videoopkald';

  @override
  String get message => 'Besked';

  @override
  String get couldNotOpenMessaging => 'Kunne ikke åbne beskedapp';

  @override
  String get history => 'Historie';

  @override
  String get viewContact => 'Se kontakt';

  @override
  String get addToContact => 'Føj til kontakt';

  @override
  String get callTypeMissed => 'Savnet';

  @override
  String get callTypeRejected => 'Afvist';

  @override
  String get callTypeIncoming => 'Indgående';

  @override
  String get callTypeOutgoing => 'Udgående';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get justNow => 'Lige nu';

  @override
  String minutesAgo(int count) {
    return '$count min siden';
  }

  @override
  String hoursAgo(int count) {
    return '$count timer siden';
  }

  @override
  String get filterAll => 'Alle';

  @override
  String get filterMissed => 'Savnet';

  @override
  String get filterContacts => 'Kontaktpersoner';

  @override
  String get filterNonContacts => 'Ikke-kontakter';

  @override
  String get iconUpdated =>
      'Ikonet er opdateret. Det kan tage et øjeblik at opdatere din startskærm.';

  @override
  String get iconSavedRelease =>
      'Valget er gemt. Startskærmsikonet opdateres i udgivelsesbuilds.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Kunne ikke ændre ikon: $error';
  }

  @override
  String get launcherClassicBlack => 'Klassisk (sort)';

  @override
  String get launcherLight => 'Lys';

  @override
  String get launcherNothingRed => 'Intet rødt';

  @override
  String get launcherNothingBlue => 'Nothing blå';

  @override
  String get launcherNothingGreen => 'Nothing grøn';

  @override
  String get launcherSolidGreen => 'Ensfarvet grøn';

  @override
  String get launcherSolidBlue => 'Ensfarvet blå';

  @override
  String get launcherDarkGrey => 'Mørkegrå';

  @override
  String get launcherCream => 'Fløde';

  @override
  String get launcherRetroPhone => 'Retro telefon';

  @override
  String get launcherRetroPhoneLight => 'Retro telefon (lys)';

  @override
  String get voiceSearchUnavailable =>
      'Stemmesøgning er ikke tilgængelig på denne enhed.';

  @override
  String voiceSearchFailed(String error) {
    return 'Stemmesøgning mislykkedes: $error';
  }

  @override
  String get customColor => 'Skik';

  @override
  String get selectColor => 'Vælg farve';

  @override
  String get reset => 'Nulstil';

  @override
  String get simPickerTitle => 'Vælg SIM';

  @override
  String get simChooseForCall => 'Vælg SIM til dette opkald';

  @override
  String get defaultSimAsk => 'Spørg hver gang';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Kontaktoplysninger';

  @override
  String get call => 'Ring';

  @override
  String get share => 'Dele';

  @override
  String get favourite => 'Favorit';

  @override
  String get unfavourite => 'Ikke foretrukken';

  @override
  String get blockContact => 'Bloker kontakt';

  @override
  String get unblockContact => 'Fjern blokering af kontakt';

  @override
  String get deleteContact => 'Slet kontakt';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-mail';

  @override
  String get ringtone => 'Ringetone';

  @override
  String get defaultRingtone => 'Misligholdelse';

  @override
  String get simForContact => 'SIM for denne kontakt';

  @override
  String get callHistoryTitle => 'Opkaldshistorik';

  @override
  String get noCallsWithNumber => 'Ingen opkald med dette nummer';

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
  String get inCallGlyphAnimationStyle => 'Glyph-animation under opkald';

  @override
  String get recordsOff => 'Slukket';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Standard SIM';

  @override
  String get nothingPhoneOnly => 'Intet Kun telefon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Glyph-funktioner kræver en Nothing Phone';

  @override
  String get custom => 'Skik';

  @override
  String presetColorHex(String hex) {
    return 'Forudindstillet · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Brugerdefineret · $hex';
  }

  @override
  String get oneContact => '1 kontakt';

  @override
  String upToContacts(int count) {
    return 'Op til $count kontakter';
  }

  @override
  String get answerButtonTapSubtitle => 'Tryk på knappen for at svare';

  @override
  String get filterCalls => 'Filtrer opkald';

  @override
  String get filterTooltip => 'Filter';

  @override
  String get settingsTooltip => 'Indstillinger';

  @override
  String get filterAllSubtitle => 'Hele opkaldsloggen';

  @override
  String get filterMissedSubtitle => 'Savnet og afvist';

  @override
  String get filterContactsSubtitle => 'Opkald matchet med en gemt kontakt';

  @override
  String get filterNonContactsSubtitle => 'Numre er ikke i din adressebog';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Igangværende opkald: $detail';
  }

  @override
  String get defaultSimForCalls => 'Standard SIM til opkald';

  @override
  String get blinkInterval => 'Blink interval';

  @override
  String get close => 'Tæt';

  @override
  String get frequentlyContactedInfoBody =>
      'Viser dine mest kaldte telefonnumre øverst på fanen Seneste, baseret på hvor mange indgående, udgående, ubesvarede eller afviste opkald, du havde med hvert nummer i den tidsperiode, du vælger.\n\nAntal poster: Indstil til 0 for at slå dette fra. Brug 1-20 for at vise så mange topkontakter.\n\nTidsperioden gælder kun, når der vises mindst én kontakt.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count lys, ${ms}ms hastighed';
  }

  @override
  String get deleteContactQuestion => 'Vil du slette kontakten?';

  @override
  String get deleteContactBody =>
      'Denne kontakt bliver permanent slettet fra din enhed.';

  @override
  String get blockContactQuestion => 'Bloker kontakt?';

  @override
  String get unblockContactQuestion => 'Fjern blokering af kontakt?';

  @override
  String get blockContactBody =>
      'Du vil ikke længere modtage opkald eller sms\'er fra denne kontakt.';

  @override
  String get unblockContactBody =>
      'Du vil begynde at modtage opkald og sms\'er fra denne kontakt.';

  @override
  String get contactBlocked => 'Kontakt blokeret';

  @override
  String get contactUnblocked => 'Kontakt ophævet';

  @override
  String get noPhoneNumbersToBlock => 'Ingen telefonnumre at blokere';

  @override
  String get simSameAsSystem => 'Samme som system';

  @override
  String get simSameAsSystemSubtitle => 'Følger Standard SIM i Indstillinger';

  @override
  String get simAskEveryTimeForContact =>
      'Vis altid SIM-vælgeren for denne kontakt';

  @override
  String get ringtoneSetForContact =>
      'Ringetone indstillet globalt for denne kontakt';

  @override
  String get ringtoneClearedForContact =>
      'Kontakt ringetone nulstillet til standard';

  @override
  String get ringtoneSilent => 'Tavse';

  @override
  String failedPickRingtone(String error) {
    return 'Kunne ikke vælge ringetone: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Kunne ikke indstille ringetone: $error';
  }

  @override
  String genericError(String error) {
    return 'Fejl: $error';
  }

  @override
  String get noCallHistoryFound => 'Der blev ikke fundet nogen opkaldshistorik';

  @override
  String get speedDialVoicemail => 'Hurtigopkald: Voicemail';

  @override
  String shareContactSubject(String name) {
    return 'Kontakt: $name';
  }

  @override
  String get contactInfo => 'Kontakt info';

  @override
  String get dontAskAgainSim => 'Spørg ikke igen';

  @override
  String get simDontAskAgainSubtitle =>
      'Brug dette SIM-kort som standard (ændring i Indstillinger)';

  @override
  String get addContact => 'Tilføj kontakt';

  @override
  String get createContact => 'Opret kontakt';

  @override
  String get paste => 'Indsæt';

  @override
  String get clear => 'Klar';

  @override
  String get returnToCall => 'Vend tilbage til opkald';

  @override
  String get numberOfRecordsTitle => 'Antal poster';

  @override
  String get recordsPickerSubtitle =>
      'Hvor mange ofte kontaktede poster der skal vises (0 = fra)';

  @override
  String get torchInfoTitle => 'Fakkelblink';

  @override
  String get torchInfoBody =>
      'Blinker kamerablitzen under indgående, udgående eller igangværende opkald. Uafhængig af Glyph-lys.';

  @override
  String get glyphMapTitle => 'Glyph layout';

  @override
  String get glyphMapBody =>
      'Intet Telefon 1 Glyph LED-zoner. Udgående og indgående animationer bruger disse kanaler.';

  @override
  String get answerMethodTitle => 'Svarmetode';

  @override
  String get glyphOutgoingCallStyleTitle => 'Stil for udgående opkald';

  @override
  String get glyphInCallAnimationTitle => 'Glyph-animation i opkald';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Indgående opkald lommelygte';

  @override
  String get torchOutgoingTitle => 'Udgående opkaldslygte';

  @override
  String get torchOngoingTitle => 'Løbende opkald fakkel';

  @override
  String get timePeriodTitle => 'Tidsperiode';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Vil du slette dette opkald fra historikken?';

  @override
  String get confirmDeleteAllCalls =>
      'Vil du slette alle opkald med dette nummer?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Send en besked';

  @override
  String get addToExistingContactAction => 'Føj til en kontakt';

  @override
  String get mobileLabel => 'Mobil';

  @override
  String get callingSimForContactTitle => 'Ringer til SIM for denne kontakt';

  @override
  String get contactSettings => 'Kontaktindstillinger';

  @override
  String get setCallingSim => 'Indstil opkalds-SIM';

  @override
  String get contactRingtone => 'Kontakt ringetone';

  @override
  String get shareContact => 'Del kontakt';

  @override
  String get blockNumbers => 'Bloker numre';

  @override
  String get unblockNumbers => 'Fjern blokering af numre';

  @override
  String get connectedApps => 'Forbundne apps';

  @override
  String get simNotSet => 'Ikke indstillet';

  @override
  String get ringtoneDefault => 'Misligholdelse';

  @override
  String get customRingtone => 'Skik';

  @override
  String get aboutSection => 'Om';

  @override
  String get aboutFeedbackSection => 'Om & feedback';

  @override
  String get aboutDescription =>
      'Nothing Dialer er open source. Hvis du er udvikler, er du velkommen til at udforske koden og bidrage.';

  @override
  String get aboutViewSource => 'Se på GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Kunne ikke åbne linket';

  @override
  String get reviewSection => 'Gennemgå';

  @override
  String get reviewDescription =>
      'Nyder du Nothing Dialer? Din bedømmelse i Google Play hjælper andre med at finde appen.';

  @override
  String get reviewRateOnPlay => 'Bedøm i Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Åbner fortegnelsen i Play Butik';

  @override
  String get reviewCouldNotOpen => 'Kunne ikke åbne Google Play';

  @override
  String get breathSpeed => 'Åndedrætshastighed';

  @override
  String get breathSpeedBlinkHint =>
      'Lavere = Blink, Højere = Langsom åndedræt';

  @override
  String get speedSliderHint => 'Lavere = Hurtigere, Højere = Langsommere';

  @override
  String get swatchDefault => 'Misligholdelse';

  @override
  String get customAccentColorPicker => 'Brugerdefineret accentfarve';

  @override
  String get customLightBackgroundPicker => 'Brugerdefineret lys baggrund';

  @override
  String get customDarkBackgroundPicker => 'Brugerdefineret mørk baggrund';

  @override
  String get customCallBackgroundPicker => 'Brugerdefineret opkaldsbaggrund';

  @override
  String get ongoingCallStyleTitle => 'Løbende opkaldsstil';

  @override
  String get glyphMapUnavailable => 'Glyfkort er ikke tilgængeligt';

  @override
  String get animationDelayRange => 'Animationsforsinkelse (1 s - 10 s)';

  @override
  String get animationDelayRangeSingle =>
      'Animationsforsinkelse (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Stum';

  @override
  String get inCallKeypad => 'Tastatur';

  @override
  String get inCallSpeaker => 'Højttaler';

  @override
  String get inCallMore => 'Mere';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefon';

  @override
  String get inCallAddCall => 'Tilføj opkald';

  @override
  String get inCallChangeSim => 'Skift SIM';

  @override
  String get inCallDecline => 'Nedgang';

  @override
  String get inCallAnswer => 'Svar';

  @override
  String get inCallMessage => 'Besked';

  @override
  String get inCallCalling => 'Ringer...';

  @override
  String get inCallIncoming => 'Indgående opkald';

  @override
  String get inCallSelectSim => 'Vælg SIM...';

  @override
  String get inCallSwitchingSim => 'Skifter SIM-kort...';

  @override
  String get inCallCallEnded => 'Opkaldet afsluttet';

  @override
  String inCallCallingVia(String sim) {
    return 'Ringer via $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Ringer via <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Vælg SIM til dette opkald';

  @override
  String get inCallDragAnswerDecline =>
      'Træk til højre for at svare · Træk til venstre for at afvise';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (aktuelt)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Ring via <b>$sim</b> fra';
  }

  @override
  String get inCallCallFrom => 'Ring fra';

  @override
  String get inCallUnknown => 'Ukendt';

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
  String get selectContactRingtone => 'Vælg kontakt ringetone';

  @override
  String get speakToSearchPrompt => 'Tal for at søge';

  @override
  String get phonePermissionRequired => 'Der kræves telefontilladelse';

  @override
  String callFailed(String error) {
    return 'Opkald mislykkedes: $error';
  }

  @override
  String get callPermissionDenied => 'Opkaldstilladelse nægtet';

  @override
  String get alreadyDefaultDialer =>
      'Allerede indstillet som standardopkaldsfunktion';

  @override
  String get resetCustomization => 'Nulstil tilpasning';

  @override
  String get resetCustomizationSubtitle =>
      'Gendan valgte indstillinger til standardindstillinger';

  @override
  String get resetCustomizationInfoTitle => 'Hvad bliver nulstillet';

  @override
  String get resetCustomizationInfoBody =>
      'Disse vender tilbage til deres standardindstillinger:\n\n• Sprog (enhedsstandard)\n• Tema-, baggrunds-, accent- og opkaldsbaggrundsfarver\n• Skrifttyper og appikon\n• SIM-badge-farver og -stile\n• Svarmetode\n• Lommeblink under opkald\n• Glyph-opkald og i-opkaldsperiode\nKontaktes ofte\nTidsrum og animationer under opkald\n(Tælles ofte og animationer\n) ændret: standard SIM, blokerede numre, seneste søgning og favoritter.';

  @override
  String get resetCustomizationConfirmTitle => 'Nulstil tilpasning?';

  @override
  String get resetCustomizationConfirmBody =>
      'De valgte indstillinger vender tilbage til deres standardindstillinger. Standard SIM, blokerede numre, seneste og favoritter forbliver som de er.';

  @override
  String get resetCustomizationDone =>
      'Indstillinger nulstilles til standardindstillinger';

  @override
  String get defaultDialerTitle => 'ANGIV SOM\nSTANDARD';

  @override
  String get defaultDialerBody =>
      'For at bruge Nothing Dialer skal den angives som din standardtelefonapp. Dette giver dig mulighed for at administrere opkald, se historik og bruge Glyph-animationer.';

  @override
  String get defaultDialerButton => 'ANGIV SOM STANDARD';

  @override
  String get appIconPickerTitle => 'Appikon';

  @override
  String get iconUpdatedApplied =>
      'Ikon opdateret. Din startskærm kan tage et øjeblik om at opdatere.';

  @override
  String get iconUpdatedSaved =>
      'Valg gemt. Startskærmikonet opdateres i udgivelsesbuilds.';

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
    return '$count opkald i den valgte periode';
  }

  @override
  String get notifChannelOngoingCalls => 'Igangværende opkald';

  @override
  String get notifChannelIncomingCalls => 'Indgående opkald';

  @override
  String get notifChannelMissedCalls => 'Ubesvarede opkald';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Indgående opkald fra $number';
  }

  @override
  String get notifTapToReturn => 'Tryk for at vende tilbage til opkaldet';

  @override
  String get inCallUnmute => 'Slå lyd til';

  @override
  String get inCallEnd => 'Afslut';

  @override
  String get missedCallSingle => 'Ubesvaret opkald';

  @override
  String missedCallCount(int count) {
    return '$count ubesvarede opkald';
  }

  @override
  String get missedCallBack => 'Ring tilbage';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Giv telefontilladelse for at ringe tilbage';

  @override
  String get nativeCannotPlaceCall => 'Kan ikke foretage opkald';

  @override
  String get nativeCallFailedGeneric => 'Opkald mislykkedes';

  @override
  String get quickReplyInClass => 'I timen';

  @override
  String get quickReplyCallBack => 'Jeg ringer tilbage til dig.';

  @override
  String get quickReplyCallLater => 'Jeg ringer til dig senere.';

  @override
  String get quickReplyInBus => 'I bussen';

  @override
  String get quickReplyWriteOwn => 'Skriv din egen...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Ingen talegenkendelse installeret på denne enhed. Installer Google-appen eller aktiver Device Speech Services.';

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
