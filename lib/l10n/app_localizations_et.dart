// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Ei midagi Helistaja';

  @override
  String get settings => 'Seaded';

  @override
  String get settingsSearchHint => 'Otsinguseaded';

  @override
  String get settingsSearchNoResults => 'Seadeid ei leitud';

  @override
  String get general => 'Kindral';

  @override
  String get appearanceSection => 'Välimus';

  @override
  String get inCallScreenSection => 'Kõne ajal ekraan';

  @override
  String get simAndCallsSection => 'SIM ja kõned';

  @override
  String get callListsSection => 'Kõnenimekirjad';

  @override
  String get contactsAndRecentsSection => 'Kontaktid ja hiljutised';

  @override
  String get glyphCallingSection => 'Glyph - helistamine';

  @override
  String get glyphOngoingSection => 'Glyph – kõne ajal';

  @override
  String get torchIncomingGroup => 'Sissetulevad';

  @override
  String get torchOutgoingGroup => 'Väljuv';

  @override
  String get torchDuringCallGroup => 'Kõne ajal';

  @override
  String get theme => 'Teema';

  @override
  String get themeSystemDefault => 'Süsteemi vaikeseade';

  @override
  String get themeLight => 'Valgus';

  @override
  String get themeDark => 'Tume';

  @override
  String get themeFollowSystem => 'Järgige süsteemi sätteid';

  @override
  String get themeAlwaysLight => 'Kasutage alati heledat teemat';

  @override
  String get themeAlwaysDark => 'Kasutage alati tumedat teemat';

  @override
  String get language => 'Keel';

  @override
  String get languageDeviceDefault => 'Seadme vaikeseade';

  @override
  String get languagePickerTitle => 'Keel';

  @override
  String get languageSearchHint => 'Otsi keeli';

  @override
  String get font => 'Font';

  @override
  String get fontSystem => 'Süsteemi vaikeseade';

  @override
  String get fontNdot => 'Mitte midagi (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Mõned fondid ei sisalda kõiki kirjasüsteeme. Laadige see pakett alla, et kõik keeled kuvataks õigesti.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Need fondid on sellesse seadmesse juba alla laaditud.';

  @override
  String get fontNotoDownload => 'Mitmekeelsed fondid';

  @override
  String get fontNotoDownloading => 'Allalaadimine…';

  @override
  String get fontNotoReady => 'Alla laaditud';

  @override
  String get fontNotoDownloadFailed =>
      'Fondi allalaadimine ebaõnnestus. Kontrollige ühendust ja proovige uuesti.';

  @override
  String get fontNotoUseAfterDownload =>
      'Laadige alla mitmekeelsed fondid täieliku keeletoe jaoks';

  @override
  String get fontPickerTitle => 'Font';

  @override
  String get fontPreviewSample => 'Ei midagi Helistaja';

  @override
  String get fontAppWide => 'Rakenduse font';

  @override
  String get fontApplyTo => 'Rakenda';

  @override
  String get fontApplyEntireApp => 'Terve rakendus';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Sama font kõikjal, sealhulgas kõne ajal';

  @override
  String get fontApplyTitlesOnly => 'Pealkirjad ja päised';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Ainult suured pealkirjad ja jaotiste päised';

  @override
  String get fontApplyCustomize => 'Kohanda';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Valige font vastavalt ekraanile ja tekstitüübile';

  @override
  String get fontCustomizeSection => 'Kohanda ekraani järgi';

  @override
  String get fontCustomizeScreenHint =>
      'Valige iga tekstistiili jaoks font. Muutmata stiilides kasutatakse ülaltoodud rakenduse fonti.';

  @override
  String get fontResetScreen => 'Lähtesta';

  @override
  String get fontUsesAppDefault => 'Sama mis rakenduse font';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count kohandatud stiilid';
  }

  @override
  String get fontCustomizeGroupCalls => 'Kõned ja inimesed';

  @override
  String get fontCustomizeGroupDialer => 'Helistaja';

  @override
  String get fontCustomizeGroupApp => 'Rakendus ja süsteem';

  @override
  String get fontCustomizeEditScreens => 'Muutke ekraanipõhiseid fonte';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Puudutage ekraani ja seejärel kohandage teksti stiile';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Kohandatud $count ekraanid';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Font $role jaoks';
  }

  @override
  String get fontChipSystem => 'Süsteem';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Lehekülje pealkiri';

  @override
  String get fontRoleSectionHeader => 'Jao päis';

  @override
  String get fontRolePrimary => 'Esmane tekst';

  @override
  String get fontRoleSecondary => 'Teisene tekst';

  @override
  String get fontRoleButton => 'Nupud';

  @override
  String get fontRoleDialKey => 'Valimisklahvistiku klahvid';

  @override
  String get fontSurfaceRecents => 'Viimased';

  @override
  String get fontSurfaceContacts => 'Kontaktid';

  @override
  String get fontSurfaceSettings => 'Seaded';

  @override
  String get fontSurfaceDialpad => 'Valimisklahvistik';

  @override
  String get fontSurfaceShell => 'Navigeerimine';

  @override
  String get fontSurfaceDefaultDialer => 'Helistaja vaikeviip';

  @override
  String get fontSurfaceFavourites => 'Lemmikud';

  @override
  String get fontSurfaceBlocked => 'Blokeeritud numbrid';

  @override
  String get fontSurfaceContactDetail => 'Kontaktandmed';

  @override
  String get fontSurfaceCallHistory => 'Kõneajalugu';

  @override
  String get fontSurfaceSheets => 'Lehed ja korjajad';

  @override
  String get fontSurfaceInCall => 'Kõne ajal ekraan';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font – kogu rakendus';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font – ainult pealkirjad';
  }

  @override
  String get fontSubtitleCustomize => 'Kohandatud ekraani kohta';

  @override
  String get fontTextSizeSection => 'Teksti suurus';

  @override
  String get fontTextSizeTitle => 'Pealkirjad';

  @override
  String get fontTextSizeSubtitle => 'Subtiitrid';

  @override
  String get fontTextSizeContent => 'Põhitekst';

  @override
  String get fontTextSizeHint =>
      'Praegune suurus on keskel. Nihutage vastavalt vajadusele väiksemaks või suuremaks.';

  @override
  String get fontTextSizeDefault => 'Vaikimisi';

  @override
  String get fontTextSizeCustom => 'Kohandatud suurused';

  @override
  String get fontTextSizeReset => 'Lähtestage vaikeseadetele';

  @override
  String get fontTextSizePreviewLabel => 'Eelvaade';

  @override
  String get background => 'Taust';

  @override
  String get accent => 'Aktsent';

  @override
  String get lightBackground => 'Hele taust';

  @override
  String get lightAccent => 'Kerge aktsent';

  @override
  String get darkBackground => 'Tume taust';

  @override
  String get darkAccent => 'Tume aktsent';

  @override
  String get callBackground => 'Kõne taust';

  @override
  String get contactPhotos => 'Kontaktfotod';

  @override
  String get contactPhotoDisplayMode => 'Kuvamisrežiim';

  @override
  String get contactPhotoModeOff => 'Väljas';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Kuva ainult initsiaalid, mitte kontaktifotosid';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Kuvage loendites ja kõnedes kujundiks lõigatud fotosid';

  @override
  String get contactPhotoModeFullscreen => 'Täisekraan';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Kasutage kontakti fotot taustana detailidel ja kõne ajal';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Tausta asukoht';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Täisekraan';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Foto täidab kogu ekraani sisu taga';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Ülemine ala';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto ülemises pooles, vähem suumi, nägu on rohkem nähtav';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Keskel';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Foto on ekraanil vertikaalselt keskel';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Alumine ala';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto ekraani alumises pooles';

  @override
  String get contactAvatarShape => 'Avatari kuju';

  @override
  String get contactAvatarShapeSubtitle =>
      'Kuju, mida kasutatakse avataride jaoks kontaktides, lemmikutes ja kõneekraanil';

  @override
  String get contactAvatarShapeCircle => 'Ring';

  @override
  String get contactAvatarShapeRoundedSquare => 'Ümar ruut';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Teemant';

  @override
  String get contactAvatarShapeHexagon => 'Kuusnurk';

  @override
  String get contactAvatarShapeOctagon => 'Kaheksanurk';

  @override
  String get contactAvatarShapeStar => 'Täht';

  @override
  String get contactAvatarShapeShield => 'Kilp';

  @override
  String get contactAvatarShapePentagon => 'Viisnurk';

  @override
  String get recentsContactPhotosSection => 'Viimased';

  @override
  String get recentsShowContactPhotos => 'Kuva fotod jaotises Hiljutised';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Kontaktide fotode kuvamine hiljutiste ekraanil. Vaikimisi väljas.';

  @override
  String get recentsAvatarShape => 'Hiljutine avatari kuju';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Kuju, mida kasutatakse avataride jaoks ainult ekraanil Hiljutised';

  @override
  String get contactAvatarSize => 'Kontakti avatari suurus';

  @override
  String get contactAvatarSizeSubtitle =>
      'Kontaktide, lemmikute ja kontakti andmete avatari suurus';

  @override
  String get recentsAvatarSize => 'Viimaste avatari suurus';

  @override
  String get recentsAvatarSizeSubtitle => 'Avatari suurus loendis „Viimased“';

  @override
  String get openDialpadOnLaunch => 'Ava käivitamisel numbriklahvistik';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Kuva rakenduse avamisel numbriklahvistik';

  @override
  String get dialpadDeleteButton => 'Kustutamisnupp';

  @override
  String get dialpadDeleteColorDefault => 'Teema värv';

  @override
  String get dialpadDeleteSize => 'Suurus';

  @override
  String get customDialpadDeletePicker => 'Kustutamisnupu värv';

  @override
  String get contactPhotoPreviewContacts => 'Kontaktid';

  @override
  String get contactPhotoPreviewRecents => 'Viimased';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotod on näidatud kontaktides ja hiljutistes';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotod ainult kontaktides - Hiljutised kuvab initsiaalid';

  @override
  String get contactPhotoPickFromGallery => 'Valige galeriist';

  @override
  String get contactPhotoRemove => 'Eemalda foto';

  @override
  String get contactPhotoUpdated => 'Kontakti fotot värskendati';

  @override
  String get contactPhotoRemoved => 'Kontakti foto eemaldati';

  @override
  String get contactPhotoPickError => 'Kontakti fotot ei saanud värskendada';

  @override
  String get contactPhotoCropTitle => 'Kärbi fotot';

  @override
  String get contactPhotoCropDone => 'Valmis';

  @override
  String get contactPhotoCropCancel => 'Tühista';

  @override
  String get appIcon => 'Rakenduse ikoon';

  @override
  String get answerMethod => 'Vastuse meetod';

  @override
  String get answerSlide => 'Vastamiseks libistage';

  @override
  String get answerSlideSubtitle =>
      'Pühkige ribal vasakule/paremale, nagu Google Phone';

  @override
  String get answerButton => 'Nupu puudutamine';

  @override
  String get answerButtonSubtitle => 'Puudutage vastamise või keeldumise nuppe';

  @override
  String get answerHuawei => 'Huawei stiil';

  @override
  String get answerHuaweiSubtitle =>
      'Vastamiseks lohistage ring rohelisele telefonile';

  @override
  String get answerHuaweiTileSubtitle =>
      'Huawei – lohistage roheliseks/punaseks';

  @override
  String get answerWithVolumeKey => 'Vastamisklahv';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Helitugevuse nupud vastavad sissetulevale kõnele';

  @override
  String get endCallWithPowerKey => 'Kõne lõpetamise klahv';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Toitenupp keeldub sissetulevast kõnest või lõpetab praeguse kõne';

  @override
  String get calling => 'Helistamine';

  @override
  String get callDisplay => 'Kõne kuva';

  @override
  String get callDisplaySubtitleDefault => 'Näita nime ja numbrit';

  @override
  String get callDisplaySubtitleNameOnlyIncoming =>
      'Nimi ainult sissetulevatel andmetel';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nimi ainult väljaminekul';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Nimeta ainult kõne ajal';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM peidetud sissetulevatel';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing =>
      'SIM-kaart väljaminevatel andmetel peidetud';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'SIM-kaart kõne ajal peidetud';

  @override
  String get incomingUi => 'Sissetulev kõne';

  @override
  String get incomingUiSubtitleDefault => 'Täisekraan lukustatult ja avatult';

  @override
  String get incomingUiSheetTitle => 'Sissetulev kõne';

  @override
  String get incomingUiWhenLocked => 'Kui telefon on lukus';

  @override
  String get incomingUiWhenUnlocked => 'Avakuval või teistes rakendustes';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Rakenduses Nothing Dialer olles kasutavad sissetulevad kõned rakendusesisest kaarti. Avakuval või teistes rakendustes kasutatakse süsteemi hüpikakent.';

  @override
  String get incomingUiStyleFullscreen => 'Täisekraan';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Vasta lukustuskuva või praeguse rakenduse peal';

  @override
  String get incomingUiStylePopup => 'Hüpikaken';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Ülemine kaart vastamise ja keeldumisega';

  @override
  String get incomingUiFullScreenPermissionTitle => 'Lukustuskuva täisekraan';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android peab lubama rakendusele Nothing Dialer täisekraanteavitused, vastasel juhul ei kata kõned lukustuskuva.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Luba seadetes';

  @override
  String get callDisplaySheetTitle => 'Kõne kuva';

  @override
  String get callDisplayHideNumberSection => 'Peida number';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Ainult salvestatud kontaktidele. Tundmatud numbrid näitavad ikka numbrit.';

  @override
  String get callDisplayHideSimSection => 'Peida helistamis-SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Sissetulevad kõned';

  @override
  String get callDisplayHideNumberOutgoing => 'Väljuvad kõned';

  @override
  String get callDisplayHideNumberInCall => 'Kõne ajal';

  @override
  String get callDisplayHideSimIncoming => 'Sissetulevad kõned';

  @override
  String get callDisplayHideSimOutgoing => 'Väljuvad kõned';

  @override
  String get callDisplayHideSimInCall => 'Kõne ajal';

  @override
  String get defaultSim => 'Vaike-SIM';

  @override
  String get simIconColor => 'SIM-i ikooni värvid';

  @override
  String simIconColorFor(String label) {
    return '$label ikooni värv';
  }

  @override
  String get simIconColorSubtitle => 'Kõneajaloo märk';

  @override
  String get simIconColorDefault => 'Teema vaikeseade';

  @override
  String get simIconStyleOutline => 'Kontuur';

  @override
  String get simIconStyleFill => 'Täida';

  @override
  String get simIconStyleSection => 'Stiil';

  @override
  String get simIconBadgeColor => 'Värv';

  @override
  String get customSimIconColorPicker => 'Kohandatud SIM-i ikooni värv';

  @override
  String get askEveryTime => 'Küsi iga kord';

  @override
  String get askEveryTimeSubtitle => 'Kuva SIM-kaardi valija enne iga kõnet';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'SIM-kaarte ei leitud';

  @override
  String couldNotLoadSims(String error) {
    return 'SIM-kaarte ei saanud laadida: $error';
  }

  @override
  String get allFavourites => 'Kõik lemmikud';

  @override
  String get allFavouritesSubtitle =>
      'Järjestage ümber, eemaldage ja lisage kontaktidest';

  @override
  String get blockedNumbers => 'Blokeeritud numbrid';

  @override
  String get blockedNumbersSubtitle =>
      'Numbrite vaatamine ja blokeeringu tühistamine';

  @override
  String get soundsAndVibration => 'Helid ja vibratsioon';

  @override
  String get soundsAndVibrationSubtitle =>
      'Helin, vibratsioon, valimisklahvistiku toonid';

  @override
  String couldNotOpenSettings(String error) {
    return 'Seadeid ei saanud avada: $error';
  }

  @override
  String get frequentlyContacted => 'Sageli ühendust võetud';

  @override
  String get numberOfRecords => 'Kirjete arv';

  @override
  String get timePeriod => 'Ajavahemik';

  @override
  String get periodLast24Hours => 'Viimased 24 tundi';

  @override
  String get periodLast24HoursSubtitle => 'Kõned eelmisest päevast';

  @override
  String get periodLast7Days => 'Viimased 7 päeva';

  @override
  String get periodLast7DaysSubtitle => 'Kõned eelmisest nädalast';

  @override
  String get periodLast30Days => 'Viimased 30 päeva';

  @override
  String get periodLast30DaysSubtitle => 'Kõned eelmisel kuul';

  @override
  String get periodLast12Months => 'Viimased 12 kuud';

  @override
  String get periodLast12MonthsSubtitle => 'Kõned möödunud aastast';

  @override
  String get periodAllTime => 'Kogu aeg';

  @override
  String get periodAllTimeSubtitle => 'Kogu kõneajalugu';

  @override
  String get frequentMaxOff => 'Väljas';

  @override
  String frequentMaxCount(int count) {
    return '$count kontaktid';
  }

  @override
  String get torchBlink => 'Taskulambi vilkumine';

  @override
  String get torchIncomingCall => 'Sissetuleva kõne taskulamp';

  @override
  String get torchOutgoingCall => 'Väljuva kõne taskulamp';

  @override
  String get torchOngoingCall => 'Käimasolev kõne taskulamp';

  @override
  String get torchIncomingInterval => 'Sissetulev vilkumise intervall';

  @override
  String get torchOutgoingInterval => 'Väljuva vilkumise intervall';

  @override
  String get torchOngoingInterval => 'Pidev vilkumise intervall';

  @override
  String get torchOff => 'Väljas';

  @override
  String get torchOffIncomingSubtitle => 'Helina ajal tõrvikut pole';

  @override
  String get torchOffOutgoingSubtitle => 'Valimise ajal pole taskulampi';

  @override
  String get torchOffOngoingSubtitle => 'Aktiivse kõne ajal pole taskulampi';

  @override
  String get torchFixedInterval => 'Fikseeritud intervall';

  @override
  String get torchFixedIntervalSubtitle => 'Vilgub määratud kiirusega';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds vilkuma';
  }

  @override
  String get flashlightUnavailable => 'Taskulamp pole selles seadmes saadaval';

  @override
  String get glyphLights => 'Glüüfi tuled';

  @override
  String get glyphCallingAnimation => 'Glüüfi kutsumise animatsioon';

  @override
  String get glyphOngoingAnimation => 'Glyph käimasoleva kõne animatsioon';

  @override
  String get glyphNone => 'Mitte ühtegi';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Keelake väljaminevate kõnede jaoks Glyph-tuled';

  @override
  String get glyphNoneInCallSubtitle =>
      'Keelake Glyph tuled aktiivse kõne ajal';

  @override
  String get glyphBreathProgress => 'Hingamine ja edenemine';

  @override
  String get glyphBreathProgressSubtitle =>
      'Tuled hingavad, kui liin täitub üle 65 sekundi';

  @override
  String get glyphAccumulate => 'Koguneda';

  @override
  String get glyphAccumulateSubtitle => 'Kogunev animatsioon tuledel C1-C4';

  @override
  String get glyphSingle => 'Vallaline';

  @override
  String get glyphSingleSubtitle => 'Üksik tuli liigub üle C1-C4';

  @override
  String get glyphBreath => 'Hingamine';

  @override
  String get glyphBreathSubtitle => 'Valige tuled ja kiirus';

  @override
  String get glyphSteady => 'Püsiv';

  @override
  String get glyphSteadySubtitle => 'Valitud tuled jäävad põlema';

  @override
  String get breathSettings => 'Hingamisseaded';

  @override
  String get activeLights => 'Aktiivsed tuled';

  @override
  String lightsCount(int count) {
    return '$count tuled';
  }

  @override
  String get speedSettings => 'Kiiruse sätted';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms viivitus';
  }

  @override
  String get durationAndSpeed => 'Kestus ja kiirus';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s kestus, ${interval}ms intervall';
  }

  @override
  String get cancel => 'Tühista';

  @override
  String get done => 'Valmis';

  @override
  String get save => 'Salvesta';

  @override
  String get block => 'Blokeeri';

  @override
  String get delete => 'Kustuta';

  @override
  String get recents => 'Viimased';

  @override
  String get contacts => 'Kontaktid';

  @override
  String get hideFavouritesOnRecents => 'Peida lemmikud jaotises Hiljutised';

  @override
  String get showFavouritesOnRecents => 'Kuva lemmikud saidil Hiljutised';

  @override
  String get ongoingCall => 'Käimasolev kõne';

  @override
  String get setAsDefaultTitle => 'SET AS\nVAIKEISI';

  @override
  String get setAsDefaultBody =>
      'Nothing Dialeri kasutamiseks tuleb see määrata telefoni vaikerakenduseks. See võimaldab teil hallata kõnesid, vaadata ajalugu ja kasutada Glyph animatsioone.';

  @override
  String get setAsDefaultButton => 'MÄÄRA VAKESEKS';

  @override
  String get nothingDialerBrand => 'EI MIDAGI VALIJA 1';

  @override
  String get favourites => 'Lemmikud';

  @override
  String get addFavourite => 'Lisa lemmik';

  @override
  String get favouritesDrawerHint =>
      'Kontaktide lisamiseks kasutage menüüd. Puudutage sahtlist väljapoole või pühkige see kinni. Kontakti andmete hulgast tärniga tähistage või vajutage pikalt kõnet jaotises Hiljutised.';

  @override
  String get menu => 'Menüü';

  @override
  String get noFavouritesYet =>
      'Lemmikuid veel pole.\nKontakti lisamiseks avage menüü või kontakti tärniga.';

  @override
  String get contactsPermissionNeeded => 'Vajalik kontaktide luba';

  @override
  String get chooseContact => 'Valige kontakt';

  @override
  String get noPhone => 'Telefoni pole';

  @override
  String get pickNumber => 'Vali number';

  @override
  String get contactHasNoPhone => 'Sellel kontaktil pole telefoninumbrit';

  @override
  String get blockNumber => 'Blokeeri number';

  @override
  String get enterPhoneNumber => 'Sisestage telefoninumber';

  @override
  String unblockedDisplay(String display) {
    return 'Deblokeeritud $display';
  }

  @override
  String get couldNotUnblockNumber => 'Numbri blokeeringut ei saanud tühistada';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked blokeeritud • $matched sobitatud';
  }

  @override
  String get contactsPermissionMissing =>
      'Kontaktide luba puudub. Puudutage parandamiseks.';

  @override
  String get noBlockedNumbers => 'Blokeeritud numbreid pole';

  @override
  String get unknownContact => 'Tundmatu kontakt';

  @override
  String get unblock => 'Deblokeerige';

  @override
  String get permissionNeeded => 'Vajalik luba';

  @override
  String get grantPhonePermission =>
      'Andke telefonile luba oma kõneajaloo vaatamiseks.';

  @override
  String get grantContactsPermission =>
      'Andke kontaktidele luba oma aadressiraamatu nägemiseks.';

  @override
  String get openSettings => 'Avage Seaded';

  @override
  String get tryAgain => 'Proovi uuesti';

  @override
  String get couldNotLoadContacts => 'Kontakte ei saanud laadida';

  @override
  String get contactsLoadError =>
      'Teie aadressiraamatu lugemisel läks midagi valesti.';

  @override
  String get noContactsFound => 'Kontakte ei leitud';

  @override
  String get contactsEmptySubtitle => 'Siin kuvatakse teie seadme kontaktid.';

  @override
  String get searchContacts => 'Otsi kontakte…';

  @override
  String get searchRecentCalls => 'Otsige hiljutisi kõnesid';

  @override
  String get fromContacts => 'Kontaktidest';

  @override
  String get recentsSearchSection => 'Viimased otsingud';

  @override
  String get recentsSearchShowContacts => 'Kuva kontaktid otsingus';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Hiljutiste otsimise ajal kuvage kõneajaloo tulemuste all ka vastavad inimesed oma aadressiraamatust.';

  @override
  String get showMailSyncedContacts => 'Kuva meiliga sünkroonitud kontaktid';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Kaasa inimesed, kes on lisatud e-postist ilma telefoninumbrita.';

  @override
  String get voiceSearch => 'Häälotsing';

  @override
  String get createNewContact => 'Loo uus kontakt';

  @override
  String callError(String error) {
    return 'Kõne viga: $error';
  }

  @override
  String get noRecentCalls => 'Hiljutised kõned puuduvad';

  @override
  String get callHistoryEmpty => 'Siin kuvatakse teie kõneajalugu.';

  @override
  String get loadMore => 'Laadige rohkem';

  @override
  String get frequentlyContactedHeader => 'Sageli ühendust võetud';

  @override
  String get recentHistory => 'Lähiajalugu';

  @override
  String get noFavouritesRecentsHint =>
      'Lemmikuid veel pole. Kontakti tärniga, vajutage pikalt kõnet või kasutage vahekaarti Lemmikud.';

  @override
  String get copyNumber => 'Kopeeri number';

  @override
  String get editNumberBeforeCall => 'Muutke numbrit enne helistamist';

  @override
  String get removeFromFavourites => 'Eemalda lemmikutest';

  @override
  String get addToFavourites => 'Lisa lemmikute hulka';

  @override
  String get blockNumberQuestion => 'Kas blokeerida number?';

  @override
  String blockNumberConfirm(String number) {
    return 'Te ei saa enam numbrilt $number kõnesid ega tekstsõnumeid.';
  }

  @override
  String get blocked => 'Blokeeritud';

  @override
  String get couldNotBlock => 'Ei saanud blokeerida';

  @override
  String get contactNotOnDevice =>
      'Kontakti pole sellesse seadmesse salvestatud';

  @override
  String get unblocked => 'Blokeering tühistatud';

  @override
  String get numberCopied => 'Number kopeeritud';

  @override
  String get showLess => 'Näita vähem';

  @override
  String get showAllTimes => 'Näita kõiki aegu';

  @override
  String mostRecent(String time) {
    return 'Viimased · $time';
  }

  @override
  String get videoCall => 'Videokõne';

  @override
  String get couldNotPlaceVideoCall => 'Videokõnet ei saanud teha';

  @override
  String get message => 'Sõnum';

  @override
  String get couldNotOpenMessaging => 'Sõnumside rakendust ei saanud avada';

  @override
  String get history => 'Ajalugu';

  @override
  String get viewContact => 'Vaata kontakti';

  @override
  String get addToContact => 'Lisa kontaktile';

  @override
  String get callTypeMissed => 'Jäi vahele';

  @override
  String get callTypeRejected => 'Tagasi lükatud';

  @override
  String get callTypeIncoming => 'Sissetulevad';

  @override
  String get callTypeOutgoing => 'Väljuv';

  @override
  String get today => 'Täna';

  @override
  String get yesterday => 'eile';

  @override
  String get justNow => 'Just praegu';

  @override
  String minutesAgo(int count) {
    return '$count min tagasi';
  }

  @override
  String hoursAgo(int count) {
    return '$count tundi tagasi';
  }

  @override
  String get filterAll => 'Kõik';

  @override
  String get filterMissed => 'Jäi vahele';

  @override
  String get filterContacts => 'Kontaktid';

  @override
  String get filterNonContacts => 'Mittekontaktsed';

  @override
  String get iconUpdated =>
      'Ikoon uuendatud. Teie avakuva värskendamine võib veidi aega võtta.';

  @override
  String get iconSavedRelease =>
      'Valik salvestatud. Avakuva ikooni värskendatakse väljalaske järgudes.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Ikooni ei saanud muuta: $error';
  }

  @override
  String get launcherClassicBlack => 'Klassikaline (must)';

  @override
  String get launcherLight => 'Valgus';

  @override
  String get launcherNothingRed => 'Ei midagi punast';

  @override
  String get launcherNothingBlue => 'Nothing sinine';

  @override
  String get launcherNothingGreen => 'Nothing roheline';

  @override
  String get launcherSolidGreen => 'Ühtlane roheline';

  @override
  String get launcherSolidBlue => 'Ühtlane sinine';

  @override
  String get launcherDarkGrey => 'Tumehall';

  @override
  String get launcherCream => 'Kreem';

  @override
  String get launcherRetroPhone => 'Retro telefon';

  @override
  String get launcherRetroPhoneLight => 'Retro telefon (valgus)';

  @override
  String get voiceSearchUnavailable =>
      'Häälotsing pole selles seadmes saadaval.';

  @override
  String voiceSearchFailed(String error) {
    return 'Häälotsing ebaõnnestus: $error';
  }

  @override
  String get customColor => 'Kohandatud';

  @override
  String get selectColor => 'Valige värv';

  @override
  String get reset => 'Lähtesta';

  @override
  String get simPickerTitle => 'Valige SIM';

  @override
  String get simChooseForCall => 'Valige selle kõne jaoks SIM-kaart';

  @override
  String get defaultSimAsk => 'Küsi iga kord';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Kontaktandmed';

  @override
  String get call => 'Helista';

  @override
  String get share => 'Jaga';

  @override
  String get favourite => 'Lemmik';

  @override
  String get unfavourite => 'Ebasoovitav';

  @override
  String get blockContact => 'Blokeeri kontakt';

  @override
  String get unblockContact => 'Deblokeeri kontakt';

  @override
  String get deleteContact => 'Kustuta kontakt';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'Meil';

  @override
  String get ringtone => 'Helin';

  @override
  String get defaultRingtone => 'Vaikimisi';

  @override
  String get simForContact => 'Selle kontakti SIM-kaart';

  @override
  String get callHistoryTitle => 'Kõneajalugu';

  @override
  String get noCallsWithNumber => 'Selle numbriga ei helistata';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Glüüfi animatsioon';

  @override
  String get inCallGlyphAnimationStyle => 'Kõne ajal Glyph animatsioon';

  @override
  String get recordsOff => 'Väljas';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Vaike-SIM';

  @override
  String get nothingPhoneOnly => 'Mitte midagi Ainult telefon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Glüüfi funktsioonid nõuavad Nothing Phone\'i';

  @override
  String get custom => 'Kohandatud';

  @override
  String presetColorHex(String hex) {
    return 'Eelseadistatud · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Kohandatud · $hex';
  }

  @override
  String get oneContact => '1 kontakt';

  @override
  String upToContacts(int count) {
    return 'Kuni $count kontakti';
  }

  @override
  String get answerButtonTapSubtitle => 'Vastamiseks puudutage nuppu';

  @override
  String get filterCalls => 'Filtreeri kõnesid';

  @override
  String get filterTooltip => 'Filter';

  @override
  String get settingsTooltip => 'Seaded';

  @override
  String get filterAllSubtitle => 'Kogu kõnelogi';

  @override
  String get filterMissedSubtitle => 'Jäi vahele ja lükati tagasi';

  @override
  String get filterContactsSubtitle => 'Kõned sobitati salvestatud kontaktiga';

  @override
  String get filterNonContactsSubtitle => 'Numbrid pole teie aadressiraamatus';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Käimasolev kõne: $detail';
  }

  @override
  String get defaultSimForCalls => 'Vaike-SIM kõnede jaoks';

  @override
  String get blinkInterval => 'Pilgutamise intervall';

  @override
  String get close => 'Sule';

  @override
  String get frequentlyContactedInfoBody =>
      'Kuvab vahekaardi Hiljutised ülaosas teie enim helistatud telefoninumbreid, lähtudes sellest, kui palju sissetulevaid, väljuvaid, vastamata või tagasilükatud kõnesid teil valitud ajavahemiku jooksul iga numbriga oli.\n\nKirjete arv: selle väljalülitamiseks määrake väärtusele 0. Kasutage nuppe 1–20, et näidata, kui palju populaarsemaid kontakte.\n\nAjavahemik kehtib ainult siis, kui kuvatakse vähemalt üks kontakt.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count tuled, ${ms}ms kiirus';
  }

  @override
  String get deleteContactQuestion => 'Kas kustutada kontakt?';

  @override
  String get deleteContactBody =>
      'See kontakt kustutatakse teie seadmest jäädavalt.';

  @override
  String get blockContactQuestion => 'Kas blokeerida kontakt?';

  @override
  String get unblockContactQuestion => 'Kas deblokeerida kontakt?';

  @override
  String get blockContactBody =>
      'Te ei saa enam sellelt kontaktilt kõnesid ega tekstsõnumeid.';

  @override
  String get unblockContactBody =>
      'Hakkate sellelt kontaktilt kõnesid ja tekstsõnumeid vastu võtma.';

  @override
  String get contactBlocked => 'Kontakt blokeeritud';

  @override
  String get contactUnblocked => 'Kontakt on deblokeeritud';

  @override
  String get noPhoneNumbersToBlock => 'Blokeeritavaid telefoninumbreid pole';

  @override
  String get simSameAsSystem => 'Sama mis süsteem';

  @override
  String get simSameAsSystemSubtitle => 'Järgib seadetes vaike-SIM-i';

  @override
  String get simAskEveryTimeForContact =>
      'Kuva alati selle kontakti SIM-kaardi valija';

  @override
  String get ringtoneSetForContact =>
      'Selle kontakti jaoks on globaalselt määratud helin';

  @override
  String get ringtoneClearedForContact =>
      'Kontakti helin lähtestati vaikeseadetele';

  @override
  String get ringtoneSilent => 'Vaikne';

  @override
  String failedPickRingtone(String error) {
    return 'Helina valimine ebaõnnestus: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Helina seadistamine ebaõnnestus: $error';
  }

  @override
  String genericError(String error) {
    return 'Viga: $error';
  }

  @override
  String get noCallHistoryFound => 'Kõneajalugu ei leitud';

  @override
  String get speedDialVoicemail => 'Kiirvalimine: kõnepost';

  @override
  String shareContactSubject(String name) {
    return 'Kontakt: $name';
  }

  @override
  String get contactInfo => 'Kontaktandmed';

  @override
  String get dontAskAgainSim => 'Ära enam küsi';

  @override
  String get simDontAskAgainSubtitle =>
      'Kasutage seda SIM-kaarti vaikimisi (muutke seadetes)';

  @override
  String get addContact => 'Lisa kontakt';

  @override
  String get createContact => 'Loo kontakt';

  @override
  String get paste => 'Kleebi';

  @override
  String get clear => 'Selge';

  @override
  String get returnToCall => 'Helista tagasi';

  @override
  String get numberOfRecordsTitle => 'Kirjete arv';

  @override
  String get recordsPickerSubtitle =>
      'Kui palju kirjeid, millega sageli ühendust võetud, näidata (0 = väljas)';

  @override
  String get torchInfoTitle => 'Taskulambi vilkumine';

  @override
  String get torchInfoBody =>
      'Vilgub sissetulevate, väljuvate või pooleliolevate kõnede ajal kaamera välku. Sõltumatu Glyph tuledest.';

  @override
  String get glyphMapTitle => 'Glüüfi paigutus';

  @override
  String get glyphMapBody =>
      'Mitte midagi Telefon 1 Glyph LED tsoonid. Neid kanaleid kasutavad väljaminevad ja kõnesisesed animatsioonid.';

  @override
  String get answerMethodTitle => 'Vastuse meetod';

  @override
  String get glyphOutgoingCallStyleTitle => 'Väljuva kõne stiil';

  @override
  String get glyphInCallAnimationTitle => 'Glüfi kõneanimatsioon';

  @override
  String get themePickerTitle => 'Teema';

  @override
  String get torchIncomingTitle => 'Sissetuleva kõne taskulamp';

  @override
  String get torchOutgoingTitle => 'Väljuva kõne taskulamp';

  @override
  String get torchOngoingTitle => 'Käimasolev kõne taskulamp';

  @override
  String get timePeriodTitle => 'Ajavahemik';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Kas kustutada see kõne ajaloost?';

  @override
  String get confirmDeleteAllCalls =>
      'Kas kustutada kõik selle numbriga tehtud kõned?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Saada sõnum';

  @override
  String get addToExistingContactAction => 'Lisa kontaktile';

  @override
  String get mobileLabel => 'Mobiilne';

  @override
  String get callingSimForContactTitle =>
      'Selle kontakti SIM-kaardile helistamine';

  @override
  String get contactSettings => 'Kontakti seaded';

  @override
  String get setCallingSim => 'Määra helistamis-SIM';

  @override
  String get contactRingtone => 'Kontakti helin';

  @override
  String get shareContact => 'Jaga kontakti';

  @override
  String get blockNumbers => 'Blokeeri numbrid';

  @override
  String get unblockNumbers => 'Deblokeerige numbrid';

  @override
  String get connectedApps => 'Ühendatud rakendused';

  @override
  String get simNotSet => 'Pole määratud';

  @override
  String get ringtoneDefault => 'Vaikimisi';

  @override
  String get customRingtone => 'Kohandatud';

  @override
  String get aboutSection => 'Umbes';

  @override
  String get aboutFeedbackSection => 'Teave ja tagasiside';

  @override
  String get aboutDescription =>
      'Nothing Dialer on avatud lähtekoodiga. Kui olete arendaja, olete oodatud koodiga tutvuma ja panustama.';

  @override
  String get aboutViewSource => 'Vaadake GitHubis';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Linki ei saanud avada';

  @override
  String get reviewSection => 'Ülevaade';

  @override
  String get reviewDescription =>
      'Kas teile meeldib Nothing Dialer? Teie hinnang teenuses Google Play aitab teistel rakendust leida.';

  @override
  String get reviewRateOnPlay => 'Hinda Google Plays';

  @override
  String get reviewRateOnPlaySubtitle => 'Avab Play poe kirje';

  @override
  String get reviewCouldNotOpen => 'Google Play ei saanud avada';

  @override
  String get breathSpeed => 'Hingamiskiirus';

  @override
  String get breathSpeedBlinkHint =>
      'Madalam = vilkumine, kõrgem = aeglane hingamine';

  @override
  String get speedSliderHint => 'Madalam = kiirem, kõrgem = aeglasem';

  @override
  String get swatchDefault => 'Vaikimisi';

  @override
  String get customAccentColorPicker => 'Kohandatud aktsentvärv';

  @override
  String get customLightBackgroundPicker => 'Kohandatud hele taust';

  @override
  String get customDarkBackgroundPicker => 'Kohandatud tume taust';

  @override
  String get customCallBackgroundPicker => 'Kohandatud kõne taust';

  @override
  String get ongoingCallStyleTitle => 'Käimasoleva kõne stiil';

  @override
  String get glyphMapUnavailable => 'Glüüfikaart pole saadaval';

  @override
  String get animationDelayRange => 'Animatsiooni viivitus (1 s–10 s)';

  @override
  String get animationDelayRangeSingle => 'Animatsiooni viivitus (0,1 s–10 s)';

  @override
  String get inCallMute => 'Vaigista';

  @override
  String get inCallKeypad => 'Klaviatuur';

  @override
  String get inCallSpeaker => 'Kõlar';

  @override
  String get inCallMore => 'Rohkem';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefon';

  @override
  String get inCallAddCall => 'Lisa kõne';

  @override
  String get inCallChangeSim => 'Vahetage SIM-kaart';

  @override
  String get inCallDecline => 'Keeldumine';

  @override
  String get inCallAnswer => 'Vastus';

  @override
  String get inCallMessage => 'Sõnum';

  @override
  String get inCallCalling => 'Helistamine…';

  @override
  String get inCallIncoming => 'Sissetulev kõne';

  @override
  String get inCallSelectSim => 'Valige SIM…';

  @override
  String get inCallSwitchingSim => 'SIM-kaardi vahetamine…';

  @override
  String get inCallCallEnded => 'Kõne lõppes';

  @override
  String inCallCallingVia(String sim) {
    return 'Helistamine numbri $sim kaudu';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Helistamine numbri <b>$sim</b> kaudu';
  }

  @override
  String get inCallChooseSim => 'Valige selle kõne jaoks SIM-kaart';

  @override
  String get inCallDragAnswerDecline =>
      'Vastamiseks lohistage paremale · Keeldumiseks lohistage vasakule';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobiil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (praegune)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Helistage numbril <b>$sim</b> alates';
  }

  @override
  String get inCallCallFrom => 'Helista numbrilt';

  @override
  String get inCallUnknown => 'Tundmatu';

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
  String get selectContactRingtone => 'Valige kontakti helin';

  @override
  String get speakToSearchPrompt => 'Otsimiseks rääkige';

  @override
  String get phonePermissionRequired => 'Vajalik telefoni luba';

  @override
  String callFailed(String error) {
    return 'Kõne ebaõnnestus: $error';
  }

  @override
  String get callPermissionDenied => 'Helistamisluba on keelatud';

  @override
  String get alreadyDefaultDialer => 'Juba määratud vaikevalijaks';

  @override
  String get resetCustomization => 'Lähtestage kohandamine';

  @override
  String get resetCustomizationSubtitle =>
      'Taasta valitud seaded vaikeseadetele';

  @override
  String get resetCustomizationInfoTitle => 'Mis lähtestatakse';

  @override
  String get resetCustomizationInfoBody =>
      'Need naasevad vaikeseadetele:\n\n• Keel (seadme vaikeseade)\n• Teema, tausta, rõhuasetuse ja kõne taustavärvid\n• Fondid ja rakenduse ikoon\n• SIM-kaardi värvid ja stiilid\n• Vastamisviis\n• Kõnede ajal vilgub tõrvik\n• Glüüfi helistamine ja kõne ajalisi animatsioone pole muudetud\n(BR> aega\nmuudetud) vaike-SIM, blokeeritud numbrid, viimaste otsing ja lemmikud.';

  @override
  String get resetCustomizationConfirmTitle => 'Kas lähtestada kohandamine?';

  @override
  String get resetCustomizationConfirmBody =>
      'Valitud seaded naasevad vaikeseadetele. Vaike-SIM, blokeeritud numbrid, hiljutised ja lemmikud jäävad samaks.';

  @override
  String get resetCustomizationDone => 'Seaded lähtestatakse vaikeseadetele';

  @override
  String get defaultDialerTitle => 'MÄÄRA\nVAIKIMISI';

  @override
  String get defaultDialerBody =>
      'Rakenduse Nothing Dialer kasutamiseks tuleb see määrata teie vaike-telefonirakenduseks. See võimaldab teil kõnesid hallata, ajalugu vaadata ja Glyph-animatsioone kasutada.';

  @override
  String get defaultDialerButton => 'MÄÄRA VAIKIMISI';

  @override
  String get appIconPickerTitle => 'Rakenduse ikoon';

  @override
  String get iconUpdatedApplied =>
      'Ikoon uuendatud. Avakuva värskendamine võib hetke aega võtta.';

  @override
  String get iconUpdatedSaved =>
      'Valik salvestatud. Avakuva ikoon uueneb väljalaskeversioonides.';

  @override
  String get contactAvatarStyleNormal => 'Tavaline';

  @override
  String get contactAvatarStyleNothing => 'Nothing-stiil';

  @override
  String contactsCount(int count) {
    return '$count kontakti';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count kõnet valitud perioodil';
  }

  @override
  String get notifChannelOngoingCalls => 'Käimasolevad kõned';

  @override
  String get notifChannelIncomingCalls => 'Sissetulevad kõned';

  @override
  String get notifChannelMissedCalls => 'Vastamata kõned';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Sissetulev kõne numbrilt $number';
  }

  @override
  String get notifTapToReturn => 'Puudutage kõnesse naasmiseks';

  @override
  String get inCallUnmute => 'Lülita heli sisse';

  @override
  String get inCallEnd => 'Lõpeta';

  @override
  String get missedCallSingle => 'Vastamata kõne';

  @override
  String missedCallCount(int count) {
    return '$count vastamata kõnet';
  }

  @override
  String get missedCallBack => 'Helista tagasi';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Andke tagasihelistamiseks telefoniluba';

  @override
  String get nativeCannotPlaceCall => 'Kõnet ei saa teha';

  @override
  String get nativeCallFailedGeneric => 'Kõne ebaõnnestus';

  @override
  String get quickReplyInClass => 'Tunnis';

  @override
  String get quickReplyCallBack => 'Helistan teile tagasi.';

  @override
  String get quickReplyCallLater => 'Helistan teile hiljem.';

  @override
  String get quickReplyInBus => 'Bussis';

  @override
  String get quickReplyWriteOwn => 'Kirjutage oma...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Selles seadmes pole kõnetuvastust installitud. Installige Google\'i rakendus või lubage Device Speech Services.';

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
