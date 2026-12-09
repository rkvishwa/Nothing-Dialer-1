// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Ništa Dialer';

  @override
  String get settings => 'postavke';

  @override
  String get settingsSearchHint => 'Postavke pretraživanja';

  @override
  String get settingsSearchNoResults => 'Nema pronađenih postavki';

  @override
  String get general => 'General';

  @override
  String get appearanceSection => 'Izgled';

  @override
  String get inCallScreenSection => 'Zaslon tijekom poziva';

  @override
  String get simAndCallsSection => 'SIM i pozivi';

  @override
  String get callListsSection => 'Liste poziva';

  @override
  String get contactsAndRecentsSection => 'Kontakti i nedavni';

  @override
  String get glyphCallingSection => 'Glif - pozivanje';

  @override
  String get glyphOngoingSection => 'Glif - tijekom poziva';

  @override
  String get torchIncomingGroup => 'Dolazni';

  @override
  String get torchOutgoingGroup => 'Odlazni';

  @override
  String get torchDuringCallGroup => 'Tijekom poziva';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Zadane postavke sustava';

  @override
  String get themeLight => 'Svjetlo';

  @override
  String get themeDark => 'tamno';

  @override
  String get themeFollowSystem => 'Slijedite postavke sustava';

  @override
  String get themeAlwaysLight => 'Uvijek koristite svijetlu temu';

  @override
  String get themeAlwaysDark => 'Uvijek koristite tamnu temu';

  @override
  String get language => 'Jezik';

  @override
  String get languageDeviceDefault => 'Zadana vrijednost uređaja';

  @override
  String get languagePickerTitle => 'Jezik';

  @override
  String get languageSearchHint => 'Traži jezike';

  @override
  String get font => 'Font';

  @override
  String get fontSystem => 'Zadana vrijednost sustava';

  @override
  String get fontNdot => 'Ništa (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Neki fontovi ne uključuju svako pismo. Preuzmite ovaj paket kako bi se svi jezici ispravno prikazivali.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Ovi su fontovi već preuzeti na ovom uređaju.';

  @override
  String get fontNotoDownload => 'Višejezični fontovi';

  @override
  String get fontNotoDownloading => 'Preuzimanje…';

  @override
  String get fontNotoReady => 'Preuzeto';

  @override
  String get fontNotoDownloadFailed =>
      'Preuzimanje fonta nije uspjelo. Provjerite vezu i pokušajte ponovno.';

  @override
  String get fontNotoUseAfterDownload =>
      'Preuzmite višejezične fontove za potpunu jezičnu podršku';

  @override
  String get fontPickerTitle => 'Font';

  @override
  String get fontPreviewSample => 'Ništa Dialer';

  @override
  String get fontAppWide => 'Font aplikacije';

  @override
  String get fontApplyTo => 'Primijeni na';

  @override
  String get fontApplyEntireApp => 'Cijela aplikacija';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Isti font posvuda, uključujući i tijekom poziva';

  @override
  String get fontApplyTitlesOnly => 'Naslovi i zaglavlja';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Samo veliki naslovi i zaglavlja odjeljaka';

  @override
  String get fontApplyCustomize => 'Prilagodite';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Odaberite font po zaslonu i vrsti teksta';

  @override
  String get fontCustomizeSection => 'Prilagodite prema zaslonu';

  @override
  String get fontCustomizeScreenHint =>
      'Odaberite font za svaki stil teksta. Nepromijenjeni stilovi koriste gornji font aplikacije.';

  @override
  String get fontResetScreen => 'Resetiraj';

  @override
  String get fontUsesAppDefault => 'Isto kao font aplikacije';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count prilagođeni stilovi';
  }

  @override
  String get fontCustomizeGroupCalls => 'Pozivi i ljudi';

  @override
  String get fontCustomizeGroupDialer => 'Dialer';

  @override
  String get fontCustomizeGroupApp => 'Aplikacija i sustav';

  @override
  String get fontCustomizeEditScreens => 'Uređivanje fontova po zaslonu';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Dodirnite zaslon, a zatim prilagodite stilove teksta';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count zasloni prilagođeni';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Font za $role';
  }

  @override
  String get fontChipSystem => 'sustav';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Naslov stranice';

  @override
  String get fontRoleSectionHeader => 'Zaglavlje odjeljka';

  @override
  String get fontRolePrimary => 'Primarni tekst';

  @override
  String get fontRoleSecondary => 'Sekundarni tekst';

  @override
  String get fontRoleButton => 'Gumbi';

  @override
  String get fontRoleDialKey => 'Tipke za biranje brojeva';

  @override
  String get fontSurfaceRecents => 'Nedavni';

  @override
  String get fontSurfaceContacts => 'Kontakti';

  @override
  String get fontSurfaceSettings => 'postavke';

  @override
  String get fontSurfaceDialpad => 'Brojčanik';

  @override
  String get fontSurfaceShell => 'Navigacija';

  @override
  String get fontSurfaceDefaultDialer => 'Zadani upit za biranje';

  @override
  String get fontSurfaceFavourites => 'Favoriti';

  @override
  String get fontSurfaceBlocked => 'Blokirani brojevi';

  @override
  String get fontSurfaceContactDetail => 'Kontakt detalji';

  @override
  String get fontSurfaceCallHistory => 'Povijest poziva';

  @override
  String get fontSurfaceSheets => 'Listovi i sakupljači';

  @override
  String get fontSurfaceInCall => 'Zaslon tijekom poziva';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - cijela aplikacija';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - samo naslovi';
  }

  @override
  String get fontSubtitleCustomize => 'Prilagođeno po ekranu';

  @override
  String get fontTextSizeSection => 'Veličina teksta';

  @override
  String get fontTextSizeTitle => 'Naslovi';

  @override
  String get fontTextSizeSubtitle => 'titlovi';

  @override
  String get fontTextSizeContent => 'Tijelo teksta';

  @override
  String get fontTextSizeHint =>
      'Trenutna veličina je u sredini. Gurnite manje ili više prema potrebi.';

  @override
  String get fontTextSizeDefault => 'Zadano';

  @override
  String get fontTextSizeCustom => 'Prilagođene veličine';

  @override
  String get fontTextSizeReset => 'Vrati na zadano';

  @override
  String get fontTextSizePreviewLabel => 'Pregled';

  @override
  String get background => 'Pozadina';

  @override
  String get accent => 'Akcent';

  @override
  String get lightBackground => 'Svijetla pozadina';

  @override
  String get lightAccent => 'Svijetli naglasak';

  @override
  String get darkBackground => 'Tamna pozadina';

  @override
  String get darkAccent => 'Tamni naglasak';

  @override
  String get callBackground => 'Pozadina poziva';

  @override
  String get contactPhotos => 'Fotografije kontakata';

  @override
  String get contactPhotoDisplayMode => 'Način prikaza';

  @override
  String get contactPhotoModeOff => 'Isključeno';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Prikaži samo inicijale, bez fotografija kontakta';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Prikažite fotografije izrezane na oblik na popisima i pozivima';

  @override
  String get contactPhotoModeFullscreen => 'Cijeli ekran';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Koristite fotografiju kontakta kao pozadinu na zaslonima s detaljima i tijekom poziva';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Položaj pozadine';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Puni zaslon';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Fotografija ispunjava cijeli zaslon iza sadržaja';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Gornje područje';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Fotografija u gornjoj polovici, manje zumiranja, više lica vidljivo';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Sredina';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Fotografija okomito centrirana na zaslonu';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Donje područje';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Fotografija u donjoj polovici zaslona';

  @override
  String get contactAvatarShape => 'Oblik avatara';

  @override
  String get contactAvatarShapeSubtitle =>
      'Oblik koji se koristi za avatare u kontaktima, favoritima i na zaslonu poziva';

  @override
  String get contactAvatarShapeCircle => 'krug';

  @override
  String get contactAvatarShapeRoundedSquare => 'Zaobljeni kvadrat';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Dijamant';

  @override
  String get contactAvatarShapeHexagon => 'šesterokut';

  @override
  String get contactAvatarShapeOctagon => 'Oktogon';

  @override
  String get contactAvatarShapeStar => 'zvijezda';

  @override
  String get contactAvatarShapeShield => 'Štit';

  @override
  String get contactAvatarShapePentagon => 'Pentagon';

  @override
  String get recentsContactPhotosSection => 'Nedavni';

  @override
  String get recentsShowContactPhotos => 'Prikaži fotografije u Nedavnim';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Prikaz fotografija kontakta na zaslonu Nedavno. Isključeno prema zadanim postavkama.';

  @override
  String get recentsAvatarShape => 'Nedavni oblik avatara';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Oblik koji se koristi samo za avatare na zaslonu Nedavno';

  @override
  String get contactAvatarSize => 'Veličina avatara kontakta';

  @override
  String get contactAvatarSizeSubtitle =>
      'Veličina avatara u kontaktima, favoritima i podacima o kontaktu';

  @override
  String get recentsAvatarSize => 'Veličina avatara u rubrici Nedavno';

  @override
  String get recentsAvatarSizeSubtitle => 'Veličina avatara na popisu Nedavnih';

  @override
  String get openDialpadOnLaunch =>
      'Otvaranje tipkovnice za biranje brojeva prilikom pokretanja';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Prikaži tipkovnicu za biranje brojeva prilikom otvaranja aplikacije';

  @override
  String get dialpadDeleteButton => 'Gumb za brisanje';

  @override
  String get dialpadDeleteColorDefault => 'Boja teme';

  @override
  String get dialpadDeleteSize => 'Veličina';

  @override
  String get customDialpadDeletePicker => 'Boja gumba za brisanje';

  @override
  String get contactPhotoPreviewContacts => 'Kontakti';

  @override
  String get contactPhotoPreviewRecents => 'Nedavni';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotografije prikazane u kontaktima i nedavnim';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotografije samo u kontaktima - Nedavno prikazuje inicijale';

  @override
  String get contactPhotoPickFromGallery => 'Odaberite iz galerije';

  @override
  String get contactPhotoRemove => 'Ukloni fotografiju';

  @override
  String get contactPhotoUpdated => 'Fotografija kontakta ažurirana';

  @override
  String get contactPhotoRemoved => 'Fotografija kontakta uklonjena';

  @override
  String get contactPhotoPickError =>
      'Nije moguće ažurirati fotografiju kontakta';

  @override
  String get contactPhotoCropTitle => 'Izreži fotografiju';

  @override
  String get contactPhotoCropDone => 'Gotovo';

  @override
  String get contactPhotoCropCancel => 'Odustani';

  @override
  String get appIcon => 'Ikona aplikacije';

  @override
  String get answerMethod => 'Način odgovora';

  @override
  String get answerSlide => 'Klizni za odgovor';

  @override
  String get answerSlideSubtitle =>
      'Prijeđite prstom lijevo/desno na traci, kao Google Phone';

  @override
  String get answerButton => 'Dodirni gumb';

  @override
  String get answerButtonSubtitle => 'Dodirnite gumbe za odgovor ili odbijanje';

  @override
  String get answerHuawei => 'Huawei stil';

  @override
  String get answerHuaweiSubtitle =>
      'Povucite krug do zelenog telefona da odgovorite';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - povucite na zeleno/crveno';

  @override
  String get answerWithVolumeKey => 'Tipka za javljanje';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Tipke za glasnoću javljaju se na dolazni poziv';

  @override
  String get endCallWithPowerKey => 'Tipka za prekid poziva';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Tipka za napajanje odbija dolazni poziv ili prekida trenutni poziv';

  @override
  String get calling => 'zovem';

  @override
  String get callDisplay => 'Prikaz poziva';

  @override
  String get callDisplaySubtitleDefault => 'Prikaži ime i broj';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Ime samo pri dolasku';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Ime samo na odlaznim';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Ime samo tijekom poziva';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM skriven pri dolasku';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM skriven na odlaznom';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM skriven tijekom poziva';

  @override
  String get incomingUi => 'Dolazni poziv';

  @override
  String get incomingUiSubtitleDefault =>
      'Puni zaslon kad je zaključano i otključano';

  @override
  String get incomingUiSheetTitle => 'Dolazni poziv';

  @override
  String get incomingUiWhenLocked => 'Kad je telefon zaključan';

  @override
  String get incomingUiWhenUnlocked =>
      'Na početnom zaslonu ili u drugim aplikacijama';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Dok ste unutar aplikacije Nothing Dialer, dolazni pozivi koriste karticu u aplikaciji. Sistemski skočni prozor koristi se na početnom zaslonu ili u drugim aplikacijama.';

  @override
  String get incomingUiStyleFullscreen => 'Puni zaslon';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Odgovorite preko zaključanog zaslona ili trenutne aplikacije';

  @override
  String get incomingUiStylePopup => 'Skočni prozor';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Gornja kartica s opcijama javi se i odbij';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Puni zaslon na zaključanom zaslonu';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android mora dopustiti obavijesti preko cijelog zaslona za Nothing Dialer ili pozivi neće prekriti zaključani zaslon.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Dopusti u Postavkama';

  @override
  String get callDisplaySheetTitle => 'Prikaz poziva';

  @override
  String get callDisplayHideNumberSection => 'Sakrij broj';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Samo za spremljene kontakte. Nepoznati brojevi i dalje pokazuju broj.';

  @override
  String get callDisplayHideSimSection => 'Sakrij pozivnu SIM karticu';

  @override
  String get callDisplayHideNumberIncoming => 'Dolazni pozivi';

  @override
  String get callDisplayHideNumberOutgoing => 'Odlazni pozivi';

  @override
  String get callDisplayHideNumberInCall => 'Tijekom poziva';

  @override
  String get callDisplayHideSimIncoming => 'Dolazni pozivi';

  @override
  String get callDisplayHideSimOutgoing => 'Odlazni pozivi';

  @override
  String get callDisplayHideSimInCall => 'Tijekom poziva';

  @override
  String get defaultSim => 'Zadana SIM kartica';

  @override
  String get simIconColor => 'Boje SIM ikona';

  @override
  String simIconColorFor(String label) {
    return 'Boja ikone $label';
  }

  @override
  String get simIconColorSubtitle => 'Značka u povijesti poziva';

  @override
  String get simIconColorDefault => 'Zadana tema';

  @override
  String get simIconStyleOutline => 'Obris';

  @override
  String get simIconStyleFill => 'Ispunite';

  @override
  String get simIconStyleSection => 'Stil';

  @override
  String get simIconBadgeColor => 'Boja';

  @override
  String get customSimIconColorPicker => 'Boja prilagođene SIM ikone';

  @override
  String get askEveryTime => 'Pitajte svaki put';

  @override
  String get askEveryTimeSubtitle =>
      'Prikaži birač SIM kartice prije svakog poziva';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Nije pronađena nijedna SIM kartica';

  @override
  String couldNotLoadSims(String error) {
    return 'Nije moguće učitati SIM kartice: $error';
  }

  @override
  String get allFavourites => 'Svi favoriti';

  @override
  String get allFavouritesSubtitle =>
      'Promjena redoslijeda, uklanjanje i dodavanje iz kontakata';

  @override
  String get blockedNumbers => 'Blokirani brojevi';

  @override
  String get blockedNumbersSubtitle => 'Pregledajte i deblokirajte brojeve';

  @override
  String get soundsAndVibration => 'Zvukovi i vibracije';

  @override
  String get soundsAndVibrationSubtitle =>
      'Melodija zvona, vibracija, tonovi tipkovnice';

  @override
  String couldNotOpenSettings(String error) {
    return 'Ne mogu otvoriti postavke: $error';
  }

  @override
  String get frequentlyContacted => 'Često kontaktirani';

  @override
  String get numberOfRecords => 'Broj zapisa';

  @override
  String get timePeriod => 'Vremensko razdoblje';

  @override
  String get periodLast24Hours => 'Posljednja 24 sata';

  @override
  String get periodLast24HoursSubtitle => 'Pozivi od prošlog dana';

  @override
  String get periodLast7Days => 'Zadnjih 7 dana';

  @override
  String get periodLast7DaysSubtitle => 'Pozivi od prošlog tjedna';

  @override
  String get periodLast30Days => 'Zadnjih 30 dana';

  @override
  String get periodLast30DaysSubtitle => 'Pozivi iz prošlog mjeseca';

  @override
  String get periodLast12Months => 'Zadnjih 12 mjeseci';

  @override
  String get periodLast12MonthsSubtitle => 'Pozivi iz prošle godine';

  @override
  String get periodAllTime => 'Sve vrijeme';

  @override
  String get periodAllTimeSubtitle => 'Cijela povijest poziva';

  @override
  String get frequentMaxOff => 'Isključeno';

  @override
  String frequentMaxCount(int count) {
    return '$count kontakti';
  }

  @override
  String get torchBlink => 'Treptaj svjetiljke';

  @override
  String get torchIncomingCall => 'Baklja za dolazni poziv';

  @override
  String get torchOutgoingCall => 'Svjetiljka za odlazne pozive';

  @override
  String get torchOngoingCall => 'Baklja poziva u tijeku';

  @override
  String get torchIncomingInterval => 'Dolazni interval treptanja';

  @override
  String get torchOutgoingInterval => 'Odlazni interval treptanja';

  @override
  String get torchOngoingInterval => 'Trajni interval treptanja';

  @override
  String get torchOff => 'Isključeno';

  @override
  String get torchOffIncomingSubtitle => 'Nema baklje dok zvoni';

  @override
  String get torchOffOutgoingSubtitle => 'Nema svjetiljke tijekom biranja';

  @override
  String get torchOffOngoingSubtitle =>
      'Nema svjetiljke tijekom aktivnog poziva';

  @override
  String get torchFixedInterval => 'Fiksni interval';

  @override
  String get torchFixedIntervalSubtitle => 'Trepnite određenom brzinom';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds treptaj';
  }

  @override
  String get flashlightUnavailable =>
      'Svjetiljka nije dostupna na ovom uređaju';

  @override
  String get glyphLights => 'Svjetla glifa';

  @override
  String get glyphCallingAnimation => 'Animacija pozivanja glifa';

  @override
  String get glyphOngoingAnimation => 'Glif animacije poziva u tijeku';

  @override
  String get glyphNone => 'Nijedan';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Onemogući svjetla glifa za odlazne pozive';

  @override
  String get glyphNoneInCallSubtitle =>
      'Onemogućite svjetla glifa dok ste aktivni na pozivu';

  @override
  String get glyphBreathProgress => 'Dah i napredak';

  @override
  String get glyphBreathProgressSubtitle =>
      'Svjetla dišu dok se linija puni više od 65 s';

  @override
  String get glyphAccumulate => 'Akumulirati';

  @override
  String get glyphAccumulateSubtitle =>
      'Akumulacija animacije na svjetlima C1-C4';

  @override
  String get glyphSingle => 'Singl';

  @override
  String get glyphSingleSubtitle => 'Jedno svjetlo koje se kreće preko C1-C4';

  @override
  String get glyphBreath => 'Dah';

  @override
  String get glyphBreathSubtitle => 'Odaberite svjetla i brzinu';

  @override
  String get glyphSteady => 'Postojan';

  @override
  String get glyphSteadySubtitle => 'Odabrana svjetla ostaju uključena';

  @override
  String get breathSettings => 'Postavke disanja';

  @override
  String get activeLights => 'Aktivna svjetla';

  @override
  String lightsCount(int count) {
    return '$count svjetla';
  }

  @override
  String get speedSettings => 'Postavke brzine';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms kašnjenje';
  }

  @override
  String get durationAndSpeed => 'Trajanje i brzina';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s trajanje, ${interval}ms interval';
  }

  @override
  String get cancel => 'Otkazati';

  @override
  String get done => 'Gotovo';

  @override
  String get save => 'Uštedjeti';

  @override
  String get block => 'Blokirati';

  @override
  String get delete => 'Izbrisati';

  @override
  String get recents => 'Nedavni';

  @override
  String get contacts => 'Kontakti';

  @override
  String get hideFavouritesOnRecents => 'Sakrij favorite na Nedavnim';

  @override
  String get showFavouritesOnRecents => 'Prikaži favorite na Nedavnim';

  @override
  String get ongoingCall => 'Poziv u tijeku';

  @override
  String get setAsDefaultTitle => 'POSTAVITE KAO\nZADANO';

  @override
  String get setAsDefaultBody =>
      'Da biste koristili Nothing Dialer, morate ga postaviti kao zadanu telefonsku aplikaciju. To vam omogućuje upravljanje pozivima, pregled povijesti i korištenje Glyph animacija.';

  @override
  String get setAsDefaultButton => 'POSTAVITE KAO ZADANO';

  @override
  String get nothingDialerBrand => 'BIRANJE NIŠTA 1';

  @override
  String get favourites => 'Favoriti';

  @override
  String get addFavourite => 'Dodaj favorit';

  @override
  String get favouritesDrawerHint =>
      'Koristite izbornik za dodavanje kontakata. Dodirnite izvan ladice ili je zatvorite. Označite kontakt zvjezdicom iz njegovih detalja ili dugo pritisnite poziv u Nedavnim.';

  @override
  String get menu => 'Jelovnik';

  @override
  String get noFavouritesYet =>
      'Još nema favorita.\nOtvorite izbornik da biste ga dodali ili označite kontakt zvjezdicom.';

  @override
  String get contactsPermissionNeeded => 'Potrebna je dozvola za kontakte';

  @override
  String get chooseContact => 'Odaberite kontakt';

  @override
  String get noPhone => 'Nema telefona';

  @override
  String get pickNumber => 'Odaberite broj';

  @override
  String get contactHasNoPhone => 'Ovaj kontakt nema telefonski broj';

  @override
  String get blockNumber => 'Broj bloka';

  @override
  String get enterPhoneNumber => 'Unesite broj telefona';

  @override
  String unblockedDisplay(String display) {
    return 'Deblokiran $display';
  }

  @override
  String get couldNotUnblockNumber => 'Nije moguće deblokirati broj';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked blokirano • $matched podudaranje';
  }

  @override
  String get contactsPermissionMissing =>
      'Nedostaje dopuštenje za kontakte. Dodirnite za popravak.';

  @override
  String get noBlockedNumbers => 'Nema blokiranih brojeva';

  @override
  String get unknownContact => 'Nepoznat kontakt';

  @override
  String get unblock => 'Odblokiraj';

  @override
  String get permissionNeeded => 'Potrebno dopuštenje';

  @override
  String get grantPhonePermission =>
      'Dopustite telefonu da vidi vašu povijest poziva.';

  @override
  String get grantContactsPermission =>
      'Dopustite kontaktima da vide vaš adresar.';

  @override
  String get openSettings => 'Otvorite postavke';

  @override
  String get tryAgain => 'Pokušajte ponovno';

  @override
  String get couldNotLoadContacts => 'Nije moguće učitati kontakte';

  @override
  String get contactsLoadError =>
      'Nešto je pošlo po zlu prilikom čitanja vašeg adresara.';

  @override
  String get noContactsFound => 'Nema pronađenih kontakata';

  @override
  String get contactsEmptySubtitle =>
      'Ovdje će se pojaviti kontakti s vašeg uređaja.';

  @override
  String get searchContacts => 'Traži kontakte…';

  @override
  String get searchRecentCalls => 'Pretražite nedavne pozive';

  @override
  String get fromContacts => 'Iz kontakata';

  @override
  String get recentsSearchSection => 'Nedavna pretraga';

  @override
  String get recentsSearchShowContacts => 'Prikaži kontakte u pretrazi';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Dok tražite Nedavne, također prikažite podudarne osobe iz vašeg adresara ispod rezultata povijesti poziva.';

  @override
  String get showMailSyncedContacts =>
      'Prikaži kontakte sinkronizirane s poštom';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Uključi osobe dodane iz e-pošte bez telefonskog broja.';

  @override
  String get voiceSearch => 'Glasovno pretraživanje';

  @override
  String get createNewContact => 'Stvorite novi kontakt';

  @override
  String callError(String error) {
    return 'Pogreška poziva: $error';
  }

  @override
  String get noRecentCalls => 'Nema nedavnih poziva';

  @override
  String get callHistoryEmpty => 'Ovdje će se pojaviti vaša povijest poziva.';

  @override
  String get loadMore => 'Učitaj više';

  @override
  String get frequentlyContactedHeader => 'Često kontaktirani';

  @override
  String get recentHistory => 'Nedavna povijest';

  @override
  String get noFavouritesRecentsHint =>
      'Još nema favorita. Označite kontakt zvjezdicom, dugo pritisnite poziv ili upotrijebite karticu Favoriti.';

  @override
  String get copyNumber => 'Broj kopije';

  @override
  String get editNumberBeforeCall => 'Uredite broj prije poziva';

  @override
  String get removeFromFavourites => 'Ukloni iz favorita';

  @override
  String get addToFavourites => 'Dodaj u favorite';

  @override
  String get blockNumberQuestion => 'Blokirati broj?';

  @override
  String blockNumberConfirm(String number) {
    return 'Više nećete primati pozive ni poruke s $number.';
  }

  @override
  String get blocked => 'Blokiran';

  @override
  String get couldNotBlock => 'Nije moguće blokirati';

  @override
  String get contactNotOnDevice => 'Kontakt nije spremljen na ovom uređaju';

  @override
  String get unblocked => 'deblokiran';

  @override
  String get numberCopied => 'Broj kopiran';

  @override
  String get showLess => 'Prikaži manje';

  @override
  String get showAllTimes => 'Prikaži sva vremena';

  @override
  String mostRecent(String time) {
    return 'Najnovije · $time';
  }

  @override
  String get videoCall => 'Video poziv';

  @override
  String get couldNotPlaceVideoCall => 'Nije moguće uspostaviti videopoziv';

  @override
  String get message => 'Poruka';

  @override
  String get couldNotOpenMessaging =>
      'Nije moguće otvoriti aplikaciju za razmjenu poruka';

  @override
  String get history => 'Povijest';

  @override
  String get viewContact => 'Prikaži kontakt';

  @override
  String get addToContact => 'Dodaj u kontakt';

  @override
  String get callTypeMissed => 'Promašeno';

  @override
  String get callTypeRejected => 'Odbijen';

  @override
  String get callTypeIncoming => 'Dolazni';

  @override
  String get callTypeOutgoing => 'Odlazni';

  @override
  String get today => 'Danas';

  @override
  String get yesterday => 'Jučer';

  @override
  String get justNow => 'Upravo sada';

  @override
  String minutesAgo(int count) {
    return 'Prije $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'prije $count h';
  }

  @override
  String get filterAll => 'Sve';

  @override
  String get filterMissed => 'Promašeno';

  @override
  String get filterContacts => 'Kontakti';

  @override
  String get filterNonContacts => 'Nekontakti';

  @override
  String get iconUpdated =>
      'Ikona ažurirana. Vašem početnom zaslonu može trebati trenutak da se osvježi.';

  @override
  String get iconSavedRelease =>
      'Izbor spremljen. Ikona početnog zaslona ažurira se u verzijama izdanja.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Nije moguće promijeniti ikonu: $error';
  }

  @override
  String get launcherClassicBlack => 'klasična (crna)';

  @override
  String get launcherLight => 'Svjetlo';

  @override
  String get launcherNothingRed => 'Ništa crveno';

  @override
  String get launcherNothingBlue => 'Nothing plava';

  @override
  String get launcherNothingGreen => 'Nothing zelena';

  @override
  String get launcherSolidGreen => 'Puna zelena';

  @override
  String get launcherSolidBlue => 'Puna plava';

  @override
  String get launcherDarkGrey => 'Tamno siva';

  @override
  String get launcherCream => 'Krema';

  @override
  String get launcherRetroPhone => 'Retro telefon';

  @override
  String get launcherRetroPhoneLight => 'Retro telefon (svijetli)';

  @override
  String get voiceSearchUnavailable =>
      'Glasovno pretraživanje nije dostupno na ovom uređaju.';

  @override
  String voiceSearchFailed(String error) {
    return 'Glasovno pretraživanje nije uspjelo: $error';
  }

  @override
  String get customColor => 'Običaj';

  @override
  String get selectColor => 'Odaberite boju';

  @override
  String get reset => 'Resetiraj';

  @override
  String get simPickerTitle => 'Odaberite SIM';

  @override
  String get simChooseForCall => 'Odaberite SIM za ovaj poziv';

  @override
  String get defaultSimAsk => 'Pitajte svaki put';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Kontakt podaci';

  @override
  String get call => 'Poziv';

  @override
  String get share => 'Udio';

  @override
  String get favourite => 'omiljena';

  @override
  String get unfavourite => 'Neomiljeno';

  @override
  String get blockContact => 'Blokiraj kontakt';

  @override
  String get unblockContact => 'Odblokiraj kontakt';

  @override
  String get deleteContact => 'Izbriši kontakt';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-mail';

  @override
  String get ringtone => 'Melodija zvona';

  @override
  String get defaultRingtone => 'Zadano';

  @override
  String get simForContact => 'SIM za ovaj kontakt';

  @override
  String get callHistoryTitle => 'Povijest poziva';

  @override
  String get noCallsWithNumber => 'Nema poziva s ovog broja';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animacija glifa';

  @override
  String get inCallGlyphAnimationStyle => 'Glyph animacija tijekom poziva';

  @override
  String get recordsOff => 'Isključeno';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Zadana SIM kartica';

  @override
  String get nothingPhoneOnly => 'Ništa Samo telefon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Značajke glifa zahtijevaju Nothing Phone';

  @override
  String get custom => 'Običaj';

  @override
  String presetColorHex(String hex) {
    return 'Unaprijed postavljeno · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Prilagođeno · $hex';
  }

  @override
  String get oneContact => '1 kontakt';

  @override
  String upToContacts(int count) {
    return 'Do $count kontakata';
  }

  @override
  String get answerButtonTapSubtitle => 'Dodirnite gumb za odgovor';

  @override
  String get filterCalls => 'Filtrirajte pozive';

  @override
  String get filterTooltip => 'Filter';

  @override
  String get settingsTooltip => 'postavke';

  @override
  String get filterAllSubtitle => 'Cijeli zapisnik poziva';

  @override
  String get filterMissedSubtitle => 'Propušteno i odbijeno';

  @override
  String get filterContactsSubtitle =>
      'Pozivi povezani sa spremljenim kontaktom';

  @override
  String get filterNonContactsSubtitle => 'Brojevi nisu u vašem adresaru';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Poziv u tijeku: $detail';
  }

  @override
  String get defaultSimForCalls => 'Zadana SIM kartica za pozive';

  @override
  String get blinkInterval => 'Interval treptaja';

  @override
  String get close => 'Zatvoriti';

  @override
  String get frequentlyContactedInfoBody =>
      'Prikazuje vaše telefonske brojeve koje ste najčešće pozivali na vrhu kartice Nedavno, na temelju broja dolaznih, odlaznih, propuštenih ili odbijenih poziva sa svakim brojem u vremenskom razdoblju koje odaberete.\n\nBroj zapisa: postavite na 0 da biste ovo isključili. Upotrijebite 1–20 da biste prikazali toliko najboljih kontakata.\n\nRazdoblje se primjenjuje samo kada je prikazan barem jedan kontakt.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count svjetla, ${ms}ms brzina';
  }

  @override
  String get deleteContactQuestion => 'Izbrisati kontakt?';

  @override
  String get deleteContactBody =>
      'Ovaj će kontakt biti trajno izbrisan s vašeg uređaja.';

  @override
  String get blockContactQuestion => 'Blokirati kontakt?';

  @override
  String get unblockContactQuestion => 'Deblokirati kontakt?';

  @override
  String get blockContactBody =>
      'Od ovog kontakta više nećete primati pozive ni poruke.';

  @override
  String get unblockContactBody =>
      'Počet ćete primati pozive i poruke od ovog kontakta.';

  @override
  String get contactBlocked => 'Kontakt blokiran';

  @override
  String get contactUnblocked => 'Kontakt deblokiran';

  @override
  String get noPhoneNumbersToBlock => 'Nema telefonskih brojeva za blokiranje';

  @override
  String get simSameAsSystem => 'Isto kao i sustav';

  @override
  String get simSameAsSystemSubtitle => 'Slijedi zadani SIM u postavkama';

  @override
  String get simAskEveryTimeForContact =>
      'Uvijek prikaži birač SIM kartice za ovaj kontakt';

  @override
  String get ringtoneSetForContact =>
      'Melodija zvona postavljena globalno za ovaj kontakt';

  @override
  String get ringtoneClearedForContact =>
      'Melodija kontakta vraća se na zadane';

  @override
  String get ringtoneSilent => 'Tiho';

  @override
  String failedPickRingtone(String error) {
    return 'Nije uspjelo odabrati melodiju zvona: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Neuspješno postavljanje zvona: $error';
  }

  @override
  String genericError(String error) {
    return 'Pogreška: $error';
  }

  @override
  String get noCallHistoryFound => 'Nije pronađena povijest poziva';

  @override
  String get speedDialVoicemail => 'Brzo biranje: Govorna pošta';

  @override
  String shareContactSubject(String name) {
    return 'Kontakt: $name';
  }

  @override
  String get contactInfo => 'Kontakt podaci';

  @override
  String get dontAskAgainSim => 'Ne pitaj više';

  @override
  String get simDontAskAgainSubtitle =>
      'Koristite ovaj SIM kao zadani (promijenite u postavkama)';

  @override
  String get addContact => 'Dodaj kontakt';

  @override
  String get createContact => 'Stvorite kontakt';

  @override
  String get paste => 'Zalijepiti';

  @override
  String get clear => 'Jasan';

  @override
  String get returnToCall => 'Povratak na poziv';

  @override
  String get numberOfRecordsTitle => 'Broj zapisa';

  @override
  String get recordsPickerSubtitle =>
      'Koliko često kontaktiranih unosa za prikaz (0 = isključeno)';

  @override
  String get torchInfoTitle => 'Treptaj baklje';

  @override
  String get torchInfoBody =>
      'Trepće bljeskalicom kamere tijekom dolaznih, odlaznih ili tekućih poziva. Neovisno o Glyph svjetlima.';

  @override
  String get glyphMapTitle => 'Raspored glifa';

  @override
  String get glyphMapBody =>
      'Ništa Telefon 1 Glif LED zone. Ove kanale koriste odlazne animacije i animacije tijekom poziva.';

  @override
  String get answerMethodTitle => 'Način odgovora';

  @override
  String get glyphOutgoingCallStyleTitle => 'Stil odlaznog poziva';

  @override
  String get glyphInCallAnimationTitle => 'Animacija glifa tijekom poziva';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Baklja za dolazni poziv';

  @override
  String get torchOutgoingTitle => 'Svjetiljka za odlazne pozive';

  @override
  String get torchOngoingTitle => 'Baklja poziva u tijeku';

  @override
  String get timePeriodTitle => 'Vremensko razdoblje';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Izbrisati ovaj poziv iz povijesti?';

  @override
  String get confirmDeleteAllCalls => 'Izbrisati sve pozive s ovim brojem?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Pošaljite poruku';

  @override
  String get addToExistingContactAction => 'Dodaj u kontakt';

  @override
  String get mobileLabel => 'Mobilni';

  @override
  String get callingSimForContactTitle => 'Poziva se SIM za ovaj kontakt';

  @override
  String get contactSettings => 'Postavke kontakta';

  @override
  String get setCallingSim => 'Postavite SIM za pozivanje';

  @override
  String get contactRingtone => 'Zvono kontakta';

  @override
  String get shareContact => 'Podijeli kontakt';

  @override
  String get blockNumbers => 'Blokiraj brojeve';

  @override
  String get unblockNumbers => 'Deblokirajte brojeve';

  @override
  String get connectedApps => 'Povezane aplikacije';

  @override
  String get simNotSet => 'Nije postavljeno';

  @override
  String get ringtoneDefault => 'Zadano';

  @override
  String get customRingtone => 'Običaj';

  @override
  String get aboutSection => 'Oko';

  @override
  String get aboutFeedbackSection => 'O & povratne informacije';

  @override
  String get aboutDescription =>
      'Nothing Dialer je otvorenog koda. Ako ste programer, slobodno možete istražiti kod i dati svoj doprinos.';

  @override
  String get aboutViewSource => 'Pogledajte na GitHubu';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Nije moguće otvoriti vezu';

  @override
  String get reviewSection => 'Pregled';

  @override
  String get reviewDescription =>
      'Uživate u Nothing Dialeru? Vaša ocjena na Google Playu pomaže drugima da pronađu aplikaciju.';

  @override
  String get reviewRateOnPlay => 'Ocijenite na Google Playu';

  @override
  String get reviewRateOnPlaySubtitle => 'Otvara popis Trgovine Play';

  @override
  String get reviewCouldNotOpen => 'Nije moguće otvoriti Google Play';

  @override
  String get breathSpeed => 'Brzina disanja';

  @override
  String get breathSpeedBlinkHint => 'Niže = treptaj, više = sporo disanje';

  @override
  String get speedSliderHint => 'Niže = brže, više = sporije';

  @override
  String get swatchDefault => 'Zadano';

  @override
  String get customAccentColorPicker => 'Prilagođena boja akcenta';

  @override
  String get customLightBackgroundPicker => 'Prilagođena svijetla pozadina';

  @override
  String get customDarkBackgroundPicker => 'Prilagođena tamna pozadina';

  @override
  String get customCallBackgroundPicker => 'Prilagođena pozadina poziva';

  @override
  String get ongoingCallStyleTitle => 'Stil tekućeg poziva';

  @override
  String get glyphMapUnavailable => 'Mapa glifa nije dostupna';

  @override
  String get animationDelayRange => 'Odgoda animacije (1 s - 10 s)';

  @override
  String get animationDelayRangeSingle => 'Odgoda animacije (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Mute';

  @override
  String get inCallKeypad => 'Tipkovnica';

  @override
  String get inCallSpeaker => 'Zvučnik';

  @override
  String get inCallMore => 'Više';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefon';

  @override
  String get inCallAddCall => 'Dodaj poziv';

  @override
  String get inCallChangeSim => 'Promijeni SIM';

  @override
  String get inCallDecline => 'Pad';

  @override
  String get inCallAnswer => 'Odgovor';

  @override
  String get inCallMessage => 'Poruka';

  @override
  String get inCallCalling => 'Pozivanje…';

  @override
  String get inCallIncoming => 'Dolazni poziv';

  @override
  String get inCallSelectSim => 'Odaberite SIM…';

  @override
  String get inCallSwitchingSim => 'Promjena SIM-a…';

  @override
  String get inCallCallEnded => 'Poziv završen';

  @override
  String inCallCallingVia(String sim) {
    return 'Zvanje putem $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Zvanje putem <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Odaberite SIM za ovaj poziv';

  @override
  String get inCallDragAnswerDecline =>
      'Povucite desno za odgovor · Povucite lijevo za odbijanje';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobitel $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Trenutno)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Nazovi putem <b>$sim</b> od';
  }

  @override
  String get inCallCallFrom => 'Poziv od';

  @override
  String get inCallUnknown => 'Nepoznato';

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
  String get selectContactRingtone => 'Odaberite melodiju zvona kontakta';

  @override
  String get speakToSearchPrompt => 'Govorite za pretraživanje';

  @override
  String get phonePermissionRequired => 'Potrebno dopuštenje telefona';

  @override
  String callFailed(String error) {
    return 'Poziv nije uspio: $error';
  }

  @override
  String get callPermissionDenied => 'Dopuštenje za poziv odbijeno';

  @override
  String get alreadyDefaultDialer =>
      'Već je postavljeno kao zadani birač brojeva';

  @override
  String get resetCustomization => 'Poništi prilagodbu';

  @override
  String get resetCustomizationSubtitle =>
      'Vraćanje odabranih postavki na zadane';

  @override
  String get resetCustomizationInfoTitle => 'Što se resetira';

  @override
  String get resetCustomizationInfoBody =>
      'Oni se vraćaju na svoje zadane postavke:\n\n• Jezik (zadano za uređaj)\n• Tema, pozadina, naglasak i pozadinske boje poziva\n• Fontovi i ikona aplikacije\n• Boje i stilovi SIM značke\n• Način odgovaranja\n• Treperenje svjetiljke tijekom poziva\n• Glif pozivanja i animacije tijekom poziva\n• Često kontaktirano (broj i vremensko razdoblje)\n\nNije promijenjeno: zadana SIM kartica, blokirani brojevi, nedavna pretraga i favoriti.';

  @override
  String get resetCustomizationConfirmTitle => 'Poništiti prilagodbu?';

  @override
  String get resetCustomizationConfirmBody =>
      'Odabrane postavke će se vratiti na zadane vrijednosti. Zadana SIM kartica, blokirani brojevi, nedavni i omiljeni brojevi ostaju isti.';

  @override
  String get resetCustomizationDone => 'Postavke se vraćaju na zadane';

  @override
  String get defaultDialerTitle => 'POSTAVI KAO\nZADANO';

  @override
  String get defaultDialerBody =>
      'Za korištenje aplikacije Nothing Dialer morate je postaviti kao zadanu aplikaciju telefona. To vam omogućuje upravljanje pozivima, pregled povijesti i korištenje Glyph animacija.';

  @override
  String get defaultDialerButton => 'POSTAVI KAO ZADANO';

  @override
  String get appIconPickerTitle => 'Ikona aplikacije';

  @override
  String get iconUpdatedApplied =>
      'Ikona ažurirana. Početnom zaslonu može trebati trenutak za osvježavanje.';

  @override
  String get iconUpdatedSaved =>
      'Odabir spremljen. Ikona početnog zaslona ažurira se u završnim verzijama.';

  @override
  String get contactAvatarStyleNormal => 'Normalno';

  @override
  String get contactAvatarStyleNothing => 'Nothing stil';

  @override
  String contactsCount(int count) {
    return '$count kontakata';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count poziva u odabranom razdoblju';
  }

  @override
  String get notifChannelOngoingCalls => 'Tekući pozivi';

  @override
  String get notifChannelIncomingCalls => 'Dolazni pozivi';

  @override
  String get notifChannelMissedCalls => 'Propušteni pozivi';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Dolazni poziv od $number';
  }

  @override
  String get notifTapToReturn => 'Dodirnite za povratak na poziv';

  @override
  String get inCallUnmute => 'Uključi zvuk';

  @override
  String get inCallEnd => 'Završi';

  @override
  String get missedCallSingle => 'Propušten poziv';

  @override
  String missedCallCount(int count) {
    return '$count propuštenih poziva';
  }

  @override
  String get missedCallBack => 'Uzvrati poziv';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Dodijelite dopuštenje telefona za uzvraćanje poziva';

  @override
  String get nativeCannotPlaceCall => 'Nije moguće uspostaviti poziv';

  @override
  String get nativeCallFailedGeneric => 'Poziv nije uspio';

  @override
  String get quickReplyInClass => 'Na nastavi sam';

  @override
  String get quickReplyCallBack => 'Nazvat ću vas natrag.';

  @override
  String get quickReplyCallLater => 'Nazvat ću vas kasnije.';

  @override
  String get quickReplyInBus => 'U autobusu sam';

  @override
  String get quickReplyWriteOwn => 'Napišite vlastitu poruku...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Na ovom uređaju nije instaliran prepoznavač govora. Instalirajte Google aplikaciju ili omogućite Device Speech Services.';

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
