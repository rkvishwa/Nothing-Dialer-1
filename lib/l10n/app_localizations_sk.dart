// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'Nič Dialer';

  @override
  String get settings => 'Nastavenia';

  @override
  String get settingsSearchHint => 'Nastavenia vyhľadávania';

  @override
  String get settingsSearchNoResults => 'Nenašli sa žiadne nastavenia';

  @override
  String get general => 'generál';

  @override
  String get appearanceSection => 'Vzhľad';

  @override
  String get inCallScreenSection => 'Obrazovka počas hovoru';

  @override
  String get simAndCallsSection => 'SIM a hovory';

  @override
  String get callListsSection => 'Zoznamy hovorov';

  @override
  String get contactsAndRecentsSection => 'Kontakty a aktuálne informácie';

  @override
  String get glyphCallingSection => 'Glyph - volanie';

  @override
  String get glyphOngoingSection => 'Glyph - počas hovoru';

  @override
  String get torchIncomingGroup => 'Prichádzajúce';

  @override
  String get torchOutgoingGroup => 'Odchádzajúce';

  @override
  String get torchDuringCallGroup => 'Počas hovoru';

  @override
  String get theme => 'Téma';

  @override
  String get themeSystemDefault => 'Predvolené nastavenie systému';

  @override
  String get themeLight => 'Svetlo';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get themeFollowSystem => 'Postupujte podľa systémových nastavení';

  @override
  String get themeAlwaysLight => 'Vždy používajte svetlú tému';

  @override
  String get themeAlwaysDark => 'Vždy používajte tmavú tému';

  @override
  String get language => 'Jazyk';

  @override
  String get languageDeviceDefault => 'Predvolené nastavenie zariadenia';

  @override
  String get languagePickerTitle => 'Jazyk';

  @override
  String get languageSearchHint => 'Hľadať jazyky';

  @override
  String get font => 'Písmo';

  @override
  String get fontSystem => 'Predvolené nastavenie systému';

  @override
  String get fontNdot => 'nič (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Niektoré písma neobsahujú všetky znakové sústavy. Stiahnite tento balík, aby sa všetky jazyky zobrazovali správne.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Tieto písma sú už v tomto zariadení stiahnuté.';

  @override
  String get fontNotoDownload => 'Viacjazyčné písma';

  @override
  String get fontNotoDownloading => 'Sťahuje sa…';

  @override
  String get fontNotoReady => 'Stiahnuté';

  @override
  String get fontNotoDownloadFailed =>
      'Sťahovanie písma zlyhalo. Skontrolujte pripojenie a skúste to znova.';

  @override
  String get fontNotoUseAfterDownload =>
      'Stiahnite viacjazyčné písma pre plnú podporu jazykov';

  @override
  String get fontPickerTitle => 'Písmo';

  @override
  String get fontPreviewSample => 'Nič Dialer';

  @override
  String get fontAppWide => 'Písmo aplikácie';

  @override
  String get fontApplyTo => 'Použiť na';

  @override
  String get fontApplyEntireApp => 'Celá aplikácia';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Všade rovnaké písmo, vrátane hovoru';

  @override
  String get fontApplyTitlesOnly => 'Názvy a hlavičky';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Len veľké nadpisy a hlavičky sekcií';

  @override
  String get fontApplyCustomize => 'Prispôsobiť';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Vyberte písmo na obrazovke a typ textu';

  @override
  String get fontCustomizeSection => 'Prispôsobiť podľa obrazovky';

  @override
  String get fontCustomizeScreenHint =>
      'Vyberte písmo pre každý štýl textu. Nezmenené štýly používajú písmo aplikácie vyššie.';

  @override
  String get fontResetScreen => 'Resetovať';

  @override
  String get fontUsesAppDefault => 'Rovnaké ako písmo aplikácie';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Vlastné štýly $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'Hovory a ľudia';

  @override
  String get fontCustomizeGroupDialer => 'Dialer';

  @override
  String get fontCustomizeGroupApp => 'Aplikácia a systém';

  @override
  String get fontCustomizeEditScreens => 'Upravte písma na obrazovke';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Klepnite na obrazovku a potom upravte štýly textu';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Obrazovky $count prispôsobené';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Písmo pre $role';
  }

  @override
  String get fontChipSystem => 'Systém';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Názov stránky';

  @override
  String get fontRoleSectionHeader => 'Hlavička sekcie';

  @override
  String get fontRolePrimary => 'Primárny text';

  @override
  String get fontRoleSecondary => 'Sekundárny text';

  @override
  String get fontRoleButton => 'Tlačidlá';

  @override
  String get fontRoleDialKey => 'Klávesy číselnej klávesnice';

  @override
  String get fontSurfaceRecents => 'Nedávne';

  @override
  String get fontSurfaceContacts => 'Kontakty';

  @override
  String get fontSurfaceSettings => 'Nastavenia';

  @override
  String get fontSurfaceDialpad => 'Číselník';

  @override
  String get fontSurfaceShell => 'Navigácia';

  @override
  String get fontSurfaceDefaultDialer => 'Predvolená výzva vytáčania';

  @override
  String get fontSurfaceFavourites => 'Obľúbené';

  @override
  String get fontSurfaceBlocked => 'Blokované čísla';

  @override
  String get fontSurfaceContactDetail => 'Kontaktný údaj';

  @override
  String get fontSurfaceCallHistory => 'História hovorov';

  @override
  String get fontSurfaceSheets => 'Listy a zberače';

  @override
  String get fontSurfaceInCall => 'Obrazovka počas hovoru';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - celá aplikácia';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - len tituly';
  }

  @override
  String get fontSubtitleCustomize => 'Vlastné na obrazovku';

  @override
  String get fontTextSizeSection => 'Veľkosť textu';

  @override
  String get fontTextSizeTitle => 'Tituly';

  @override
  String get fontTextSizeSubtitle => 'titulky';

  @override
  String get fontTextSizeContent => 'Text tela';

  @override
  String get fontTextSizeHint =>
      'Aktuálna veľkosť je v strede. Podľa potreby posuňte menšie alebo väčšie.';

  @override
  String get fontTextSizeDefault => 'Predvolené';

  @override
  String get fontTextSizeCustom => 'Vlastné veľkosti';

  @override
  String get fontTextSizeReset => 'Obnoviť predvolené nastavenie';

  @override
  String get fontTextSizePreviewLabel => 'Ukážka';

  @override
  String get background => 'Pozadie';

  @override
  String get accent => 'Prízvuk';

  @override
  String get lightBackground => 'Svetlé pozadie';

  @override
  String get lightAccent => 'Svetlý akcent';

  @override
  String get darkBackground => 'Tmavé pozadie';

  @override
  String get darkAccent => 'Tmavý prízvuk';

  @override
  String get callBackground => 'Pozadie hovoru';

  @override
  String get contactPhotos => 'Kontaktné fotografie';

  @override
  String get contactPhotoDisplayMode => 'Režim zobrazenia';

  @override
  String get contactPhotoModeOff => 'Vypnuté';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Zobrazovať iba iniciály, žiadne fotografie kontaktov';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Zobrazte fotografie orezané do tvaru v zoznamoch a hovoroch';

  @override
  String get contactPhotoModeFullscreen => 'Celá obrazovka';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Použite fotografiu kontaktu ako pozadie na obrazovkách detailov a počas hovoru';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Pozícia pozadia';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Celá obrazovka';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Fotka vyplní celú obrazovku za obsahom';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Horná oblasť';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Fotka v hornej polovici, menšie priblíženie, viac vidno tvár';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'V strede';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Fotka zvislo vycentrovaná na obrazovke';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Dolná oblasť';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Fotka v dolnej polovici obrazovky';

  @override
  String get contactAvatarShape => 'Tvar avatara';

  @override
  String get contactAvatarShapeSubtitle =>
      'Tvar používaný pre avatarov v kontaktoch, obľúbených a na obrazovke hovoru';

  @override
  String get contactAvatarShapeCircle => 'Kruh';

  @override
  String get contactAvatarShapeRoundedSquare => 'Zaoblený štvorec';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Diamantový';

  @override
  String get contactAvatarShapeHexagon => 'šesťuholník';

  @override
  String get contactAvatarShapeOctagon => 'osemuholník';

  @override
  String get contactAvatarShapeStar => 'Star';

  @override
  String get contactAvatarShapeShield => 'Štít';

  @override
  String get contactAvatarShapePentagon => 'Pentagon';

  @override
  String get recentsContactPhotosSection => 'Nedávne';

  @override
  String get recentsShowContactPhotos => 'Zobraziť fotografie v Nedávnych';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Zobrazte fotografie kontaktov na obrazovke Nedávne. Predvolene vypnuté.';

  @override
  String get recentsAvatarShape => 'Nedávny tvar avatara';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Tvar použitý pre avatarov iba na obrazovke Nedávne';

  @override
  String get contactAvatarSize => 'Veľkosť avatara kontaktu';

  @override
  String get contactAvatarSizeSubtitle =>
      'Veľkosť avatarov v Kontaktoch, Obľúbených a detailoch kontaktu';

  @override
  String get recentsAvatarSize => 'Veľkosť avatara v Posledných';

  @override
  String get recentsAvatarSizeSubtitle => 'Veľkosť avatarov v zozname Posledné';

  @override
  String get openDialpadOnLaunch => 'Pri spustení otvoriť číselník';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Zobraziť číselník pri otvorení aplikácie';

  @override
  String get dialpadDeleteButton => 'Tlačidlo vymazania';

  @override
  String get dialpadDeleteColorDefault => 'Farba motívu';

  @override
  String get dialpadDeleteSize => 'Veľkosť';

  @override
  String get customDialpadDeletePicker => 'Farba tlačidla vymazania';

  @override
  String get contactPhotoPreviewContacts => 'Kontakty';

  @override
  String get contactPhotoPreviewRecents => 'Nedávne';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotografie zobrazené v kontaktoch a nedávnom';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotografie iba v kontaktoch - Nedávne zobrazuje iniciály';

  @override
  String get contactPhotoPickFromGallery => 'Vyberte si z galérie';

  @override
  String get contactPhotoRemove => 'Odstrániť fotografiu';

  @override
  String get contactPhotoUpdated => 'Fotografia kontaktu bola aktualizovaná';

  @override
  String get contactPhotoRemoved => 'Fotografia kontaktu bola odstránená';

  @override
  String get contactPhotoPickError =>
      'Nepodarilo sa aktualizovať fotografiu kontaktu';

  @override
  String get contactPhotoCropTitle => 'Orezať fotografiu';

  @override
  String get contactPhotoCropDone => 'Hotovo';

  @override
  String get contactPhotoCropCancel => 'Zrušiť';

  @override
  String get appIcon => 'Ikona aplikácie';

  @override
  String get answerMethod => 'Spôsob odpovede';

  @override
  String get answerSlide => 'Odpovedzte posunutím';

  @override
  String get answerSlideSubtitle =>
      'Potiahnite prstom doľava/doprava po paneli, ako napríklad Google Phone';

  @override
  String get answerButton => 'Klepnutie na tlačidlo';

  @override
  String get answerButtonSubtitle =>
      'Klepnite na tlačidlá prijatia alebo odmietnutia';

  @override
  String get answerHuawei => 'Huawei štýl';

  @override
  String get answerHuaweiSubtitle =>
      'Ak chcete odpovedať, presuňte kruh na zelený telefón';

  @override
  String get answerHuaweiTileSubtitle =>
      'Huawei - potiahnite na zelenú / červenú';

  @override
  String get answerWithVolumeKey => 'Tlačidlo prijatia';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Tlačidlá hlasitosti prijmú prichádzajúci hovor';

  @override
  String get endCallWithPowerKey => 'Tlačidlo ukončenia hovoru';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Tlačidlo napájania odmietne prichádzajúci hovor alebo ukončí prebiehajúci hovor';

  @override
  String get calling => 'Volanie';

  @override
  String get callDisplay => 'Zobrazenie hovoru';

  @override
  String get callDisplaySubtitleDefault => 'Zobraziť meno a číslo';

  @override
  String get callDisplaySubtitleNameOnlyIncoming =>
      'Meno iba pri prichádzajúcich';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Meno iba na odchádzajúce';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Meno iba počas hovoru';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM skrytá pri prichádzajúcich';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing =>
      'SIM skrytá na odchádzajúcej';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM počas hovoru skrytá';

  @override
  String get incomingUi => 'Prichádzajúci hovor';

  @override
  String get incomingUiSubtitleDefault =>
      'Celá obrazovka pri uzamknutí aj odomknutí';

  @override
  String get incomingUiSheetTitle => 'Prichádzajúci hovor';

  @override
  String get incomingUiWhenLocked => 'Keď je telefón uzamknutý';

  @override
  String get incomingUiWhenUnlocked =>
      'Na domovskej obrazovke alebo v iných aplikáciách';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Keď ste v aplikácii Nothing Dialer, prichádzajúce hovory používajú kartu v aplikácii. Systémové vyskakovacie okno sa používa na domovskej obrazovke alebo v iných aplikáciách.';

  @override
  String get incomingUiStyleFullscreen => 'Celá obrazovka';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Prijať nad uzamknutou obrazovkou alebo aktuálnou aplikáciou';

  @override
  String get incomingUiStylePopup => 'Vyskakovacie okno';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Horná karta s tlačidlami prijať a odmietnuť';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Celá obrazovka na uzamknutej obrazovke';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android musí povoliť oznámenia na celú obrazovku pre Nothing Dialer, inak hovory nezakryjú uzamknutú obrazovku.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Povoliť v Nastaveniach';

  @override
  String get callDisplaySheetTitle => 'Zobrazenie hovoru';

  @override
  String get callDisplayHideNumberSection => 'Skryť číslo';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Len pre uložené kontakty. Neznáme čísla stále zobrazujú číslo.';

  @override
  String get callDisplayHideSimSection => 'Skryť SIM kartu na volanie';

  @override
  String get callDisplayHideNumberIncoming => 'Prichádzajúce hovory';

  @override
  String get callDisplayHideNumberOutgoing => 'Odchádzajúce hovory';

  @override
  String get callDisplayHideNumberInCall => 'Počas hovoru';

  @override
  String get callDisplayHideSimIncoming => 'Prichádzajúce hovory';

  @override
  String get callDisplayHideSimOutgoing => 'Odchádzajúce hovory';

  @override
  String get callDisplayHideSimInCall => 'Počas hovoru';

  @override
  String get defaultSim => 'Predvolená SIM karta';

  @override
  String get simIconColor => 'Farby ikony SIM';

  @override
  String simIconColorFor(String label) {
    return 'Farba ikony $label';
  }

  @override
  String get simIconColorSubtitle => 'Odznak v histórii hovorov';

  @override
  String get simIconColorDefault => 'Predvolená téma';

  @override
  String get simIconStyleOutline => 'Obrys';

  @override
  String get simIconStyleFill => 'Vyplňte';

  @override
  String get simIconStyleSection => 'štýl';

  @override
  String get simIconBadgeColor => 'Farba';

  @override
  String get customSimIconColorPicker => 'Vlastná farba ikony SIM';

  @override
  String get askEveryTime => 'Pýtajte sa zakaždým';

  @override
  String get askEveryTimeSubtitle =>
      'Pred každým hovorom zobraziť výber SIM karty';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Nenašli sa žiadne SIM karty';

  @override
  String couldNotLoadSims(String error) {
    return 'Nepodarilo sa načítať SIM karty: $error';
  }

  @override
  String get allFavourites => 'Všetky obľúbené';

  @override
  String get allFavouritesSubtitle =>
      'Zmeňte poradie, odstráňte a pridajte kontakty';

  @override
  String get blockedNumbers => 'Blokované čísla';

  @override
  String get blockedNumbersSubtitle => 'Zobrazte a odblokujte čísla';

  @override
  String get soundsAndVibration => 'Zvuky a vibrácie';

  @override
  String get soundsAndVibrationSubtitle =>
      'Vyzváňací tón, vibrácie, tóny číselníka';

  @override
  String couldNotOpenSettings(String error) {
    return 'Nepodarilo sa otvoriť nastavenia: $error';
  }

  @override
  String get frequentlyContacted => 'Často kontaktovaní';

  @override
  String get numberOfRecords => 'Počet záznamov';

  @override
  String get timePeriod => 'Časové obdobie';

  @override
  String get periodLast24Hours => 'Posledných 24 hodín';

  @override
  String get periodLast24HoursSubtitle => 'Hovory z minulého dňa';

  @override
  String get periodLast7Days => 'Posledných 7 dní';

  @override
  String get periodLast7DaysSubtitle => 'Hovory z minulého týždňa';

  @override
  String get periodLast30Days => 'Posledných 30 dní';

  @override
  String get periodLast30DaysSubtitle => 'Hovory za posledný mesiac';

  @override
  String get periodLast12Months => 'Posledných 12 mesiacov';

  @override
  String get periodLast12MonthsSubtitle => 'Hovory z minulého roka';

  @override
  String get periodAllTime => 'Celý čas';

  @override
  String get periodAllTimeSubtitle => 'Celá história hovorov';

  @override
  String get frequentMaxOff => 'Vypnuté';

  @override
  String frequentMaxCount(int count) {
    return '$count kontaktov';
  }

  @override
  String get torchBlink => 'Baterka Blink';

  @override
  String get torchIncomingCall => 'Baterka na prichádzajúce hovory';

  @override
  String get torchOutgoingCall => 'Baterka na odchádzajúci hovor';

  @override
  String get torchOngoingCall => 'Baterka na trvalé volanie';

  @override
  String get torchIncomingInterval => 'Interval prichádzajúceho žmurkania';

  @override
  String get torchOutgoingInterval => 'Interval odchádzajúceho blikania';

  @override
  String get torchOngoingInterval => 'Prebiehajúci interval blikania';

  @override
  String get torchOff => 'Vypnuté';

  @override
  String get torchOffIncomingSubtitle => 'Žiadna baterka počas zvonenia';

  @override
  String get torchOffOutgoingSubtitle => 'Žiadna baterka pri vytáčaní';

  @override
  String get torchOffOngoingSubtitle => 'Žiadna baterka počas aktívneho hovoru';

  @override
  String get torchFixedInterval => 'Pevný interval';

  @override
  String get torchFixedIntervalSubtitle => 'Blikanie nastavenou rýchlosťou';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds blikať';
  }

  @override
  String get flashlightUnavailable =>
      'Baterka nie je na tomto zariadení k dispozícii';

  @override
  String get glyphLights => 'Svetlá glyfov';

  @override
  String get glyphCallingAnimation => 'Animácia volania glyfov';

  @override
  String get glyphOngoingAnimation => 'Animácia prebiehajúceho hovoru glyfov';

  @override
  String get glyphNone => 'žiadne';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Vypnite svetlá Glyph pre odchádzajúce hovory';

  @override
  String get glyphNoneInCallSubtitle =>
      'Počas aktívneho hovoru vypnite svetlá Glyph';

  @override
  String get glyphBreathProgress => 'Breath & Progress';

  @override
  String get glyphBreathProgressSubtitle =>
      'Svetlá dýchajú, zatiaľ čo linka sa zapĺňa viac ako 65 s';

  @override
  String get glyphAccumulate => 'Akumulovať';

  @override
  String get glyphAccumulateSubtitle =>
      'Hromadiaca sa animácia na svetlách C1-C4';

  @override
  String get glyphSingle => 'Slobodný';

  @override
  String get glyphSingleSubtitle => 'Jediné svetlo pohybujúce sa cez C1-C4';

  @override
  String get glyphBreath => 'Dych';

  @override
  String get glyphBreathSubtitle => 'Vyberte svetlá a rýchlosť';

  @override
  String get glyphSteady => 'Stabilný';

  @override
  String get glyphSteadySubtitle => 'Vybrané svetlá zostanú svietiť';

  @override
  String get breathSettings => 'Nastavenia dychu';

  @override
  String get activeLights => 'Aktívne svetlá';

  @override
  String lightsCount(int count) {
    return '$count svieti';
  }

  @override
  String get speedSettings => 'Nastavenia rýchlosti';

  @override
  String speedSettingsDelay(int ms) {
    return 'Oneskorenie ${ms}ms';
  }

  @override
  String get durationAndSpeed => 'Trvanie a rýchlosť';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return 'Trvanie ${duration}s, interval ${interval}ms';
  }

  @override
  String get cancel => 'Zrušiť';

  @override
  String get done => 'Hotovo';

  @override
  String get save => 'Uložiť';

  @override
  String get block => 'Blokovať';

  @override
  String get delete => 'Odstrániť';

  @override
  String get recents => 'Nedávne';

  @override
  String get contacts => 'Kontakty';

  @override
  String get hideFavouritesOnRecents =>
      'Skryť obľúbené položky v sekcii Nedávne';

  @override
  String get showFavouritesOnRecents => 'Zobraziť obľúbené v Nedávnych';

  @override
  String get ongoingCall => 'Prebiehajúci hovor';

  @override
  String get setAsDefaultTitle => 'NASTAVIŤ AKO\nDEFAULT';

  @override
  String get setAsDefaultBody =>
      'Ak chcete používať program Nothing Dialer, musíte ho nastaviť ako predvolenú aplikáciu pre telefón. To vám umožní spravovať hovory, prezerať históriu a používať animácie glyfov.';

  @override
  String get setAsDefaultButton => 'NASTAVIŤ AKO VÝCHOZÍ';

  @override
  String get nothingDialerBrand => 'NIČ DIALER 1';

  @override
  String get favourites => 'Obľúbené';

  @override
  String get addFavourite => 'Pridať obľúbené';

  @override
  String get favouritesDrawerHint =>
      'Pomocou ponuky pridajte kontakty. Klepnite mimo zásuvky alebo ju zatvorte potiahnutím. Označte kontakt hviezdičkou z jeho podrobností alebo dlho stlačte hovor v časti Nedávne.';

  @override
  String get menu => 'Menu';

  @override
  String get noFavouritesYet =>
      'Zatiaľ žiadne obľúbené.\nOtvorte ponuku a pridajte kontakt alebo hviezdičkou.';

  @override
  String get contactsPermissionNeeded => 'Vyžaduje sa povolenie kontaktov';

  @override
  String get chooseContact => 'Vyberte kontakt';

  @override
  String get noPhone => 'Žiadny telefón';

  @override
  String get pickNumber => 'Vyberte číslo';

  @override
  String get contactHasNoPhone => 'Tento kontakt nemá žiadne telefónne číslo';

  @override
  String get blockNumber => 'Číslo bloku';

  @override
  String get enterPhoneNumber => 'Zadajte telefónne číslo';

  @override
  String unblockedDisplay(String display) {
    return 'Odblokované $display';
  }

  @override
  String get couldNotUnblockNumber => 'Číslo sa nepodarilo odblokovať';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked blokovaných • $matched zhodných';
  }

  @override
  String get contactsPermissionMissing =>
      'Chýba povolenie na kontakty. Opravte klepnutím.';

  @override
  String get noBlockedNumbers => 'Žiadne blokované čísla';

  @override
  String get unknownContact => 'Neznámy kontakt';

  @override
  String get unblock => 'Odblokovať';

  @override
  String get permissionNeeded => 'Vyžaduje sa povolenie';

  @override
  String get grantPhonePermission =>
      'Udeľte telefónu povolenie na zobrazenie histórie hovorov.';

  @override
  String get grantContactsPermission =>
      'Udeľte kontaktom povolenie na zobrazenie vášho adresára.';

  @override
  String get openSettings => 'Otvorte Nastavenia';

  @override
  String get tryAgain => 'Skúste to znova';

  @override
  String get couldNotLoadContacts => 'Kontakty sa nepodarilo načítať';

  @override
  String get contactsLoadError =>
      'Pri čítaní vášho adresára sa vyskytla chyba.';

  @override
  String get noContactsFound => 'Nenašli sa žiadne kontakty';

  @override
  String get contactsEmptySubtitle =>
      'Tu sa zobrazia kontakty z vášho zariadenia.';

  @override
  String get searchContacts => 'Hľadať kontakty…';

  @override
  String get searchRecentCalls => 'Vyhľadajte posledné hovory';

  @override
  String get fromContacts => 'Z kontaktov';

  @override
  String get recentsSearchSection => 'Nedávne vyhľadávanie';

  @override
  String get recentsSearchShowContacts => 'Zobraziť kontakty vo vyhľadávaní';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Pri vyhľadávaní Nedávne môžete pod výsledkami histórie hovorov zobraziť aj zhodných ľudí z vášho adresára.';

  @override
  String get showMailSyncedContacts =>
      'Zobraziť kontakty synchronizované s poštou';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Zahrnúť ľudí pridaných z e-mailu bez telefónneho čísla.';

  @override
  String get voiceSearch => 'Hlasové vyhľadávanie';

  @override
  String get createNewContact => 'Vytvorte nový kontakt';

  @override
  String callError(String error) {
    return 'Chyba hovoru: $error';
  }

  @override
  String get noRecentCalls => 'Žiadne nedávne hovory';

  @override
  String get callHistoryEmpty => 'Tu sa zobrazí vaša história hovorov.';

  @override
  String get loadMore => 'Načítať viac';

  @override
  String get frequentlyContactedHeader => 'Často kontaktovaní';

  @override
  String get recentHistory => 'Nedávna história';

  @override
  String get noFavouritesRecentsHint =>
      'Zatiaľ žiadne obľúbené. Označte kontakt hviezdičkou, dlho stlačte hovor alebo použite kartu Obľúbené.';

  @override
  String get copyNumber => 'Kopírovať číslo';

  @override
  String get editNumberBeforeCall => 'Pred hovorom upravte číslo';

  @override
  String get removeFromFavourites => 'Odstrániť z obľúbených';

  @override
  String get addToFavourites => 'Pridať k obľúbeným';

  @override
  String get blockNumberQuestion => 'Číslo bloku?';

  @override
  String blockNumberConfirm(String number) {
    return 'Od $number už nebudete dostávať hovory ani SMS.';
  }

  @override
  String get blocked => 'Zablokované';

  @override
  String get couldNotBlock => 'Nepodarilo sa zablokovať';

  @override
  String get contactNotOnDevice => 'Kontakt nie je v tomto zariadení uložený';

  @override
  String get unblocked => 'Odblokované';

  @override
  String get numberCopied => 'Číslo bolo skopírované';

  @override
  String get showLess => 'Ukážte menej';

  @override
  String get showAllTimes => 'Zobraziť všetky časy';

  @override
  String mostRecent(String time) {
    return 'Najnovšie · $time';
  }

  @override
  String get videoCall => 'Videohovor';

  @override
  String get couldNotPlaceVideoCall => 'Nepodarilo sa uskutočniť videohovor';

  @override
  String get message => 'Správa';

  @override
  String get couldNotOpenMessaging =>
      'Nepodarilo sa otvoriť aplikáciu na odosielanie správ';

  @override
  String get history => 'História';

  @override
  String get viewContact => 'Zobraziť kontakt';

  @override
  String get addToContact => 'Pridať do kontaktu';

  @override
  String get callTypeMissed => 'Zmeškané';

  @override
  String get callTypeRejected => 'Odmietnuté';

  @override
  String get callTypeIncoming => 'Prichádzajúce';

  @override
  String get callTypeOutgoing => 'Odchádzajúce';

  @override
  String get today => 'Dnes';

  @override
  String get yesterday => 'včera';

  @override
  String get justNow => 'Práve teraz';

  @override
  String minutesAgo(int count) {
    return 'Pred $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'Pred $count hod';
  }

  @override
  String get filterAll => 'Všetky';

  @override
  String get filterMissed => 'Zmeškané';

  @override
  String get filterContacts => 'Kontakty';

  @override
  String get filterNonContacts => 'Nekontaktné';

  @override
  String get iconUpdated =>
      'Ikona bola aktualizovaná. Obnovenie vašej domovskej obrazovky môže chvíľu trvať.';

  @override
  String get iconSavedRelease =>
      'Voľba uložená. Ikona domovskej obrazovky sa aktualizuje vo verziách vydania.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Ikonu sa nepodarilo zmeniť: $error';
  }

  @override
  String get launcherClassicBlack => 'Klasické (čierne)';

  @override
  String get launcherLight => 'Svetlo';

  @override
  String get launcherNothingRed => 'Nič červené';

  @override
  String get launcherNothingBlue => 'Nothing modrá';

  @override
  String get launcherNothingGreen => 'Nothing zelená';

  @override
  String get launcherSolidGreen => 'Jednofarebná zelená';

  @override
  String get launcherSolidBlue => 'Jednofarebná modrá';

  @override
  String get launcherDarkGrey => 'Tmavosivá';

  @override
  String get launcherCream => 'Krém';

  @override
  String get launcherRetroPhone => 'Retro telefón';

  @override
  String get launcherRetroPhoneLight => 'Retro telefón (svetlý)';

  @override
  String get voiceSearchUnavailable =>
      'Hlasové vyhľadávanie nie je na tomto zariadení k dispozícii.';

  @override
  String voiceSearchFailed(String error) {
    return 'Hlasové vyhľadávanie zlyhalo: $error';
  }

  @override
  String get customColor => 'Vlastné';

  @override
  String get selectColor => 'Vyberte farbu';

  @override
  String get reset => 'Resetovať';

  @override
  String get simPickerTitle => 'Vyberte SIM';

  @override
  String get simChooseForCall => 'Vyberte SIM pre tento hovor';

  @override
  String get defaultSimAsk => 'Pýtajte sa zakaždým';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Kontaktné údaje';

  @override
  String get call => 'Zavolajte';

  @override
  String get share => 'zdieľať';

  @override
  String get favourite => 'Obľúbené';

  @override
  String get unfavourite => 'Neobľúbené';

  @override
  String get blockContact => 'Blokovať kontakt';

  @override
  String get unblockContact => 'Odblokujte kontakt';

  @override
  String get deleteContact => 'Odstrániť kontakt';

  @override
  String get phone => 'Telefón';

  @override
  String get email => 'Email';

  @override
  String get ringtone => 'Vyzváňací tón';

  @override
  String get defaultRingtone => 'Predvolené';

  @override
  String get simForContact => 'SIM pre tento kontakt';

  @override
  String get callHistoryTitle => 'História hovorov';

  @override
  String get noCallsWithNumber => 'Žiadne hovory s týmto číslom';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animácia glyfov';

  @override
  String get inCallGlyphAnimationStyle => 'Animácia glyfov počas hovoru';

  @override
  String get recordsOff => 'Vypnuté';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Predvolená SIM karta';

  @override
  String get nothingPhoneOnly => 'Nič Len telefón';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Funkcie glyfov vyžadujú telefón Nothing';

  @override
  String get custom => 'Vlastné';

  @override
  String presetColorHex(String hex) {
    return 'Prednastavené · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Vlastné · $hex';
  }

  @override
  String get oneContact => '1 kontakt';

  @override
  String upToContacts(int count) {
    return 'Až $count kontaktov';
  }

  @override
  String get answerButtonTapSubtitle => 'Klepnutím na tlačidlo odpoviete';

  @override
  String get filterCalls => 'Filtrovať hovory';

  @override
  String get filterTooltip => 'Filter';

  @override
  String get settingsTooltip => 'Nastavenia';

  @override
  String get filterAllSubtitle => 'Celý denník hovorov';

  @override
  String get filterMissedSubtitle => 'Zmeškané a odmietnuté';

  @override
  String get filterContactsSubtitle => 'Hovory priradené k uloženému kontaktu';

  @override
  String get filterNonContactsSubtitle => 'Čísla nie sú vo vašom adresári';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Prebiehajúci hovor: $detail';
  }

  @override
  String get defaultSimForCalls => 'Predvolená SIM karta pre hovory';

  @override
  String get blinkInterval => 'Interval blikania';

  @override
  String get close => 'Zavrieť';

  @override
  String get frequentlyContactedInfoBody =>
      'Zobrazuje najčastejšie volané telefónne čísla v hornej časti karty Nedávne na základe toho, koľko prichádzajúcich, odchádzajúcich, zmeškaných alebo odmietnutých hovorov ste mali s každým číslom vo vybratom časovom období.\n\nPočet záznamov: nastavenie na 0 vypnete. Použite 1–20, aby ste ukázali, že veľa hlavných kontaktov.\n\nČasové obdobie platí len vtedy, keď je zobrazený aspoň jeden kontakt.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count svieti, ${ms}ms rýchlosť';
  }

  @override
  String get deleteContactQuestion => 'Odstrániť kontakt?';

  @override
  String get deleteContactBody =>
      'Tento kontakt bude natrvalo odstránený z vášho zariadenia.';

  @override
  String get blockContactQuestion => 'Blokovať kontakt?';

  @override
  String get unblockContactQuestion => 'Odblokovať kontakt?';

  @override
  String get blockContactBody =>
      'Od tohto kontaktu už nebudete dostávať hovory ani SMS.';

  @override
  String get unblockContactBody =>
      'Od tohto kontaktu začnete prijímať hovory a SMS.';

  @override
  String get contactBlocked => 'Kontakt je zablokovaný';

  @override
  String get contactUnblocked => 'Kontakt je odblokovaný';

  @override
  String get noPhoneNumbersToBlock => 'Žiadne telefónne čísla na blokovanie';

  @override
  String get simSameAsSystem => 'Rovnako ako systém';

  @override
  String get simSameAsSystemSubtitle =>
      'Nasleduje predvolená SIM v Nastaveniach';

  @override
  String get simAskEveryTimeForContact =>
      'Vždy zobraziť výber SIM karty pre tento kontakt';

  @override
  String get ringtoneSetForContact =>
      'Tón zvonenia nastavený globálne pre tento kontakt';

  @override
  String get ringtoneClearedForContact =>
      'Zvonenie kontaktu bolo obnovené na predvolené';

  @override
  String get ringtoneSilent => 'Tichý';

  @override
  String failedPickRingtone(String error) {
    return 'Nepodarilo sa vybrať vyzváňací tón: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Nepodarilo sa nastaviť vyzváňací tón: $error';
  }

  @override
  String genericError(String error) {
    return 'Chyba: $error';
  }

  @override
  String get noCallHistoryFound => 'Nenašla sa žiadna história hovorov';

  @override
  String get speedDialVoicemail => 'Rýchla voľba: Hlasová schránka';

  @override
  String shareContactSubject(String name) {
    return 'Kontakt: $name';
  }

  @override
  String get contactInfo => 'Kontaktné údaje';

  @override
  String get dontAskAgainSim => 'Už sa nepýtaj';

  @override
  String get simDontAskAgainSubtitle =>
      'Použiť túto SIM ako predvolenú (zmena v Nastaveniach)';

  @override
  String get addContact => 'Pridať kontakt';

  @override
  String get createContact => 'Vytvorte kontakt';

  @override
  String get paste => 'Prilepiť';

  @override
  String get clear => 'Jasné';

  @override
  String get returnToCall => 'Vráťte sa k hovoru';

  @override
  String get numberOfRecordsTitle => 'Počet záznamov';

  @override
  String get recordsPickerSubtitle =>
      'Koľko často kontaktovaných záznamov sa má zobraziť (0 = vypnuté)';

  @override
  String get torchInfoTitle => 'Baterka bliká';

  @override
  String get torchInfoBody =>
      'Bliká bleskom fotoaparátu počas prichádzajúcich, odchádzajúcich alebo prebiehajúcich hovorov. Nezávislé od svetiel Glyph.';

  @override
  String get glyphMapTitle => 'Rozloženie glyfov';

  @override
  String get glyphMapBody =>
      'Nič Telefón 1 Glyph LED zóny. Odchádzajúce animácie a animácie počas hovoru používajú tieto kanály.';

  @override
  String get answerMethodTitle => 'Spôsob odpovede';

  @override
  String get glyphOutgoingCallStyleTitle => 'Štýl odchádzajúceho hovoru';

  @override
  String get glyphInCallAnimationTitle => 'Animácia glyfov počas hovoru';

  @override
  String get themePickerTitle => 'Téma';

  @override
  String get torchIncomingTitle => 'Baterka na prichádzajúce hovory';

  @override
  String get torchOutgoingTitle => 'Baterka na odchádzajúci hovor';

  @override
  String get torchOngoingTitle => 'Baterka na trvalé volanie';

  @override
  String get timePeriodTitle => 'Časové obdobie';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Odstrániť tento hovor z histórie?';

  @override
  String get confirmDeleteAllCalls => 'Odstrániť všetky hovory s týmto číslom?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Pošlite správu';

  @override
  String get addToExistingContactAction => 'Pridať ku kontaktu';

  @override
  String get mobileLabel => 'Mobil';

  @override
  String get callingSimForContactTitle =>
      'Volanie na SIM kartu pre tento kontakt';

  @override
  String get contactSettings => 'Nastavenia kontaktu';

  @override
  String get setCallingSim => 'Nastavte SIM kartu na volanie';

  @override
  String get contactRingtone => 'Vyzváňací tón kontaktu';

  @override
  String get shareContact => 'Zdieľať kontakt';

  @override
  String get blockNumbers => 'Blokové čísla';

  @override
  String get unblockNumbers => 'Odblokujte čísla';

  @override
  String get connectedApps => 'Pripojené aplikácie';

  @override
  String get simNotSet => 'Nie je nastavené';

  @override
  String get ringtoneDefault => 'Predvolené';

  @override
  String get customRingtone => 'Vlastné';

  @override
  String get aboutSection => 'O';

  @override
  String get aboutFeedbackSection => 'Informácie a spätná väzba';

  @override
  String get aboutDescription =>
      'Nič Dialer je open source. Ak ste vývojár, môžete preskúmať kód a prispieť.';

  @override
  String get aboutViewSource => 'Zobraziť na GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Odkaz sa nepodarilo otvoriť';

  @override
  String get reviewSection => 'recenzia';

  @override
  String get reviewDescription =>
      'Páči sa vám program Nothing Dialer? Vaše hodnotenie na Google Play pomôže ostatným nájsť aplikáciu.';

  @override
  String get reviewRateOnPlay => 'Ohodnoťte na Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Otvorí záznam v Obchode Play';

  @override
  String get reviewCouldNotOpen => 'Službu Google Play sa nepodarilo otvoriť';

  @override
  String get breathSpeed => 'Rýchlosť dychu';

  @override
  String get breathSpeedBlinkHint =>
      'Nižšie = žmurknutie, vyššie = pomalé dýchanie';

  @override
  String get speedSliderHint => 'Nižšie = rýchlejšie, vyššie = pomalšie';

  @override
  String get swatchDefault => 'Predvolené';

  @override
  String get customAccentColorPicker => 'Vlastná akcentová farba';

  @override
  String get customLightBackgroundPicker => 'Vlastné svetlé pozadie';

  @override
  String get customDarkBackgroundPicker => 'Vlastné tmavé pozadie';

  @override
  String get customCallBackgroundPicker => 'Vlastné pozadie hovoru';

  @override
  String get ongoingCallStyleTitle => 'Štýl prebiehajúceho hovoru';

  @override
  String get glyphMapUnavailable => 'Mapa symbolov nie je k dispozícii';

  @override
  String get animationDelayRange => 'Oneskorenie animácie (1 s – 10 s)';

  @override
  String get animationDelayRangeSingle => 'Oneskorenie animácie (0,1 s – 10 s)';

  @override
  String get inCallMute => 'Stlmiť';

  @override
  String get inCallKeypad => 'Klávesnica';

  @override
  String get inCallSpeaker => 'Hovorca';

  @override
  String get inCallMore => 'Viac';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefón';

  @override
  String get inCallAddCall => 'Pridať hovor';

  @override
  String get inCallChangeSim => 'Zmeniť SIM';

  @override
  String get inCallDecline => 'Odmietnuť';

  @override
  String get inCallAnswer => 'Odpoveď';

  @override
  String get inCallMessage => 'Správa';

  @override
  String get inCallCalling => 'Volá sa…';

  @override
  String get inCallIncoming => 'Prichádzajúci hovor';

  @override
  String get inCallSelectSim => 'Vyberte SIM…';

  @override
  String get inCallSwitchingSim => 'Prepína sa SIM karta…';

  @override
  String get inCallCallEnded => 'Hovor bol ukončený';

  @override
  String inCallCallingVia(String sim) {
    return 'Volanie cez $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Volanie cez <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Vyberte SIM pre tento hovor';

  @override
  String get inCallDragAnswerDecline =>
      'Potiahnutím doprava prijmite · Potiahnutím doľava odmietnete';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (aktuálne)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Volajte cez <b>$sim</b> od';
  }

  @override
  String get inCallCallFrom => 'Volať z';

  @override
  String get inCallUnknown => 'Neznámy';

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
  String get selectContactRingtone => 'Vyberte vyzváňací tón kontaktu';

  @override
  String get speakToSearchPrompt => 'Hľadajte hovorením';

  @override
  String get phonePermissionRequired => 'Vyžaduje sa povolenie telefónu';

  @override
  String callFailed(String error) {
    return 'Hovor zlyhal: $error';
  }

  @override
  String get callPermissionDenied => 'Povolenie na hovor bolo odmietnuté';

  @override
  String get alreadyDefaultDialer => 'Už je nastavený ako predvolený číselník';

  @override
  String get resetCustomization => 'Obnoviť prispôsobenie';

  @override
  String get resetCustomizationSubtitle =>
      'Obnovte vybraté nastavenia na predvolené hodnoty';

  @override
  String get resetCustomizationInfoTitle => 'Čo sa resetuje';

  @override
  String get resetCustomizationInfoBody =>
      'Tieto sa vrátia na predvolené hodnoty:\n\n• Jazyk (predvolené nastavenie zariadenia)\n• Téma, pozadie, zvýraznenie a farby pozadia hovoru\n• Písma a ikona aplikácie\n• Farby a štýly odznaku SIM\n• Spôsob odpovedania\n• Blikanie baterky počas hovorov\n• Volanie s glyfom a počas hovoru < animácie\n• Počet a častý interval> blokovanie SIM karty, počet kontaktov, počet kontaktov. čísla, posledné vyhľadávanie a obľúbené položky.';

  @override
  String get resetCustomizationConfirmTitle => 'Obnoviť prispôsobenie?';

  @override
  String get resetCustomizationConfirmBody =>
      'Vybrané nastavenia sa vrátia na predvolené hodnoty. Predvolená SIM karta, blokované čísla, posledné a obľúbené položky zostanú tak, ako sú.';

  @override
  String get resetCustomizationDone =>
      'Nastavenia sa obnovia na predvolené hodnoty';

  @override
  String get defaultDialerTitle => 'NASTAVIŤ AKO\nPREDVOLENÚ';

  @override
  String get defaultDialerBody =>
      'Ak chcete používať Nothing Dialer, musí byť nastavená ako predvolená aplikácia telefónu. Umožní vám to spravovať hovory, prezerať históriu a používať animácie Glyph.';

  @override
  String get defaultDialerButton => 'NASTAVIŤ AKO PREDVOLENÚ';

  @override
  String get appIconPickerTitle => 'Ikona aplikácie';

  @override
  String get iconUpdatedApplied =>
      'Ikona aktualizovaná. Obnovenie domovskej obrazovky môže chvíľu trvať.';

  @override
  String get iconUpdatedSaved =>
      'Voľba uložená. Ikona domovskej obrazovky sa aktualizuje vo finálnych zostavách.';

  @override
  String get contactAvatarStyleNormal => 'Normálny';

  @override
  String get contactAvatarStyleNothing => 'Štýl Nothing';

  @override
  String contactsCount(int count) {
    return '$count kontaktov';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count hovorov vo vybranom období';
  }

  @override
  String get notifChannelOngoingCalls => 'Prebiehajúce hovory';

  @override
  String get notifChannelIncomingCalls => 'Prichádzajúce hovory';

  @override
  String get notifChannelMissedCalls => 'Zmeškané hovory';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Prichádzajúci hovor od $number';
  }

  @override
  String get notifTapToReturn => 'Klepnutím sa vrátite k hovoru';

  @override
  String get inCallUnmute => 'Zrušiť stlmenie';

  @override
  String get inCallEnd => 'Ukončiť';

  @override
  String get missedCallSingle => 'Zmeškaný hovor';

  @override
  String missedCallCount(int count) {
    return '$count zmeškaných hovorov';
  }

  @override
  String get missedCallBack => 'Zavolať späť';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Udeľte povolenie telefónu na spätné zavolanie';

  @override
  String get nativeCannotPlaceCall => 'Nedá sa uskutočniť hovor';

  @override
  String get nativeCallFailedGeneric => 'Hovor zlyhal';

  @override
  String get quickReplyInClass => 'Na hodine';

  @override
  String get quickReplyCallBack => 'Zavolám vám späť.';

  @override
  String get quickReplyCallLater => 'Zavolám vám neskôr.';

  @override
  String get quickReplyInBus => 'V autobuse';

  @override
  String get quickReplyWriteOwn => 'Napísať vlastnú...';

  @override
  String get nativeNoSpeechRecognizer =>
      'V tomto zariadení nie je nainštalované rozpoznávanie reči. Nainštalujte aplikáciu Google alebo povoľte Device Speech Services.';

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
