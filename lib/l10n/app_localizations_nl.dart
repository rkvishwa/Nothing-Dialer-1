// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Niets dialer';

  @override
  String get settings => 'Instellingen';

  @override
  String get settingsSearchHint => 'Zoekinstellingen';

  @override
  String get settingsSearchNoResults => 'Geen instellingen gevonden';

  @override
  String get general => 'Algemeen';

  @override
  String get appearanceSection => 'Uiterlijk';

  @override
  String get inCallScreenSection => 'Inbelscherm';

  @override
  String get simAndCallsSection => 'Simkaart en bellen';

  @override
  String get callListsSection => 'Bellijsten';

  @override
  String get contactsAndRecentsSection => 'Contacten en recenties';

  @override
  String get glyphCallingSection => 'Glyph - bellen';

  @override
  String get glyphOngoingSection => 'Glyph - tijdens gesprek';

  @override
  String get torchIncomingGroup => 'Inkomend';

  @override
  String get torchOutgoingGroup => 'Uitgaand';

  @override
  String get torchDuringCallGroup => 'Tijdens gesprek';

  @override
  String get theme => 'Thema';

  @override
  String get themeSystemDefault => 'Systeemstandaard';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeFollowSystem => 'Volg de systeeminstellingen';

  @override
  String get themeAlwaysLight => 'Gebruik altijd een licht thema';

  @override
  String get themeAlwaysDark => 'Gebruik altijd een donker thema';

  @override
  String get language => 'Taal';

  @override
  String get languageDeviceDefault => 'Standaard apparaat';

  @override
  String get languagePickerTitle => 'Taal';

  @override
  String get languageSearchHint => 'Zoek talen';

  @override
  String get font => 'Lettertype';

  @override
  String get fontSystem => 'Systeemstandaard';

  @override
  String get fontNdot => 'Niets (NDot)';

  @override
  String get fontSerif => 'Robot Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Sommige lettertypen bevatten niet elk schriftsysteem. Download dit pakket zodat alle talen correct worden weergegeven.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Deze lettertypen zijn al gedownload op dit apparaat.';

  @override
  String get fontNotoDownload => 'Meertalige lettertypen';

  @override
  String get fontNotoDownloading => 'Downloaden…';

  @override
  String get fontNotoReady => 'Gedownload';

  @override
  String get fontNotoDownloadFailed =>
      'Het downloaden van lettertypen is mislukt. Controleer uw verbinding en probeer het opnieuw.';

  @override
  String get fontNotoUseAfterDownload =>
      'Download meertalige lettertypen voor volledige taalondersteuning';

  @override
  String get fontPickerTitle => 'Lettertype';

  @override
  String get fontPreviewSample => 'Niets dialer';

  @override
  String get fontAppWide => 'App-lettertype';

  @override
  String get fontApplyTo => 'Toepassen op';

  @override
  String get fontApplyEntireApp => 'Gehele app';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Overal hetzelfde lettertype, ook tijdens het bellen';

  @override
  String get fontApplyTitlesOnly => 'Titels en kopteksten';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Alleen grote titels en sectiekoppen';

  @override
  String get fontApplyCustomize => 'Pas aan';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Kies het lettertype per scherm en teksttype';

  @override
  String get fontCustomizeSection => 'Aanpassen per scherm';

  @override
  String get fontCustomizeScreenHint =>
      'Kies een lettertype voor elke tekststijl. Ongewijzigde stijlen gebruiken het bovenstaande app-lettertype.';

  @override
  String get fontResetScreen => 'Opnieuw instellen';

  @override
  String get fontUsesAppDefault => 'Hetzelfde als app-lettertype';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count aangepaste stijlen';
  }

  @override
  String get fontCustomizeGroupCalls => 'Oproepen en mensen';

  @override
  String get fontCustomizeGroupDialer => 'Kiezer';

  @override
  String get fontCustomizeGroupApp => 'App & systeem';

  @override
  String get fontCustomizeEditScreens => 'Bewerk lettertypen per scherm';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Tik op een scherm en pas de tekststijlen aan';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count-schermen op maat';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Lettertype voor $role';
  }

  @override
  String get fontChipSystem => 'Systeem';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Paginatitel';

  @override
  String get fontRoleSectionHeader => 'Sectiekop';

  @override
  String get fontRolePrimary => 'Primaire tekst';

  @override
  String get fontRoleSecondary => 'Secundaire tekst';

  @override
  String get fontRoleButton => 'Knoppen';

  @override
  String get fontRoleDialKey => 'Toetsen op het toetsenblok';

  @override
  String get fontSurfaceRecents => 'Recent';

  @override
  String get fontSurfaceContacts => 'Contacten';

  @override
  String get fontSurfaceSettings => 'Instellingen';

  @override
  String get fontSurfaceDialpad => 'Toetsenblok';

  @override
  String get fontSurfaceShell => 'Navigatie';

  @override
  String get fontSurfaceDefaultDialer => 'Standaardkiezerprompt';

  @override
  String get fontSurfaceFavourites => 'Favorieten';

  @override
  String get fontSurfaceBlocked => 'Geblokkeerde nummers';

  @override
  String get fontSurfaceContactDetail => 'Contactgegevens';

  @override
  String get fontSurfaceCallHistory => 'Belgeschiedenis';

  @override
  String get fontSurfaceSheets => 'Vellen en plukkers';

  @override
  String get fontSurfaceInCall => 'Inbelscherm';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - hele app';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - alleen titels';
  }

  @override
  String get fontSubtitleCustomize => 'Aangepast per scherm';

  @override
  String get fontTextSizeSection => 'Tekstgrootte';

  @override
  String get fontTextSizeTitle => 'Titels';

  @override
  String get fontTextSizeSubtitle => 'Ondertitels';

  @override
  String get fontTextSizeContent => 'Hoofdtekst';

  @override
  String get fontTextSizeHint =>
      'De huidige maat ligt in het midden. Verplaats indien nodig kleiner of groter.';

  @override
  String get fontTextSizeDefault => 'Standaard';

  @override
  String get fontTextSizeCustom => 'Aangepaste formaten';

  @override
  String get fontTextSizeReset => 'Resetten naar standaard';

  @override
  String get fontTextSizePreviewLabel => 'Voorbeeld';

  @override
  String get background => 'Achtergrond';

  @override
  String get accent => 'Accent';

  @override
  String get lightBackground => 'Lichte achtergrond';

  @override
  String get lightAccent => 'Licht accent';

  @override
  String get darkBackground => 'Donkere achtergrond';

  @override
  String get darkAccent => 'Donker accent';

  @override
  String get callBackground => 'Bel achtergrond';

  @override
  String get contactPhotos => 'Contactfoto\'s';

  @override
  String get contactPhotoDisplayMode => 'Weergavemodus';

  @override
  String get contactPhotoModeOff => 'Uit';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Toon alleen initialen, geen contactfoto\'s';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Toon foto\'s die in een vorm zijn geknipt in lijsten en oproepen';

  @override
  String get contactPhotoModeFullscreen => 'Volledig scherm';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Gebruik een contactfoto als achtergrond op detail- en oproepschermen';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Achtergrondpositie';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Volledig scherm';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Foto vult het hele scherm achter de inhoud';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Bovenste gebied';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto in de bovenste helft, minder zoom, meer van het gezicht zichtbaar';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Midden';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Foto verticaal gecentreerd op het scherm';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Onderste gebied';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto in de onderste helft van het scherm';

  @override
  String get contactAvatarShape => 'Avatar-vorm';

  @override
  String get contactAvatarShapeSubtitle =>
      'Vorm gebruikt voor avatars in contacten, favorieten en op het oproepscherm';

  @override
  String get contactAvatarShapeCircle => 'Cirkel';

  @override
  String get contactAvatarShapeRoundedSquare => 'Afgerond vierkant';

  @override
  String get contactAvatarShapeSquircle => 'Eekhoorn';

  @override
  String get contactAvatarShapeDiamond => 'Diamant';

  @override
  String get contactAvatarShapeHexagon => 'Zeshoek';

  @override
  String get contactAvatarShapeOctagon => 'Achthoek';

  @override
  String get contactAvatarShapeStar => 'Ster';

  @override
  String get contactAvatarShapeShield => 'Schild';

  @override
  String get contactAvatarShapePentagon => 'Pentagon';

  @override
  String get recentsContactPhotosSection => 'Recent';

  @override
  String get recentsShowContactPhotos => 'Toon foto\'s in Recent';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Geef contactfoto\'s weer op het scherm Recent. Standaard uitgeschakeld.';

  @override
  String get recentsAvatarShape => 'Recente avatarvorm';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Vorm die alleen wordt gebruikt voor avatars op het scherm Recent';

  @override
  String get contactAvatarSize => 'Formaat contactavatar';

  @override
  String get contactAvatarSizeSubtitle =>
      'Formaat van avatars in Contacten, Favorieten en contactdetails';

  @override
  String get recentsAvatarSize => 'Formaat avatar recent';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Formaat van avatars in de lijst Recente oproepen';

  @override
  String get openDialpadOnLaunch => 'Kiestoetsen openen bij starten';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Toon het toetsenblok wanneer je de app opent';

  @override
  String get dialpadDeleteButton => 'Wisknop';

  @override
  String get dialpadDeleteColorDefault => 'Themakleur';

  @override
  String get dialpadDeleteSize => 'Grootte';

  @override
  String get customDialpadDeletePicker => 'Kleur van wisknop';

  @override
  String get contactPhotoPreviewContacts => 'Contacten';

  @override
  String get contactPhotoPreviewRecents => 'Recent';

  @override
  String get contactPhotoPreviewBothOn =>
      'Foto\'s getoond in contacten en Recent';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Alleen foto\'s in contacten: Recent toont initialen';

  @override
  String get contactPhotoPickFromGallery => 'Kies uit galerij';

  @override
  String get contactPhotoRemove => 'Foto verwijderen';

  @override
  String get contactPhotoUpdated => 'Contactfoto bijgewerkt';

  @override
  String get contactPhotoRemoved => 'Contactfoto verwijderd';

  @override
  String get contactPhotoPickError => 'Kon de contactfoto niet bijwerken';

  @override
  String get contactPhotoCropTitle => 'Foto bijsnijden';

  @override
  String get contactPhotoCropDone => 'Klaar';

  @override
  String get contactPhotoCropCancel => 'Annuleer';

  @override
  String get appIcon => 'App-pictogram';

  @override
  String get answerMethod => 'Antwoordmethode';

  @override
  String get answerSlide => 'Schuif om te antwoorden';

  @override
  String get answerSlideSubtitle =>
      'Veeg naar links/rechts op de balk, zoals Google Phone';

  @override
  String get answerButton => 'Knop tikken';

  @override
  String get answerButtonSubtitle =>
      'Tik op de knoppen voor beantwoorden of weigeren';

  @override
  String get answerHuawei => 'Huawei-stijl';

  @override
  String get answerHuaweiSubtitle =>
      'Sleep de cirkel naar de groene telefoon om te antwoorden';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - sleep naar groen/rood';

  @override
  String get answerWithVolumeKey => 'Opneemtoets';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Volumetoetsen nemen een inkomende oproep op';

  @override
  String get endCallWithPowerKey => 'Ophangtoets';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Aan/uit-knop weigert een inkomende oproep of beëindigt het huidige gesprek';

  @override
  String get calling => 'Roeping';

  @override
  String get callDisplay => 'Oproepweergave';

  @override
  String get callDisplaySubtitleDefault => 'Toon naam en nummer';

  @override
  String get callDisplaySubtitleNameOnlyIncoming =>
      'Alleen naam bij binnenkomend';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing =>
      'Alleen bij uitgaand vermelden';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Alleen naam tijdens gesprek';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'Simkaart verborgen bij inkomend';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing =>
      'Simkaart verborgen bij uitgaand verkeer';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'Simkaart verborgen tijdens gesprek';

  @override
  String get incomingUi => 'Inkomende oproep';

  @override
  String get incomingUiSubtitleDefault =>
      'Volledig scherm bij vergrendeld en ontgrendeld';

  @override
  String get incomingUiSheetTitle => 'Inkomende oproep';

  @override
  String get incomingUiWhenLocked => 'Wanneer de telefoon is vergrendeld';

  @override
  String get incomingUiWhenUnlocked => 'Op het startscherm of in andere apps';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Terwijl je in Nothing Dialer bent, gebruiken inkomende oproepen een in-app kaart. De systeempop-up wordt gebruikt op het startscherm of in andere apps.';

  @override
  String get incomingUiStyleFullscreen => 'Volledig scherm';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Beantwoord boven het vergrendelscherm of de huidige app';

  @override
  String get incomingUiStylePopup => 'Pop-up';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Bovenste kaart met opnemen en weigeren';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Volledig scherm op vergrendelscherm';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android moet meldingen op volledig scherm toestaan voor Nothing Dialer, anders bedekken oproepen het vergrendelscherm niet.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Toestaan in Instellingen';

  @override
  String get callDisplaySheetTitle => 'Oproepweergave';

  @override
  String get callDisplayHideNumberSection => 'Nummer verbergen';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Alleen voor opgeslagen contacten. Onbekende nummers tonen nog steeds het nummer.';

  @override
  String get callDisplayHideSimSection => 'Bel-SIM verbergen';

  @override
  String get callDisplayHideNumberIncoming => 'Inkomende oproepen';

  @override
  String get callDisplayHideNumberOutgoing => 'Uitgaande gesprekken';

  @override
  String get callDisplayHideNumberInCall => 'Tijdens gesprek';

  @override
  String get callDisplayHideSimIncoming => 'Inkomende oproepen';

  @override
  String get callDisplayHideSimOutgoing => 'Uitgaande gesprekken';

  @override
  String get callDisplayHideSimInCall => 'Tijdens gesprek';

  @override
  String get defaultSim => 'Standaard simkaart';

  @override
  String get simIconColor => 'Kleuren van SIM-pictogram';

  @override
  String simIconColorFor(String label) {
    return '$label-pictogramkleur';
  }

  @override
  String get simIconColorSubtitle => 'Badge op oproepgeschiedenis';

  @override
  String get simIconColorDefault => 'Thema standaard';

  @override
  String get simIconStyleOutline => 'Overzicht';

  @override
  String get simIconStyleFill => 'Vullen';

  @override
  String get simIconStyleSection => 'Stijl';

  @override
  String get simIconBadgeColor => 'Kleur';

  @override
  String get customSimIconColorPicker =>
      'Aangepaste kleur van het SIM-pictogram';

  @override
  String get askEveryTime => 'Vraag het elke keer';

  @override
  String get askEveryTimeSubtitle => 'Toon SIM-kiezer vóór elk gesprek';

  @override
  String simSlot(int slot) {
    return 'Simkaart $slot';
  }

  @override
  String get noSimCardsFound => 'Geen simkaarten gevonden';

  @override
  String couldNotLoadSims(String error) {
    return 'Kan simkaarten niet laden: $error';
  }

  @override
  String get allFavourites => 'Allemaal favorieten';

  @override
  String get allFavouritesSubtitle =>
      'Opnieuw ordenen, verwijderen en toevoegen uit contacten';

  @override
  String get blockedNumbers => 'Geblokkeerde nummers';

  @override
  String get blockedNumbersSubtitle => 'Nummers bekijken en deblokkeren';

  @override
  String get soundsAndVibration => 'Geluiden en trillingen';

  @override
  String get soundsAndVibrationSubtitle =>
      'Beltoon, trillingen, toetsenbloktonen';

  @override
  String couldNotOpenSettings(String error) {
    return 'Kan instellingen niet openen: $error';
  }

  @override
  String get frequentlyContacted => 'Vaak gecontacteerd';

  @override
  String get numberOfRecords => 'Aantal records';

  @override
  String get timePeriod => 'Tijdsperiode';

  @override
  String get periodLast24Hours => 'Laatste 24 uur';

  @override
  String get periodLast24HoursSubtitle => 'Oproepen van de afgelopen dag';

  @override
  String get periodLast7Days => 'Laatste 7 dagen';

  @override
  String get periodLast7DaysSubtitle => 'Bellen van de afgelopen week';

  @override
  String get periodLast30Days => 'Laatste 30 dagen';

  @override
  String get periodLast30DaysSubtitle => 'Oproepen van de afgelopen maand';

  @override
  String get periodLast12Months => 'Laatste 12 maanden';

  @override
  String get periodLast12MonthsSubtitle => 'Bellen van het afgelopen jaar';

  @override
  String get periodAllTime => 'Altijd';

  @override
  String get periodAllTimeSubtitle => 'Volledige belgeschiedenis';

  @override
  String get frequentMaxOff => 'Uit';

  @override
  String frequentMaxCount(int count) {
    return '$count contacten';
  }

  @override
  String get torchBlink => 'Fakkel knipperen';

  @override
  String get torchIncomingCall => 'Zaklamp voor inkomend gesprek';

  @override
  String get torchOutgoingCall => 'Zaklamp voor uitgaand gesprek';

  @override
  String get torchOngoingCall => 'Lopende oproep fakkel';

  @override
  String get torchIncomingInterval => 'Inkomend knipperinterval';

  @override
  String get torchOutgoingInterval => 'Uitgaand knipperinterval';

  @override
  String get torchOngoingInterval => 'Doorlopend knipperinterval';

  @override
  String get torchOff => 'Uit';

  @override
  String get torchOffIncomingSubtitle => 'Geen zaklamp tijdens het rinkelen';

  @override
  String get torchOffOutgoingSubtitle => 'Geen zaklamp tijdens het bellen';

  @override
  String get torchOffOngoingSubtitle => 'Geen zaklamp tijdens actief gesprek';

  @override
  String get torchFixedInterval => 'Vast interval';

  @override
  String get torchFixedIntervalSubtitle =>
      'Knipper met een ingestelde snelheid';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds knipperen';
  }

  @override
  String get flashlightUnavailable =>
      'Zaklamp niet beschikbaar op dit apparaat';

  @override
  String get glyphLights => 'Glyph-lichten';

  @override
  String get glyphCallingAnimation => 'Glyph-aanroepende animatie';

  @override
  String get glyphOngoingAnimation => 'Glyph lopende oproepanimatie';

  @override
  String get glyphNone => 'Geen';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Schakel Glyph-verlichting uit voor uitgaande oproepen';

  @override
  String get glyphNoneInCallSubtitle =>
      'Schakel Glyph-lichten uit terwijl u actief bent in gesprek';

  @override
  String get glyphBreathProgress => 'Adem en vooruitgang';

  @override
  String get glyphBreathProgressSubtitle =>
      'Lichten ademen terwijl de lijn in de loop van 65 seconden vol raakt';

  @override
  String get glyphAccumulate => 'Accumuleren';

  @override
  String get glyphAccumulateSubtitle =>
      'Accumulerende animatie op lichten C1-C4';

  @override
  String get glyphSingle => 'Enkel';

  @override
  String get glyphSingleSubtitle => 'Enkel licht dat over C1-C4 beweegt';

  @override
  String get glyphBreath => 'Adem';

  @override
  String get glyphBreathSubtitle => 'Kies voor licht en snelheid';

  @override
  String get glyphSteady => 'Stabiel';

  @override
  String get glyphSteadySubtitle => 'Geselecteerde lampen blijven branden';

  @override
  String get breathSettings => 'Ademinstellingen';

  @override
  String get activeLights => 'Actieve lichten';

  @override
  String lightsCount(int count) {
    return '$count lichten';
  }

  @override
  String get speedSettings => 'Snelheidsinstellingen';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms vertraging';
  }

  @override
  String get durationAndSpeed => 'Duur en snelheid';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s duur, ${interval}ms interval';
  }

  @override
  String get cancel => 'Annuleren';

  @override
  String get done => 'Klaar';

  @override
  String get save => 'Redden';

  @override
  String get block => 'Blok';

  @override
  String get delete => 'Verwijderen';

  @override
  String get recents => 'Recent';

  @override
  String get contacts => 'Contacten';

  @override
  String get hideFavouritesOnRecents => 'Verberg favorieten op Recent';

  @override
  String get showFavouritesOnRecents => 'Toon favorieten op Recent';

  @override
  String get ongoingCall => 'Lopende oproep';

  @override
  String get setAsDefaultTitle => 'INSTELLEN ALS\nSTANDAARD';

  @override
  String get setAsDefaultBody =>
      'Om Nothing Dialer te gebruiken, moet deze zijn ingesteld als uw standaard telefoonapp. Hiermee kunt u oproepen beheren, de geschiedenis bekijken en Glyph-animaties gebruiken.';

  @override
  String get setAsDefaultButton => 'ALS STANDAARD INSTELLEN';

  @override
  String get nothingDialerBrand => 'NIETS KIEZER 1';

  @override
  String get favourites => 'Favorieten';

  @override
  String get addFavourite => 'Favoriet toevoegen';

  @override
  String get favouritesDrawerHint =>
      'Gebruik het menu om contacten toe te voegen. Tik buiten de lade of veeg deze dicht. Geef een contactpersoon een ster vanuit de gegevens ervan, of druk lang op een gesprek in Recent.';

  @override
  String get menu => 'Menu';

  @override
  String get noFavouritesYet =>
      'Nog geen favorieten.\nOpen het menu om er een toe te voegen of een contact een ster te geven.';

  @override
  String get contactsPermissionNeeded => 'Toestemming voor contacten vereist';

  @override
  String get chooseContact => 'Kies contactpersoon';

  @override
  String get noPhone => 'Geen telefoon';

  @override
  String get pickNumber => 'Kies nummer';

  @override
  String get contactHasNoPhone => 'Dit contact heeft geen telefoonnummer';

  @override
  String get blockNumber => 'Bloknummer';

  @override
  String get enterPhoneNumber => 'Voer telefoonnummer in';

  @override
  String unblockedDisplay(String display) {
    return 'Gedeblokkeerd $display';
  }

  @override
  String get couldNotUnblockNumber => 'Kan nummer niet deblokkeren';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked geblokkeerd • $matched komt overeen';
  }

  @override
  String get contactsPermissionMissing =>
      'Contactrechten ontbreken. Tik om te repareren.';

  @override
  String get noBlockedNumbers => 'Geen geblokkeerde nummers';

  @override
  String get unknownContact => 'Onbekende contactpersoon';

  @override
  String get unblock => 'Deblokkeren';

  @override
  String get permissionNeeded => 'Toestemming nodig';

  @override
  String get grantPhonePermission =>
      'Geef uw telefoon toestemming om uw belgeschiedenis te bekijken.';

  @override
  String get grantContactsPermission =>
      'Geef contacten toestemming om uw adresboek te bekijken.';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get tryAgain => 'Probeer het opnieuw';

  @override
  String get couldNotLoadContacts => 'Kan contacten niet laden';

  @override
  String get contactsLoadError =>
      'Er is iets misgegaan bij het lezen van uw adresboek.';

  @override
  String get noContactsFound => 'Geen contacten gevonden';

  @override
  String get contactsEmptySubtitle =>
      'Contacten van uw apparaat verschijnen hier.';

  @override
  String get searchContacts => 'Contacten zoeken…';

  @override
  String get searchRecentCalls => 'Zoek naar recente oproepen';

  @override
  String get fromContacts => 'Van contacten';

  @override
  String get recentsSearchSection => 'Recente zoekopdrachten';

  @override
  String get recentsSearchShowContacts => 'Toon contacten in zoekopdracht';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Terwijl u naar Recent zoekt, kunt u ook overeenkomende personen uit uw adresboek weergeven onder de resultaten van de belgeschiedenis.';

  @override
  String get showMailSyncedContacts =>
      'E-mailgesynchroniseerde contacten tonen';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Mensen opnemen die vanuit e-mail zijn toegevoegd zonder telefoonnummer.';

  @override
  String get voiceSearch => 'Gesproken zoekopdracht';

  @override
  String get createNewContact => 'Nieuw contact maken';

  @override
  String callError(String error) {
    return 'Oproepfout: $error';
  }

  @override
  String get noRecentCalls => 'Geen recente oproepen';

  @override
  String get callHistoryEmpty => 'Hier verschijnt uw belgeschiedenis.';

  @override
  String get loadMore => 'Laad meer';

  @override
  String get frequentlyContactedHeader => 'Veel contact gehad';

  @override
  String get recentHistory => 'Recente geschiedenis';

  @override
  String get noFavouritesRecentsHint =>
      'Nog geen favorieten. Geef een contact een ster, druk lang op een oproep of gebruik het tabblad Favorieten.';

  @override
  String get copyNumber => 'Kopieer nummer';

  @override
  String get editNumberBeforeCall => 'Bewerk nummer voordat u belt';

  @override
  String get removeFromFavourites => 'Verwijderen uit favorieten';

  @override
  String get addToFavourites => 'Toevoegen aan favorieten';

  @override
  String get blockNumberQuestion => 'Nummer blokkeren?';

  @override
  String blockNumberConfirm(String number) {
    return 'Je ontvangt geen oproepen of sms-berichten meer van $number.';
  }

  @override
  String get blocked => 'Geblokkeerd';

  @override
  String get couldNotBlock => 'Kon niet blokkeren';

  @override
  String get contactNotOnDevice => 'Contact niet opgeslagen op dit apparaat';

  @override
  String get unblocked => 'Gedeblokkeerd';

  @override
  String get numberCopied => 'Nummer gekopieerd';

  @override
  String get showLess => 'Laat minder zien';

  @override
  String get showAllTimes => 'Toon alle tijden';

  @override
  String mostRecent(String time) {
    return 'Meest recente · $time';
  }

  @override
  String get videoCall => 'Videogesprek';

  @override
  String get couldNotPlaceVideoCall => 'Kan geen videogesprek plaatsen';

  @override
  String get message => 'Bericht';

  @override
  String get couldNotOpenMessaging => 'Kan de berichtenapp niet openen';

  @override
  String get history => 'Geschiedenis';

  @override
  String get viewContact => 'Bekijk contactpersoon';

  @override
  String get addToContact => 'Toevoegen aan contactpersoon';

  @override
  String get callTypeMissed => 'Gemist';

  @override
  String get callTypeRejected => 'Afgewezen';

  @override
  String get callTypeIncoming => 'Inkomend';

  @override
  String get callTypeOutgoing => 'Uitgaand';

  @override
  String get today => 'Vandaag';

  @override
  String get yesterday => 'Gisteren';

  @override
  String get justNow => 'Zojuist';

  @override
  String minutesAgo(int count) {
    return '$count min geleden';
  }

  @override
  String hoursAgo(int count) {
    return '$count uur geleden';
  }

  @override
  String get filterAll => 'Alle';

  @override
  String get filterMissed => 'Gemist';

  @override
  String get filterContacts => 'Contacten';

  @override
  String get filterNonContacts => 'Niet-contacten';

  @override
  String get iconUpdated =>
      'Icoon bijgewerkt. Het kan even duren voordat uw startscherm is vernieuwd.';

  @override
  String get iconSavedRelease =>
      'Keuze opgeslagen. Het startschermpictogram wordt bijgewerkt in releasebuilds.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Kan pictogram niet wijzigen: $error';
  }

  @override
  String get launcherClassicBlack => 'Klassiek (zwart)';

  @override
  String get launcherLight => 'Licht';

  @override
  String get launcherNothingRed => 'Niets rood';

  @override
  String get launcherNothingBlue => 'Nothing blauw';

  @override
  String get launcherNothingGreen => 'Nothing groen';

  @override
  String get launcherSolidGreen => 'Effen groen';

  @override
  String get launcherSolidBlue => 'Effen blauw';

  @override
  String get launcherDarkGrey => 'Donkergrijs';

  @override
  String get launcherCream => 'Room';

  @override
  String get launcherRetroPhone => 'Retro-telefoon';

  @override
  String get launcherRetroPhoneLight => 'Retrotelefoon (licht)';

  @override
  String get voiceSearchUnavailable =>
      'Gesproken zoekopdrachten zijn niet beschikbaar op dit apparaat.';

  @override
  String voiceSearchFailed(String error) {
    return 'Gesproken zoekopdracht mislukt: $error';
  }

  @override
  String get customColor => 'Aangepast';

  @override
  String get selectColor => 'Selecteer kleur';

  @override
  String get reset => 'Opnieuw instellen';

  @override
  String get simPickerTitle => 'Kies SIM';

  @override
  String get simChooseForCall => 'Kies SIM voor dit gesprek';

  @override
  String get defaultSimAsk => 'Vraag het elke keer';

  @override
  String defaultSimFixed(int slot) {
    return 'Simkaart $slot';
  }

  @override
  String get contactDetails => 'Contactgegevens';

  @override
  String get call => 'Telefoongesprek';

  @override
  String get share => 'Deel';

  @override
  String get favourite => 'Favoriet';

  @override
  String get unfavourite => 'Niet favoriet';

  @override
  String get blockContact => 'Contact blokkeren';

  @override
  String get unblockContact => 'Contact deblokkeren';

  @override
  String get deleteContact => 'Contactpersoon verwijderen';

  @override
  String get phone => 'Telefoon';

  @override
  String get email => 'E-mail';

  @override
  String get ringtone => 'Beltoon';

  @override
  String get defaultRingtone => 'Standaard';

  @override
  String get simForContact => 'Simkaart voor dit contact';

  @override
  String get callHistoryTitle => 'Belgeschiedenis';

  @override
  String get noCallsWithNumber => 'Geen oproepen met dit nummer';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Glyph-animatie';

  @override
  String get inCallGlyphAnimationStyle => 'Glyph-animatie tijdens het gesprek';

  @override
  String get recordsOff => 'Uit';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Standaard simkaart';

  @override
  String get nothingPhoneOnly => 'Niets Alleen telefoon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Glyph-functies vereisen een Niets-telefoon';

  @override
  String get custom => 'Aangepast';

  @override
  String presetColorHex(String hex) {
    return 'Voorinstelling · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Aangepast · $hex';
  }

  @override
  String get oneContact => '1 contactpersoon';

  @override
  String upToContacts(int count) {
    return 'Maximaal $count contacten';
  }

  @override
  String get answerButtonTapSubtitle => 'Tik op de knop om te antwoorden';

  @override
  String get filterCalls => 'Filter oproepen';

  @override
  String get filterTooltip => 'Filter';

  @override
  String get settingsTooltip => 'Instellingen';

  @override
  String get filterAllSubtitle => 'Gehele oproeplog';

  @override
  String get filterMissedSubtitle => 'Gemist en afgewezen';

  @override
  String get filterContactsSubtitle =>
      'Oproepen gekoppeld aan een opgeslagen contact';

  @override
  String get filterNonContactsSubtitle => 'Nummers niet in uw adresboek';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Lopend gesprek: $detail';
  }

  @override
  String get defaultSimForCalls => 'Standaard simkaart voor oproepen';

  @override
  String get blinkInterval => 'Knipperinterval';

  @override
  String get close => 'Dichtbij';

  @override
  String get frequentlyContactedInfoBody =>
      'Toont uw meest gebelde telefoonnummers bovenaan het tabblad Recent, op basis van het aantal inkomende, uitgaande, gemiste of afgewezen oproepen die u met elk nummer heeft gehad in de door u gekozen periode.\n\nAantal records: stel deze in op 0 om dit uit te schakelen. Gebruik 1–20 om aan te geven dat er veel topcontacten zijn.\n\nDe tijdsperiode is alleen van toepassing als er minimaal één contactpersoon wordt weergegeven.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count lichten, ${ms}ms snelheid';
  }

  @override
  String get deleteContactQuestion => 'Contactpersoon verwijderen?';

  @override
  String get deleteContactBody =>
      'Dit contact wordt permanent van uw apparaat verwijderd.';

  @override
  String get blockContactQuestion => 'Contact blokkeren?';

  @override
  String get unblockContactQuestion => 'Contact deblokkeren?';

  @override
  String get blockContactBody =>
      'Je ontvangt geen oproepen of sms-berichten meer van dit contact.';

  @override
  String get unblockContactBody =>
      'U ontvangt nu oproepen en sms-berichten van dit contact.';

  @override
  String get contactBlocked => 'Contact geblokkeerd';

  @override
  String get contactUnblocked => 'Contact gedeblokkeerd';

  @override
  String get noPhoneNumbersToBlock => 'Geen telefoonnummers om te blokkeren';

  @override
  String get simSameAsSystem => 'Hetzelfde als systeem';

  @override
  String get simSameAsSystemSubtitle =>
      'Volgt de standaardsimkaart in Instellingen';

  @override
  String get simAskEveryTimeForContact =>
      'Toon altijd SIM-kiezer voor dit contact';

  @override
  String get ringtoneSetForContact =>
      'Ringtone wereldwijd ingesteld voor dit contact';

  @override
  String get ringtoneClearedForContact =>
      'Contactbeltoon opnieuw ingesteld op standaard';

  @override
  String get ringtoneSilent => 'Stil';

  @override
  String failedPickRingtone(String error) {
    return 'Kan beltoon niet kiezen: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Kan beltoon niet instellen: $error';
  }

  @override
  String genericError(String error) {
    return 'Fout: $error';
  }

  @override
  String get noCallHistoryFound => 'Geen oproepgeschiedenis gevonden';

  @override
  String get speedDialVoicemail => 'Snelkiezen: Voicemail';

  @override
  String shareContactSubject(String name) {
    return 'Contactpersoon: $name';
  }

  @override
  String get contactInfo => 'Contactgegevens';

  @override
  String get dontAskAgainSim => 'Vraag het niet opnieuw';

  @override
  String get simDontAskAgainSubtitle =>
      'Gebruik deze simkaart als standaard (wijziging in Instellingen)';

  @override
  String get addContact => 'Contactpersoon toevoegen';

  @override
  String get createContact => 'Contact maken';

  @override
  String get paste => 'Plakken';

  @override
  String get clear => 'Duidelijk';

  @override
  String get returnToCall => 'Terug naar oproep';

  @override
  String get numberOfRecordsTitle => 'Aantal records';

  @override
  String get recordsPickerSubtitle =>
      'Hoeveel vaak gecontacteerde vermeldingen moeten worden weergegeven (0 = uitgeschakeld)';

  @override
  String get torchInfoTitle => 'Zaklamp knippert';

  @override
  String get torchInfoBody =>
      'Knippert de flitser van de camera tijdens inkomende, uitgaande of lopende gesprekken. Onafhankelijk van Glyph-lichten.';

  @override
  String get glyphMapTitle => 'Glyph-indeling';

  @override
  String get glyphMapBody =>
      'Niets Telefoon 1 Glyph LED-zones. Uitgaande en in-call animaties maken gebruik van deze kanalen.';

  @override
  String get answerMethodTitle => 'Antwoordmethode';

  @override
  String get glyphOutgoingCallStyleTitle => 'Uitgaande gespreksstijl';

  @override
  String get glyphInCallAnimationTitle => 'Glyph-animatie tijdens het gesprek';

  @override
  String get themePickerTitle => 'Thema';

  @override
  String get torchIncomingTitle => 'Zaklamp voor inkomend gesprek';

  @override
  String get torchOutgoingTitle => 'Zaklamp voor uitgaand gesprek';

  @override
  String get torchOngoingTitle => 'Lopende oproep fakkel';

  @override
  String get timePeriodTitle => 'Tijdsperiode';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall =>
      'Dit gesprek uit de geschiedenis verwijderen?';

  @override
  String get confirmDeleteAllCalls =>
      'Alle oproepen met dit nummer verwijderen?';

  @override
  String get whatsapp => 'WhatsAppen';

  @override
  String get sendMessage => 'Stuur een bericht';

  @override
  String get addToExistingContactAction => 'Toevoegen aan een contactpersoon';

  @override
  String get mobileLabel => 'Mobiel';

  @override
  String get callingSimForContactTitle => 'Bellen naar SIM voor dit contact';

  @override
  String get contactSettings => 'Contactinstellingen';

  @override
  String get setCallingSim => 'Bel-SIM instellen';

  @override
  String get contactRingtone => 'Contactbeltoon';

  @override
  String get shareContact => 'Deel contact';

  @override
  String get blockNumbers => 'Bloknummers';

  @override
  String get unblockNumbers => 'Deblokkeer nummers';

  @override
  String get connectedApps => 'Verbonden apps';

  @override
  String get simNotSet => 'Niet ingesteld';

  @override
  String get ringtoneDefault => 'Standaard';

  @override
  String get customRingtone => 'Aangepast';

  @override
  String get aboutSection => 'Over';

  @override
  String get aboutFeedbackSection => 'Over & feedback';

  @override
  String get aboutDescription =>
      'Niets Dialer is open source. Als u een ontwikkelaar bent, bent u van harte welkom om de code te verkennen en een bijdrage te leveren.';

  @override
  String get aboutViewSource => 'Bekijk op GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Kan link niet openen';

  @override
  String get reviewSection => 'Beoordeling';

  @override
  String get reviewDescription =>
      'Genieten van niets Dialer? Uw beoordeling op Google Play helpt anderen de app te vinden.';

  @override
  String get reviewRateOnPlay => 'Beoordeel op Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Opent de Play Store-vermelding';

  @override
  String get reviewCouldNotOpen => 'Kan Google Play niet openen';

  @override
  String get breathSpeed => 'Ademsnelheid';

  @override
  String get breathSpeedBlinkHint =>
      'Lager = Knipperen, Hoger = Langzaam ademhalen';

  @override
  String get speedSliderHint => 'Lager = sneller, hoger = langzamer';

  @override
  String get swatchDefault => 'Standaard';

  @override
  String get customAccentColorPicker => 'Aangepaste accentkleur';

  @override
  String get customLightBackgroundPicker => 'Aangepaste lichte achtergrond';

  @override
  String get customDarkBackgroundPicker => 'Aangepaste donkere achtergrond';

  @override
  String get customCallBackgroundPicker => 'Aangepaste oproepachtergrond';

  @override
  String get ongoingCallStyleTitle => 'Doorlopende gespreksstijl';

  @override
  String get glyphMapUnavailable => 'Glyph-kaart niet beschikbaar';

  @override
  String get animationDelayRange => 'Animatievertraging (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Animatievertraging (0,1s - 10s)';

  @override
  String get inCallMute => 'Stom';

  @override
  String get inCallKeypad => 'Toetsenbord';

  @override
  String get inCallSpeaker => 'Spreker';

  @override
  String get inCallMore => 'Meer';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefoon';

  @override
  String get inCallAddCall => 'Voeg oproep toe';

  @override
  String get inCallChangeSim => 'Wijzig simkaart';

  @override
  String get inCallDecline => 'Afwijzen';

  @override
  String get inCallAnswer => 'Antwoord';

  @override
  String get inCallMessage => 'Bericht';

  @override
  String get inCallCalling => 'Roeping…';

  @override
  String get inCallIncoming => 'Inkomend gesprek';

  @override
  String get inCallSelectSim => 'Selecteer SIM…';

  @override
  String get inCallSwitchingSim => 'Van simkaart wisselen...';

  @override
  String get inCallCallEnded => 'Gesprek beëindigd';

  @override
  String inCallCallingVia(String sim) {
    return 'Bellen via $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Bellen via <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Kies SIM voor dit gesprek';

  @override
  String get inCallDragAnswerDecline =>
      'Sleep naar rechts om te antwoorden · Sleep naar links om te weigeren';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobiel $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Huidig)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Bel via <b>$sim</b> vanaf';
  }

  @override
  String get inCallCallFrom => 'Bel van';

  @override
  String get inCallUnknown => 'Onbekend';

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
  String get selectContactRingtone => 'Selecteer contactbeltoon';

  @override
  String get speakToSearchPrompt => 'Spreek om te zoeken';

  @override
  String get phonePermissionRequired => 'Telefoontoestemming vereist';

  @override
  String callFailed(String error) {
    return 'Oproep mislukt: $error';
  }

  @override
  String get callPermissionDenied => 'Oproeptoestemming geweigerd';

  @override
  String get alreadyDefaultDialer => 'Al ingesteld als standaardkiezer';

  @override
  String get resetCustomization => 'Maatwerk opnieuw instellen';

  @override
  String get resetCustomizationSubtitle =>
      'Herstel geselecteerde instellingen naar de standaardwaarden';

  @override
  String get resetCustomizationInfoTitle => 'Wat wordt gereset';

  @override
  String get resetCustomizationInfoBody =>
      'Deze keren terug naar hun standaardwaarden:\n\n• Taal (standaardapparaat)\n• Thema-, achtergrond-, accent- en achtergrondkleuren van oproepen\n• Lettertypen en app-pictogram\n• Kleuren en stijlen van simkaartbadges\n• Antwoordmethode\n• Knipperende zaklamp tijdens gesprekken\n• Glyph-oproepen en animaties tijdens gesprekken\n• Vaak gecontacteerd (aantal en tijdsperiode)\n\nNiet gewijzigd: standaardsimkaart, geblokkeerde nummers, zoeken naar recente nummers en favorieten.';

  @override
  String get resetCustomizationConfirmTitle => 'Maatwerk resetten?';

  @override
  String get resetCustomizationConfirmBody =>
      'Geselecteerde instellingen keren terug naar hun standaardwaarden. Standaardsimkaart, geblokkeerde nummers, recente nummers en favorieten blijven zoals ze zijn.';

  @override
  String get resetCustomizationDone =>
      'Instellingen worden teruggezet naar de standaardwaarden';

  @override
  String get defaultDialerTitle => 'INSTELLEN ALS\nSTANDAARD';

  @override
  String get defaultDialerBody =>
      'Om Nothing Dialer te gebruiken moet deze worden ingesteld als je standaard telefoon-app. Hiermee kun je oproepen beheren, geschiedenis bekijken en Glyph-animaties gebruiken.';

  @override
  String get defaultDialerButton => 'INSTELLEN ALS STANDAARD';

  @override
  String get appIconPickerTitle => 'App-pictogram';

  @override
  String get iconUpdatedApplied =>
      'Pictogram bijgewerkt. Het vernieuwen van je startscherm kan een moment duren.';

  @override
  String get iconUpdatedSaved =>
      'Keuze opgeslagen. Het startschermpictogram wordt bijgewerkt in release-builds.';

  @override
  String get contactAvatarStyleNormal => 'Normaal';

  @override
  String get contactAvatarStyleNothing => 'Nothing-stijl';

  @override
  String contactsCount(int count) {
    return '$count contacten';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count oproepen in geselecteerde periode';
  }

  @override
  String get notifChannelOngoingCalls => 'Lopende gesprekken';

  @override
  String get notifChannelIncomingCalls => 'Inkomende oproepen';

  @override
  String get notifChannelMissedCalls => 'Gemiste oproepen';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Inkomende oproep van $number';
  }

  @override
  String get notifTapToReturn => 'Tik om terug te keren naar het gesprek';

  @override
  String get inCallUnmute => 'Dempen opheffen';

  @override
  String get inCallEnd => 'Beëindigen';

  @override
  String get missedCallSingle => 'Gemiste oproep';

  @override
  String missedCallCount(int count) {
    return '$count gemiste oproepen';
  }

  @override
  String get missedCallBack => 'Terugbellen';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Geef telefoontoestemming om terug te bellen';

  @override
  String get nativeCannotPlaceCall => 'Kan oproep niet plaatsen';

  @override
  String get nativeCallFailedGeneric => 'Oproep mislukt';

  @override
  String get quickReplyInClass => 'In de les';

  @override
  String get quickReplyCallBack => 'Ik bel je terug.';

  @override
  String get quickReplyCallLater => 'Ik bel je later.';

  @override
  String get quickReplyInBus => 'In de bus';

  @override
  String get quickReplyWriteOwn => 'Zelf schrijven...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Geen spraakherkenning geïnstalleerd op dit apparaat. Installeer de Google-app of schakel Device Speech Services in.';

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
