// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'Ingenting Dialer';

  @override
  String get settings => 'Innstillinger';

  @override
  String get settingsSearchHint => 'Søkeinnstillinger';

  @override
  String get settingsSearchNoResults => 'Ingen innstillinger funnet';

  @override
  String get general => 'General';

  @override
  String get appearanceSection => 'Utseende';

  @override
  String get inCallScreenSection => 'Anropsskjerm';

  @override
  String get simAndCallsSection => 'SIM og samtaler';

  @override
  String get callListsSection => 'Anropslister';

  @override
  String get contactsAndRecentsSection => 'Kontakter og siste nytt';

  @override
  String get glyphCallingSection => 'Glyph - ringer';

  @override
  String get glyphOngoingSection => 'Tegntegn - under samtale';

  @override
  String get torchIncomingGroup => 'Innkommende';

  @override
  String get torchOutgoingGroup => 'Utgående';

  @override
  String get torchDuringCallGroup => 'Under samtale';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Systemstandard';

  @override
  String get themeLight => 'Lys';

  @override
  String get themeDark => 'Mørk';

  @override
  String get themeFollowSystem => 'Følg systeminnstillingene';

  @override
  String get themeAlwaysLight => 'Bruk alltid lett tema';

  @override
  String get themeAlwaysDark => 'Bruk alltid mørkt tema';

  @override
  String get language => 'Språk';

  @override
  String get languageDeviceDefault => 'Enhetsstandard';

  @override
  String get languagePickerTitle => 'Språk';

  @override
  String get languageSearchHint => 'Søk etter språk';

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
      'Noen skrifttyper inkluderer ikke alle skriftsystemer. Last ned denne pakken slik at alle språk vises riktig.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Disse skrifttypene er allerede lastet ned på denne enheten.';

  @override
  String get fontNotoDownload => 'Flerspråklige skrifttyper';

  @override
  String get fontNotoDownloading => 'Laster ned…';

  @override
  String get fontNotoReady => 'Lastet ned';

  @override
  String get fontNotoDownloadFailed =>
      'Skriftnedlasting mislyktes. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get fontNotoUseAfterDownload =>
      'Last ned flerspråklige skrifttyper for full språkstøtte';

  @override
  String get fontPickerTitle => 'Font';

  @override
  String get fontPreviewSample => 'Ingenting Dialer';

  @override
  String get fontAppWide => 'App-font';

  @override
  String get fontApplyTo => 'Søk på';

  @override
  String get fontApplyEntireApp => 'Hele appen';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Samme font overalt, inkludert i samtale';

  @override
  String get fontApplyTitlesOnly => 'Titler og overskrifter';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Bare store titler og seksjonsoverskrifter';

  @override
  String get fontApplyCustomize => 'Tilpass';

  @override
  String get fontApplyCustomizeSubtitle => 'Velg font per skjerm og teksttype';

  @override
  String get fontCustomizeSection => 'Tilpass etter skjerm';

  @override
  String get fontCustomizeScreenHint =>
      'Velg en font for hver tekststil. Uendrede stiler bruker appfonten ovenfor.';

  @override
  String get fontResetScreen => 'Tilbakestill';

  @override
  String get fontUsesAppDefault => 'Samme som app-font';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count egendefinerte stiler';
  }

  @override
  String get fontCustomizeGroupCalls => 'Samtaler og folk';

  @override
  String get fontCustomizeGroupDialer => 'Oppringer';

  @override
  String get fontCustomizeGroupApp => 'App og system';

  @override
  String get fontCustomizeEditScreens => 'Rediger skrifter per skjerm';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Trykk på en skjerm, og juster tekststiler';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count-skjermer tilpasset';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Font for $role';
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
  String get fontRolePageTitle => 'Sidetittel';

  @override
  String get fontRoleSectionHeader => 'Seksjonsoverskrift';

  @override
  String get fontRolePrimary => 'Primærtekst';

  @override
  String get fontRoleSecondary => 'Sekundær tekst';

  @override
  String get fontRoleButton => 'Knapper';

  @override
  String get fontRoleDialKey => 'Taster på tastaturet';

  @override
  String get fontSurfaceRecents => 'Nylig';

  @override
  String get fontSurfaceContacts => 'Kontakter';

  @override
  String get fontSurfaceSettings => 'Innstillinger';

  @override
  String get fontSurfaceDialpad => 'Tastatur';

  @override
  String get fontSurfaceShell => 'Navigasjon';

  @override
  String get fontSurfaceDefaultDialer => 'Standard oppringingsmelding';

  @override
  String get fontSurfaceFavourites => 'Favoritter';

  @override
  String get fontSurfaceBlocked => 'Blokkerte numre';

  @override
  String get fontSurfaceContactDetail => 'Kontaktdetaljer';

  @override
  String get fontSurfaceCallHistory => 'Anropslogg';

  @override
  String get fontSurfaceSheets => 'Ark og plukkere';

  @override
  String get fontSurfaceInCall => 'Skjerm i samtale';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - hele appen';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - kun titler';
  }

  @override
  String get fontSubtitleCustomize => 'Egendefinert per skjerm';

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
      'Nåværende størrelse er i midten. Dytt mindre eller større etter behov.';

  @override
  String get fontTextSizeDefault => 'Standard';

  @override
  String get fontTextSizeCustom => 'Egendefinerte størrelser';

  @override
  String get fontTextSizeReset => 'Tilbakestill til standard';

  @override
  String get fontTextSizePreviewLabel => 'Forhåndsvisning';

  @override
  String get background => 'Bakgrunn';

  @override
  String get accent => 'Aksent';

  @override
  String get lightBackground => 'Lys bakgrunn';

  @override
  String get lightAccent => 'Lett aksent';

  @override
  String get darkBackground => 'Mørk bakgrunn';

  @override
  String get darkAccent => 'Mørk aksent';

  @override
  String get callBackground => 'Anropsbakgrunn';

  @override
  String get contactPhotos => 'Kontaktbilder';

  @override
  String get contactPhotoDisplayMode => 'Visningsmodus';

  @override
  String get contactPhotoModeOff => 'Av';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Vis kun initialer, ingen kontaktbilder';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Vis bilder klippet til en form i lister og anrop';

  @override
  String get contactPhotoModeFullscreen => 'Fullskjerm';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Bruk kontaktbilde som bakgrunn på detalj- og samtaleskjermer';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Bakgrunnsposisjon';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Fullskjerm';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Bildet fyller hele skjermen bak innholdet';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Øvre område';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Bildet i øvre halvdel, mindre zoom, mer av ansiktet synlig';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Midten';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Bildet er loddrett sentrert på skjermen';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Nedre område';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Bildet i nedre halvdel av skjermen';

  @override
  String get contactAvatarShape => 'Avatar form';

  @override
  String get contactAvatarShapeSubtitle =>
      'Form brukt for avatarer i kontakter, favoritter og på anropsskjermen';

  @override
  String get contactAvatarShapeCircle => 'Sirkel';

  @override
  String get contactAvatarShapeRoundedSquare => 'Avrundet firkant';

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
  String get recentsContactPhotosSection => 'Nylig';

  @override
  String get recentsShowContactPhotos => 'Vis bilder i Recents';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Vis kontaktbilder på skjermbildet Nylige. Av som standard.';

  @override
  String get recentsAvatarShape => 'Nylig avatarform';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Form brukes kun for avatarer på skjermbildet Nylige';

  @override
  String get contactAvatarSize => 'Størrelse på kontaktavatar';

  @override
  String get contactAvatarSizeSubtitle =>
      'Størrelse på avatarer i Kontakter, Favoritter og kontaktdetaljer';

  @override
  String get recentsAvatarSize => 'Størrelse på avatarer i Nylige';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Størrelse på avatarer i listen Nylige';

  @override
  String get openDialpadOnLaunch => 'Åpne tastaturet ved oppstart';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Vis talltastaturet når du åpner appen';

  @override
  String get dialpadDeleteButton => 'Slett-knapp';

  @override
  String get dialpadDeleteColorDefault => 'Temafarge';

  @override
  String get dialpadDeleteSize => 'Størrelse';

  @override
  String get customDialpadDeletePicker => 'Farge på slett-knapp';

  @override
  String get contactPhotoPreviewContacts => 'Kontakter';

  @override
  String get contactPhotoPreviewRecents => 'Nylig';

  @override
  String get contactPhotoPreviewBothOn => 'Bilder vist i kontakter og siste';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Bilder kun i kontakter - Nylig viser initialer';

  @override
  String get contactPhotoPickFromGallery => 'Velg fra galleri';

  @override
  String get contactPhotoRemove => 'Fjern bildet';

  @override
  String get contactPhotoUpdated => 'Kontaktbildet er oppdatert';

  @override
  String get contactPhotoRemoved => 'Kontaktbildet er fjernet';

  @override
  String get contactPhotoPickError => 'Kunne ikke oppdatere kontaktbildet';

  @override
  String get contactPhotoCropTitle => 'Beskjær bilde';

  @override
  String get contactPhotoCropDone => 'Ferdig';

  @override
  String get contactPhotoCropCancel => 'Avbryt';

  @override
  String get appIcon => 'App-ikon';

  @override
  String get answerMethod => 'Svarmetode';

  @override
  String get answerSlide => 'Skyv for å svare';

  @override
  String get answerSlideSubtitle =>
      'Sveip til venstre/høyre på linjen, som Google Phone';

  @override
  String get answerButton => 'Knappetrykk';

  @override
  String get answerButtonSubtitle => 'Trykk på svar- eller avslå-knappene';

  @override
  String get answerHuawei => 'Huawei stil';

  @override
  String get answerHuaweiSubtitle =>
      'Dra sirkelen til den grønne telefonen for å svare';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - dra til grønt/rødt';

  @override
  String get answerWithVolumeKey => 'Svartast';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Volumtastene svarer på et innkommende anrop';

  @override
  String get endCallWithPowerKey => 'Avslutt samtale-tast';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Av/på-knappen avviser et innkommende anrop eller avslutter gjeldende samtale';

  @override
  String get calling => 'Ringer';

  @override
  String get callDisplay => 'Anropsvisning';

  @override
  String get callDisplaySubtitleDefault => 'Vis navn og nummer';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Navn kun på innkommende';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Navn kun på utgående';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Navn kun under samtale';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM skjult ved innkommende';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM skjult ved utgående';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM skjult under samtale';

  @override
  String get incomingUi => 'Innkommende anrop';

  @override
  String get incomingUiSubtitleDefault => 'Fullskjerm når låst og ulåst';

  @override
  String get incomingUiSheetTitle => 'Innkommende anrop';

  @override
  String get incomingUiWhenLocked => 'Når telefonen er låst';

  @override
  String get incomingUiWhenUnlocked => 'På startskjermen eller i andre apper';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Mens du er inne i Nothing Dialer, bruker innkommende anrop et kort i appen. Systemets popup brukes på startskjermen eller i andre apper.';

  @override
  String get incomingUiStyleFullscreen => 'Fullskjerm';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Svar over låseskjermen eller gjeldende app';

  @override
  String get incomingUiStylePopup => 'Popup';

  @override
  String get incomingUiStylePopupSubtitle => 'Øverste kort med svar og avvis';

  @override
  String get incomingUiFullScreenPermissionTitle => 'Fullskjerm på låseskjerm';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android må tillate fullskjermvarsler for Nothing Dialer, ellers vil ikke anrop dekke låseskjermen.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Tillat i Innstillinger';

  @override
  String get callDisplaySheetTitle => 'Anropsvisning';

  @override
  String get callDisplayHideNumberSection => 'Skjul nummeret';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Kun for lagrede kontakter. Ukjente tall viser fortsatt nummeret.';

  @override
  String get callDisplayHideSimSection => 'Skjul anrops-SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Innkommende anrop';

  @override
  String get callDisplayHideNumberOutgoing => 'Utgående anrop';

  @override
  String get callDisplayHideNumberInCall => 'Under samtale';

  @override
  String get callDisplayHideSimIncoming => 'Innkommende anrop';

  @override
  String get callDisplayHideSimOutgoing => 'Utgående anrop';

  @override
  String get callDisplayHideSimInCall => 'Under samtale';

  @override
  String get defaultSim => 'Standard SIM';

  @override
  String get simIconColor => 'SIM-ikonets farger';

  @override
  String simIconColorFor(String label) {
    return '$label-ikonfarge';
  }

  @override
  String get simIconColorSubtitle => 'Merke på samtalehistorikk';

  @override
  String get simIconColorDefault => 'Tema standard';

  @override
  String get simIconStyleOutline => 'Disposisjon';

  @override
  String get simIconStyleFill => 'Fyll';

  @override
  String get simIconStyleSection => 'Stil';

  @override
  String get simIconBadgeColor => 'Farge';

  @override
  String get customSimIconColorPicker => 'Egendefinert SIM-ikonfarge';

  @override
  String get askEveryTime => 'Spør hver gang';

  @override
  String get askEveryTimeSubtitle => 'Vis SIM-velger før hver samtale';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Finner ingen SIM-kort';

  @override
  String couldNotLoadSims(String error) {
    return 'Kunne ikke laste inn SIM-kort: $error';
  }

  @override
  String get allFavourites => 'Alle favoritter';

  @override
  String get allFavouritesSubtitle =>
      'Omorganiser, fjern og legg til fra kontakter';

  @override
  String get blockedNumbers => 'Blokkerte numre';

  @override
  String get blockedNumbersSubtitle => 'Se og opphev blokkering av numre';

  @override
  String get soundsAndVibration => 'Lyder og vibrasjoner';

  @override
  String get soundsAndVibrationSubtitle =>
      'Ringetone, vibrasjon, tastaturtoner';

  @override
  String couldNotOpenSettings(String error) {
    return 'Kunne ikke åpne innstillingene: $error';
  }

  @override
  String get frequentlyContacted => 'Ofte kontaktet';

  @override
  String get numberOfRecords => 'Antall poster';

  @override
  String get timePeriod => 'Tidsperiode';

  @override
  String get periodLast24Hours => 'Siste 24 timer';

  @override
  String get periodLast24HoursSubtitle => 'Anrop fra siste dag';

  @override
  String get periodLast7Days => 'Siste 7 dager';

  @override
  String get periodLast7DaysSubtitle => 'Anrop fra forrige uke';

  @override
  String get periodLast30Days => 'Siste 30 dager';

  @override
  String get periodLast30DaysSubtitle => 'Anrop fra den siste måneden';

  @override
  String get periodLast12Months => 'Siste 12 måneder';

  @override
  String get periodLast12MonthsSubtitle => 'Samtaler fra det siste året';

  @override
  String get periodAllTime => 'Hele tiden';

  @override
  String get periodAllTimeSubtitle => 'Hele anropsloggen';

  @override
  String get frequentMaxOff => 'Av';

  @override
  String frequentMaxCount(int count) {
    return '$count kontakter';
  }

  @override
  String get torchBlink => 'fakkelblink';

  @override
  String get torchIncomingCall => 'Innkommende anropslykt';

  @override
  String get torchOutgoingCall => 'Utgående anropslykt';

  @override
  String get torchOngoingCall => 'Pågående ringelykt';

  @override
  String get torchIncomingInterval => 'Innkommende blinkintervall';

  @override
  String get torchOutgoingInterval => 'Utgående blinkintervall';

  @override
  String get torchOngoingInterval => 'Pågående blinkintervall';

  @override
  String get torchOff => 'Av';

  @override
  String get torchOffIncomingSubtitle => 'Ingen lommelykt mens du ringer';

  @override
  String get torchOffOutgoingSubtitle => 'Ingen lommelykt mens du ringer';

  @override
  String get torchOffOngoingSubtitle => 'Ingen lommelykt under aktiv samtale';

  @override
  String get torchFixedInterval => 'Fast intervall';

  @override
  String get torchFixedIntervalSubtitle => 'Blink med en innstilt hastighet';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds blinke';
  }

  @override
  String get flashlightUnavailable =>
      'Lommelykt er ikke tilgjengelig på denne enheten';

  @override
  String get glyphLights => 'Glyph-lys';

  @override
  String get glyphCallingAnimation => 'Glyf-anropsanimasjon';

  @override
  String get glyphOngoingAnimation => 'Glyph pågående samtaleanimasjon';

  @override
  String get glyphNone => 'Ingen';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Deaktiver Glyph-lys for utgående anrop';

  @override
  String get glyphNoneInCallSubtitle =>
      'Deaktiver Glyph-lys mens du er i samtale';

  @override
  String get glyphBreathProgress => 'Pust og fremgang';

  @override
  String get glyphBreathProgressSubtitle =>
      'Lys puster mens linjen fylles opp over 65s';

  @override
  String get glyphAccumulate => 'Akkumulere';

  @override
  String get glyphAccumulateSubtitle =>
      'Akkumulerende animasjon på lysene C1-C4';

  @override
  String get glyphSingle => 'Enkelt';

  @override
  String get glyphSingleSubtitle => 'Enkelt lys beveger seg over C1-C4';

  @override
  String get glyphBreath => 'Pust';

  @override
  String get glyphBreathSubtitle => 'Velg lys og hastighet';

  @override
  String get glyphSteady => 'Stødig';

  @override
  String get glyphSteadySubtitle => 'Utvalgte lys forblir på';

  @override
  String get breathSettings => 'Pusteinnstillinger';

  @override
  String get activeLights => 'Aktive lys';

  @override
  String lightsCount(int count) {
    return '$count lyser';
  }

  @override
  String get speedSettings => 'Hastighetsinnstillinger';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms forsinkelse';
  }

  @override
  String get durationAndSpeed => 'Varighet og hastighet';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s varighet, ${interval}ms intervall';
  }

  @override
  String get cancel => 'Kansellere';

  @override
  String get done => 'Ferdig';

  @override
  String get save => 'Spare';

  @override
  String get block => 'Blokkere';

  @override
  String get delete => 'Slett';

  @override
  String get recents => 'Nylig';

  @override
  String get contacts => 'Kontakter';

  @override
  String get hideFavouritesOnRecents => 'Skjul favoritter på Recents';

  @override
  String get showFavouritesOnRecents => 'Vis favoritter på Recents';

  @override
  String get ongoingCall => 'Pågående samtale';

  @override
  String get setAsDefaultTitle => 'SET SOM\nSTANDARD';

  @override
  String get setAsDefaultBody =>
      'For å bruke Nothing Dialer må den angis som standard telefonapp. Dette lar deg administrere anrop, se historikk og bruke Glyph-animasjoner.';

  @override
  String get setAsDefaultButton => 'STILL SOM STANDARD';

  @override
  String get nothingDialerBrand => 'INGENTING DIALER 1';

  @override
  String get favourites => 'Favoritter';

  @override
  String get addFavourite => 'Legg til favoritt';

  @override
  String get favouritesDrawerHint =>
      'Bruk menyen for å legge til kontakter. Trykk utenfor skuffen eller sveip den lukket. Stjernemerke en kontakt fra deres detaljer, eller trykk lenge på en samtale i Nylig.';

  @override
  String get menu => 'Meny';

  @override
  String get noFavouritesYet =>
      'Ingen favoritter ennå.\nÅpne menyen for å legge til en, eller stjerne en kontakt.';

  @override
  String get contactsPermissionNeeded => 'Kontakttillatelse kreves';

  @override
  String get chooseContact => 'Velg kontakt';

  @override
  String get noPhone => 'Ingen telefon';

  @override
  String get pickNumber => 'Velg nummer';

  @override
  String get contactHasNoPhone => 'Denne kontakten har ikke noe telefonnummer';

  @override
  String get blockNumber => 'Blokknummer';

  @override
  String get enterPhoneNumber => 'Skriv inn telefonnummer';

  @override
  String unblockedDisplay(String display) {
    return 'Opphevet blokkering $display';
  }

  @override
  String get couldNotUnblockNumber =>
      'Kunne ikke oppheve blokkeringen av nummeret';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked blokkert • $matched matchet';
  }

  @override
  String get contactsPermissionMissing =>
      'Kontakttillatelse mangler. Trykk for å fikse.';

  @override
  String get noBlockedNumbers => 'Ingen blokkerte nummer';

  @override
  String get unknownContact => 'Ukjent kontakt';

  @override
  String get unblock => 'Fjern blokkering';

  @override
  String get permissionNeeded => 'Trenger tillatelse';

  @override
  String get grantPhonePermission =>
      'Gi telefontillatelse til å se anropsloggen din.';

  @override
  String get grantContactsPermission =>
      'Gi kontakter tillatelse til å se adresseboken din.';

  @override
  String get openSettings => 'Åpne Innstillinger';

  @override
  String get tryAgain => 'Prøv igjen';

  @override
  String get couldNotLoadContacts => 'Kunne ikke laste inn kontakter';

  @override
  String get contactsLoadError => 'Noe gikk galt ved å lese adresseboken din.';

  @override
  String get noContactsFound => 'Ingen kontakter funnet';

  @override
  String get contactsEmptySubtitle => 'Kontakter fra enheten din vises her.';

  @override
  String get searchContacts => 'Søk etter kontakter …';

  @override
  String get searchRecentCalls => 'Søk etter siste samtaler';

  @override
  String get fromContacts => 'Fra kontakter';

  @override
  String get recentsSearchSection => 'Nylig søk';

  @override
  String get recentsSearchShowContacts => 'Vis kontakter i søk';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Mens du søker i Nylige, kan du også vise samsvarende personer fra adresseboken din under anropsloggresultatene.';

  @override
  String get showMailSyncedContacts => 'Vis e-postsynkroniserte kontakter';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Inkluder personer lagt til fra e-post uten telefonnummer.';

  @override
  String get voiceSearch => 'Stemmesøk';

  @override
  String get createNewContact => 'Opprett ny kontakt';

  @override
  String callError(String error) {
    return 'Anropsfeil: $error';
  }

  @override
  String get noRecentCalls => 'Ingen nylige anrop';

  @override
  String get callHistoryEmpty => 'Anropsloggen din vises her.';

  @override
  String get loadMore => 'Last inn mer';

  @override
  String get frequentlyContactedHeader => 'Ofte kontaktet';

  @override
  String get recentHistory => 'Nyere historie';

  @override
  String get noFavouritesRecentsHint =>
      'Ingen favoritter ennå. Stjernemerker en kontakt, trykk lenge på en samtale eller bruk kategorien Favoritter.';

  @override
  String get copyNumber => 'Kopier nummer';

  @override
  String get editNumberBeforeCall => 'Rediger nummer før samtale';

  @override
  String get removeFromFavourites => 'Fjern fra favoritter';

  @override
  String get addToFavourites => 'Legg til i favoritter';

  @override
  String get blockNumberQuestion => 'Blokkere nummer?';

  @override
  String blockNumberConfirm(String number) {
    return 'Du vil ikke lenger motta anrop eller tekstmeldinger fra $number.';
  }

  @override
  String get blocked => 'Blokkert';

  @override
  String get couldNotBlock => 'Kunne ikke blokkere';

  @override
  String get contactNotOnDevice => 'Kontakten er ikke lagret på denne enheten';

  @override
  String get unblocked => 'Opphevet blokkering';

  @override
  String get numberCopied => 'Nummer kopiert';

  @override
  String get showLess => 'Vis mindre';

  @override
  String get showAllTimes => 'Vis alle tider';

  @override
  String mostRecent(String time) {
    return 'Siste · $time';
  }

  @override
  String get videoCall => 'Videosamtale';

  @override
  String get couldNotPlaceVideoCall => 'Kunne ikke foreta videoanrop';

  @override
  String get message => 'Beskjed';

  @override
  String get couldNotOpenMessaging => 'Kunne ikke åpne meldingsappen';

  @override
  String get history => 'Historie';

  @override
  String get viewContact => 'Se kontakt';

  @override
  String get addToContact => 'Legg til i kontakt';

  @override
  String get callTypeMissed => 'Savnet';

  @override
  String get callTypeRejected => 'Avvist';

  @override
  String get callTypeIncoming => 'Innkommende';

  @override
  String get callTypeOutgoing => 'Utgående';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get justNow => 'Akkurat nå';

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
  String get filterContacts => 'Kontakter';

  @override
  String get filterNonContacts => 'Ikke-kontakter';

  @override
  String get iconUpdated =>
      'Ikonet er oppdatert. Det kan ta et øyeblikk å oppdatere startskjermen.';

  @override
  String get iconSavedRelease =>
      'Valget er lagret. Startskjermikonet oppdateres i utgivelsesbygg.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Kunne ikke endre ikonet: $error';
  }

  @override
  String get launcherClassicBlack => 'Klassisk (svart)';

  @override
  String get launcherLight => 'Lys';

  @override
  String get launcherNothingRed => 'Ikke noe rødt';

  @override
  String get launcherNothingBlue => 'Nothing blå';

  @override
  String get launcherNothingGreen => 'Nothing grønn';

  @override
  String get launcherSolidGreen => 'Ensfarget grønn';

  @override
  String get launcherSolidBlue => 'Ensfarget blå';

  @override
  String get launcherDarkGrey => 'Mørkegrå';

  @override
  String get launcherCream => 'Krem';

  @override
  String get launcherRetroPhone => 'Retro telefon';

  @override
  String get launcherRetroPhoneLight => 'Retro telefon (lys)';

  @override
  String get voiceSearchUnavailable =>
      'Talesøk er ikke tilgjengelig på denne enheten.';

  @override
  String voiceSearchFailed(String error) {
    return 'Talesøk mislyktes: $error';
  }

  @override
  String get customColor => 'Skikk';

  @override
  String get selectColor => 'Velg farge';

  @override
  String get reset => 'Tilbakestill';

  @override
  String get simPickerTitle => 'Velg SIM';

  @override
  String get simChooseForCall => 'Velg SIM for denne samtalen';

  @override
  String get defaultSimAsk => 'Spør hver gang';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Kontaktinformasjon';

  @override
  String get call => 'Ringe';

  @override
  String get share => 'Dele';

  @override
  String get favourite => 'Favoritt';

  @override
  String get unfavourite => 'Ikke favoritt';

  @override
  String get blockContact => 'Blokker kontakt';

  @override
  String get unblockContact => 'Opphev blokkering av kontakt';

  @override
  String get deleteContact => 'Slett kontakt';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-post';

  @override
  String get ringtone => 'Ringetone';

  @override
  String get defaultRingtone => 'Misligholde';

  @override
  String get simForContact => 'SIM for denne kontakten';

  @override
  String get callHistoryTitle => 'Anropslogg';

  @override
  String get noCallsWithNumber => 'Ingen anrop med dette nummeret';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Glyph-animasjon';

  @override
  String get inCallGlyphAnimationStyle => 'Glyph-animasjon under samtale';

  @override
  String get recordsOff => 'Av';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Standard SIM';

  @override
  String get nothingPhoneOnly => 'Ingenting Bare telefon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Glyph-funksjoner krever en Nothing Phone';

  @override
  String get custom => 'Skikk';

  @override
  String presetColorHex(String hex) {
    return 'Forhåndsinnstilt · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Egendefinert · $hex';
  }

  @override
  String get oneContact => '1 kontakt';

  @override
  String upToContacts(int count) {
    return 'Opptil $count kontakter';
  }

  @override
  String get answerButtonTapSubtitle => 'Trykk på knappen for å svare';

  @override
  String get filterCalls => 'Filtrer anrop';

  @override
  String get filterTooltip => 'Filter';

  @override
  String get settingsTooltip => 'Innstillinger';

  @override
  String get filterAllSubtitle => 'Hele anropsloggen';

  @override
  String get filterMissedSubtitle => 'Savnet og avvist';

  @override
  String get filterContactsSubtitle => 'Samtaler matchet med en lagret kontakt';

  @override
  String get filterNonContactsSubtitle => 'Tallene er ikke i adresseboken din';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Pågående samtale: $detail';
  }

  @override
  String get defaultSimForCalls => 'Standard SIM for samtaler';

  @override
  String get blinkInterval => 'Blinkintervall';

  @override
  String get close => 'Lukke';

  @override
  String get frequentlyContactedInfoBody =>
      'Viser de mest oppringte telefonnumrene dine øverst på fanen Nylige, basert på hvor mange innkommende, utgående, tapte eller avviste anrop du hadde med hvert nummer i tidsperioden du velger.\n\nAntall poster: satt til 0 for å slå av dette. Bruk 1–20 for å vise så mange toppkontakter.\n\nTidsperioden gjelder kun når minst én kontakt vises.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count lys, ${ms}ms hastighet';
  }

  @override
  String get deleteContactQuestion => 'Vil du slette kontakten?';

  @override
  String get deleteContactBody =>
      'Denne kontakten vil bli permanent slettet fra enheten din.';

  @override
  String get blockContactQuestion => 'Blokkere kontakt?';

  @override
  String get unblockContactQuestion =>
      'Vil du oppheve blokkeringen av kontakt?';

  @override
  String get blockContactBody =>
      'Du vil ikke lenger motta anrop eller tekstmeldinger fra denne kontakten.';

  @override
  String get unblockContactBody =>
      'Du vil begynne å motta anrop og tekstmeldinger fra denne kontakten.';

  @override
  String get contactBlocked => 'Kontakt blokkert';

  @override
  String get contactUnblocked => 'Kontakten er opphevet';

  @override
  String get noPhoneNumbersToBlock => 'Ingen telefonnumre å blokkere';

  @override
  String get simSameAsSystem => 'Samme som systemet';

  @override
  String get simSameAsSystemSubtitle => 'Følger Standard SIM i Innstillinger';

  @override
  String get simAskEveryTimeForContact =>
      'Vis alltid SIM-velgeren for denne kontakten';

  @override
  String get ringtoneSetForContact =>
      'Ringetone satt globalt for denne kontakten';

  @override
  String get ringtoneClearedForContact =>
      'Kontakt ringetone tilbakestilt til standard';

  @override
  String get ringtoneSilent => 'Stille';

  @override
  String failedPickRingtone(String error) {
    return 'Kunne ikke velge ringetone: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Kunne ikke angi ringetone: $error';
  }

  @override
  String genericError(String error) {
    return 'Feil: $error';
  }

  @override
  String get noCallHistoryFound => 'Fant ingen anropslogg';

  @override
  String get speedDialVoicemail => 'Hurtigvalg: talepost';

  @override
  String shareContactSubject(String name) {
    return 'Kontakt: $name';
  }

  @override
  String get contactInfo => 'Kontaktinformasjon';

  @override
  String get dontAskAgainSim => 'Ikke spør igjen';

  @override
  String get simDontAskAgainSubtitle =>
      'Bruk dette SIM-kortet som standard (endre i Innstillinger)';

  @override
  String get addContact => 'Legg til kontakt';

  @override
  String get createContact => 'Opprett kontakt';

  @override
  String get paste => 'Lim inn';

  @override
  String get clear => 'Klar';

  @override
  String get returnToCall => 'Gå tilbake til samtalen';

  @override
  String get numberOfRecordsTitle => 'Antall poster';

  @override
  String get recordsPickerSubtitle =>
      'Hvor mange ofte kontaktede oppføringer som skal vises (0 = av)';

  @override
  String get torchInfoTitle => 'Fakkelblink';

  @override
  String get torchInfoBody =>
      'Blinker kamerablitsen under innkommende, utgående eller pågående samtaler. Uavhengig av glyph-lys.';

  @override
  String get glyphMapTitle => 'Glyph layout';

  @override
  String get glyphMapBody =>
      'Ingenting Telefon 1 Glyph LED-soner. Utgående og inngående animasjoner bruker disse kanalene.';

  @override
  String get answerMethodTitle => 'Svarmetode';

  @override
  String get glyphOutgoingCallStyleTitle => 'Stil for utgående anrop';

  @override
  String get glyphInCallAnimationTitle => 'Glyph-animasjon i samtale';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Innkommende anropslykt';

  @override
  String get torchOutgoingTitle => 'Utgående anropslykt';

  @override
  String get torchOngoingTitle => 'Pågående ringelykt';

  @override
  String get timePeriodTitle => 'Tidsperiode';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Vil du slette dette anropet fra loggen?';

  @override
  String get confirmDeleteAllCalls =>
      'Vil du slette alle anrop med dette nummeret?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Send en melding';

  @override
  String get addToExistingContactAction => 'Legg til en kontakt';

  @override
  String get mobileLabel => 'Mobil';

  @override
  String get callingSimForContactTitle => 'Ringer SIM for denne kontakten';

  @override
  String get contactSettings => 'Kontaktinnstillinger';

  @override
  String get setCallingSim => 'Angi ringe-SIM';

  @override
  String get contactRingtone => 'Kontakt ringetone';

  @override
  String get shareContact => 'Del kontakt';

  @override
  String get blockNumbers => 'Blokker tall';

  @override
  String get unblockNumbers => 'Fjern blokkering av numre';

  @override
  String get connectedApps => 'Tilkoblede apper';

  @override
  String get simNotSet => 'Ikke satt';

  @override
  String get ringtoneDefault => 'Misligholde';

  @override
  String get customRingtone => 'Skikk';

  @override
  String get aboutSection => 'Om';

  @override
  String get aboutFeedbackSection => 'Om & tilbakemelding';

  @override
  String get aboutDescription =>
      'Nothing Dialer er åpen kildekode. Hvis du er en utvikler, er du velkommen til å utforske koden og bidra.';

  @override
  String get aboutViewSource => 'Se på GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Kunne ikke åpne linken';

  @override
  String get reviewSection => 'Gjennomgå';

  @override
  String get reviewDescription =>
      'Nyter du Nothing Dialer? Vurderingen din på Google Play hjelper andre med å finne appen.';

  @override
  String get reviewRateOnPlay => 'Vurder på Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Åpner Play Butikk-oppføringen';

  @override
  String get reviewCouldNotOpen => 'Kunne ikke åpne Google Play';

  @override
  String get breathSpeed => 'Pustehastighet';

  @override
  String get breathSpeedBlinkHint => 'Lavere = Blink, Høyere = Sakte pust';

  @override
  String get speedSliderHint => 'Lavere = Raskere, Høyere = Langsommere';

  @override
  String get swatchDefault => 'Misligholde';

  @override
  String get customAccentColorPicker => 'Egendefinert aksentfarge';

  @override
  String get customLightBackgroundPicker => 'Egendefinert lys bakgrunn';

  @override
  String get customDarkBackgroundPicker => 'Egendefinert mørk bakgrunn';

  @override
  String get customCallBackgroundPicker => 'Egendefinert samtalebakgrunn';

  @override
  String get ongoingCallStyleTitle => 'Pågående samtalestil';

  @override
  String get glyphMapUnavailable => 'Glyfkart utilgjengelig';

  @override
  String get animationDelayRange => 'Animasjonsforsinkelse (1 s - 10 s)';

  @override
  String get animationDelayRangeSingle =>
      'Animasjonsforsinkelse (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Stum';

  @override
  String get inCallKeypad => 'Tastatur';

  @override
  String get inCallSpeaker => 'Høyttaler';

  @override
  String get inCallMore => 'Flere';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefon';

  @override
  String get inCallAddCall => 'Legg til anrop';

  @override
  String get inCallChangeSim => 'Bytt SIM';

  @override
  String get inCallDecline => 'Avslå';

  @override
  String get inCallAnswer => 'Svare';

  @override
  String get inCallMessage => 'Beskjed';

  @override
  String get inCallCalling => 'Ringer …';

  @override
  String get inCallIncoming => 'Innkommende samtale';

  @override
  String get inCallSelectSim => 'Velg SIM...';

  @override
  String get inCallSwitchingSim => 'Bytter SIM-kort …';

  @override
  String get inCallCallEnded => 'Samtalen ble avsluttet';

  @override
  String inCallCallingVia(String sim) {
    return 'Ringer via $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Ringer via <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Velg SIM for denne samtalen';

  @override
  String get inCallDragAnswerDecline =>
      'Dra til høyre for å svare · Dra til venstre for å avslå';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Gjeldende)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Ring via <b>$sim</b> fra';
  }

  @override
  String get inCallCallFrom => 'Ring fra';

  @override
  String get inCallUnknown => 'Ukjent';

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
  String get selectContactRingtone => 'Velg ringetone for kontakt';

  @override
  String get speakToSearchPrompt => 'Snakk for å søke';

  @override
  String get phonePermissionRequired => 'Telefontillatelse kreves';

  @override
  String callFailed(String error) {
    return 'Anrop mislyktes: $error';
  }

  @override
  String get callPermissionDenied => 'Samtaletillatelse nektet';

  @override
  String get alreadyDefaultDialer => 'Allerede satt som standard oppringer';

  @override
  String get resetCustomization => 'Tilbakestill tilpasning';

  @override
  String get resetCustomizationSubtitle =>
      'Gjenopprett valgte innstillinger til standardverdier';

  @override
  String get resetCustomizationInfoTitle => 'Hva blir tilbakestilt';

  @override
  String get resetCustomizationInfoBody =>
      'Disse går tilbake til standardinnstillingene:\n\n• Språk (enhetsstandard)\n• Tema-, bakgrunns-, aksent- og samtalebakgrunnsfarger\n• Fonter og appikon\n• SIM-merkefarger og -stiler\n• Svarmetode\n• Lommeblink under samtaler\n• Glyph-anrop og samtale-animasjoner\nOfte tatt kontakt\nTidsrom og animasjoner i samtale\nendret: standard SIM, blokkerte numre, siste søk og favoritter.';

  @override
  String get resetCustomizationConfirmTitle => 'Tilbakestille tilpasning?';

  @override
  String get resetCustomizationConfirmBody =>
      'Valgte innstillinger vil gå tilbake til standardinnstillingene. Standard SIM, blokkerte numre, nylige og favoritter forblir som de er.';

  @override
  String get resetCustomizationDone =>
      'Innstillinger tilbakestilt til standard';

  @override
  String get defaultDialerTitle => 'ANGI SOM\nSTANDARD';

  @override
  String get defaultDialerBody =>
      'For å bruke Nothing Dialer må den angis som standard telefonapp. Dette lar deg administrere anrop, se historikk og bruke Glyph-animasjoner.';

  @override
  String get defaultDialerButton => 'ANGI SOM STANDARD';

  @override
  String get appIconPickerTitle => 'Appikon';

  @override
  String get iconUpdatedApplied =>
      'Ikon oppdatert. Startskjermen kan trenge et øyeblikk på å oppdatere seg.';

  @override
  String get iconUpdatedSaved =>
      'Valg lagret. Startskjermikonet oppdateres i utgivelsesbygg.';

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
    return '$count anrop i valgt periode';
  }

  @override
  String get notifChannelOngoingCalls => 'Pågående anrop';

  @override
  String get notifChannelIncomingCalls => 'Innkommende anrop';

  @override
  String get notifChannelMissedCalls => 'Tapte anrop';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Innkommende anrop fra $number';
  }

  @override
  String get notifTapToReturn => 'Trykk for å gå tilbake til samtalen';

  @override
  String get inCallUnmute => 'Slå på lyd';

  @override
  String get inCallEnd => 'Avslutt';

  @override
  String get missedCallSingle => 'Tapt anrop';

  @override
  String missedCallCount(int count) {
    return '$count tapte anrop';
  }

  @override
  String get missedCallBack => 'Ring tilbake';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Gi telefontillatelse for å ringe tilbake';

  @override
  String get nativeCannotPlaceCall => 'Kan ikke ringe';

  @override
  String get nativeCallFailedGeneric => 'Anrop mislyktes';

  @override
  String get quickReplyInClass => 'I timen';

  @override
  String get quickReplyCallBack => 'Jeg ringer deg tilbake.';

  @override
  String get quickReplyCallLater => 'Jeg ringer deg senere.';

  @override
  String get quickReplyInBus => 'På bussen';

  @override
  String get quickReplyWriteOwn => 'Skriv din egen...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Ingen talegjenkjenning er installert på denne enheten. Installer Google-appen eller aktiver Device Speech Services.';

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
