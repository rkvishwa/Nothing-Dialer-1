// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Semmi Tárcsázó';

  @override
  String get settings => 'Beállítások elemre';

  @override
  String get settingsSearchHint => 'Keresési beállítások';

  @override
  String get settingsSearchNoResults => 'Nem találhatók beállítások';

  @override
  String get general => 'Általános';

  @override
  String get appearanceSection => 'Megjelenés';

  @override
  String get inCallScreenSection => 'Hívás közbeni képernyő';

  @override
  String get simAndCallsSection => 'SIM és hívások';

  @override
  String get callListsSection => 'Híváslisták';

  @override
  String get contactsAndRecentsSection => 'Kapcsolatok és friss hírek';

  @override
  String get glyphCallingSection => 'Glyph – hívás';

  @override
  String get glyphOngoingSection => 'Jelkép – hívás közben';

  @override
  String get torchIncomingGroup => 'Bejövő';

  @override
  String get torchOutgoingGroup => 'Kimenő';

  @override
  String get torchDuringCallGroup => 'Hívás közben';

  @override
  String get theme => 'Téma';

  @override
  String get themeSystemDefault => 'Rendszer alapértelmezett';

  @override
  String get themeLight => 'Fény';

  @override
  String get themeDark => 'Sötét';

  @override
  String get themeFollowSystem => 'Kövesse a rendszerbeállításokat';

  @override
  String get themeAlwaysLight => 'Mindig használjon világos témát';

  @override
  String get themeAlwaysDark => 'Mindig használjon sötét témát';

  @override
  String get language => 'Nyelv';

  @override
  String get languageDeviceDefault => 'Eszköz alapértelmezett';

  @override
  String get languagePickerTitle => 'Nyelv';

  @override
  String get languageSearchHint => 'Nyelvek keresése';

  @override
  String get font => 'Betűtípus';

  @override
  String get fontSystem => 'Rendszer alapértelmezett';

  @override
  String get fontNdot => 'Semmi (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Egyes betűtípusok nem tartalmaznak minden írásrendszert. Töltse le ezt a csomagot, hogy minden nyelv megfelelően jelenjen meg.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Ezek a betűtípusok már le vannak töltve erre az eszközre.';

  @override
  String get fontNotoDownload => 'Többnyelvű betűtípusok';

  @override
  String get fontNotoDownloading => 'Letöltés…';

  @override
  String get fontNotoReady => 'Letöltve';

  @override
  String get fontNotoDownloadFailed =>
      'A betűtípus letöltése nem sikerült. Ellenőrizze a kapcsolatot, és próbálja újra.';

  @override
  String get fontNotoUseAfterDownload =>
      'Töltsön le többnyelvű betűtípusokat a teljes nyelvi támogatáshoz';

  @override
  String get fontPickerTitle => 'Betűtípus';

  @override
  String get fontPreviewSample => 'Semmi Tárcsázó';

  @override
  String get fontAppWide => 'Alkalmazás betűtípusa';

  @override
  String get fontApplyTo => 'Alkalmazni';

  @override
  String get fontApplyEntireApp => 'A teljes alkalmazás';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Ugyanaz a betűtípus mindenhol, a hívás közben is';

  @override
  String get fontApplyTitlesOnly => 'Címek és fejlécek';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Csak nagy címek és szakaszfejlécek';

  @override
  String get fontApplyCustomize => 'Testreszabás';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Válasszon betűtípust képernyőnként és szövegtípusonként';

  @override
  String get fontCustomizeSection => 'Testreszabás képernyő szerint';

  @override
  String get fontCustomizeScreenHint =>
      'Válasszon betűtípust minden szövegstílushoz. A változatlan stílusok a fenti alkalmazás betűtípusát használják.';

  @override
  String get fontResetScreen => 'Reset';

  @override
  String get fontUsesAppDefault => 'Ugyanaz, mint az alkalmazás betűtípusa';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count egyedi stílusok';
  }

  @override
  String get fontCustomizeGroupCalls => 'Hívások és emberek';

  @override
  String get fontCustomizeGroupDialer => 'Tárcsázó';

  @override
  String get fontCustomizeGroupApp => 'Alkalmazás és rendszer';

  @override
  String get fontCustomizeEditScreens =>
      'Képernyőnkénti betűtípusok szerkesztése';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Érintsen meg egy képernyőt, majd állítsa be a szövegstílusokat';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count képernyők testre szabva';
  }

  @override
  String fontRolePickerTitle(String role) {
    return '$role betűtípusa';
  }

  @override
  String get fontChipSystem => 'Rendszer';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Oldal címe';

  @override
  String get fontRoleSectionHeader => 'Szakaszfejléc';

  @override
  String get fontRolePrimary => 'Elsődleges szöveg';

  @override
  String get fontRoleSecondary => 'Másodlagos szöveg';

  @override
  String get fontRoleButton => 'Gombok';

  @override
  String get fontRoleDialKey => 'Tárcsázó billentyűi';

  @override
  String get fontSurfaceRecents => 'Legutóbbiak';

  @override
  String get fontSurfaceContacts => 'Kapcsolatok';

  @override
  String get fontSurfaceSettings => 'Beállítások elemre';

  @override
  String get fontSurfaceDialpad => 'Tárcsázó';

  @override
  String get fontSurfaceShell => 'Navigáció';

  @override
  String get fontSurfaceDefaultDialer => 'Alapértelmezett tárcsázó prompt';

  @override
  String get fontSurfaceFavourites => 'Kedvencek';

  @override
  String get fontSurfaceBlocked => 'Blokkolt számok';

  @override
  String get fontSurfaceContactDetail => 'Elérhetőségi adatok';

  @override
  String get fontSurfaceCallHistory => 'Hívástörténet';

  @override
  String get fontSurfaceSheets => 'Lapok és komissiók';

  @override
  String get fontSurfaceInCall => 'Hívás közbeni képernyő';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font – a teljes alkalmazás';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font – csak címek';
  }

  @override
  String get fontSubtitleCustomize => 'Egyedi képernyőnként';

  @override
  String get fontTextSizeSection => 'Szöveg mérete';

  @override
  String get fontTextSizeTitle => 'Címek';

  @override
  String get fontTextSizeSubtitle => 'Feliratok';

  @override
  String get fontTextSizeContent => 'Törzsszöveg';

  @override
  String get fontTextSizeHint =>
      'A jelenlegi mérete középen van. Szükség szerint tolja kisebbre vagy nagyobbra.';

  @override
  String get fontTextSizeDefault => 'Alapértelmezett';

  @override
  String get fontTextSizeCustom => 'Egyedi méretek';

  @override
  String get fontTextSizeReset => 'Visszaállítás alapértelmezettre';

  @override
  String get fontTextSizePreviewLabel => 'Előnézet';

  @override
  String get background => 'Háttér';

  @override
  String get accent => 'Hangsúly';

  @override
  String get lightBackground => 'világos háttér';

  @override
  String get lightAccent => 'Könnyű akcentus';

  @override
  String get darkBackground => 'Sötét háttér';

  @override
  String get darkAccent => 'Sötét akcentus';

  @override
  String get callBackground => 'Hívás háttér';

  @override
  String get contactPhotos => 'Kapcsolatfelvételi fotók';

  @override
  String get contactPhotoDisplayMode => 'Megjelenítési mód';

  @override
  String get contactPhotoModeOff => 'Ki';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Csak kezdőbetűk megjelenítése, névjegyfotók nélkül';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Az alakzatra vágott fényképek megjelenítése listákban és hívásokban';

  @override
  String get contactPhotoModeFullscreen => 'Teljes képernyő';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Használja a névjegy fényképét háttérként a részleteken és a hívás közbeni képernyőkön';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Háttér pozíciója';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Teljes képernyő';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'A fénykép kitölti a teljes képernyőt a tartalom mögött';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Felső terület';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Fénykép a felső félben, kisebb nagyítás, több látszik az arcból';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Középen';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Fénykép függőlegesen középre igazítva a képernyőn';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Alsó terület';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Fénykép a képernyő alsó felében';

  @override
  String get contactAvatarShape => 'Avatar forma';

  @override
  String get contactAvatarShapeSubtitle =>
      'A névjegyekben, a kedvencekben és a hívás képernyőjén lévő avatarokhoz használt alakzat';

  @override
  String get contactAvatarShapeCircle => 'Kör';

  @override
  String get contactAvatarShapeRoundedSquare => 'Lekerekített négyzet';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Gyémánt';

  @override
  String get contactAvatarShapeHexagon => 'Hatszög';

  @override
  String get contactAvatarShapeOctagon => 'Nyolcszög';

  @override
  String get contactAvatarShapeStar => 'Csillag';

  @override
  String get contactAvatarShapeShield => 'Pajzs';

  @override
  String get contactAvatarShapePentagon => 'Pentagon';

  @override
  String get recentsContactPhotosSection => 'Legutóbbiak';

  @override
  String get recentsShowContactPhotos =>
      'Fényképek megjelenítése a Legutóbbi részben';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Névjegyfotók megjelenítése a Legutóbbi képernyőn. Alapértelmezés szerint ki.';

  @override
  String get recentsAvatarShape => 'Legutóbbi avatar alakzat';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Csak a Legutóbbi képernyőn az avatarokhoz használt alakzat';

  @override
  String get contactAvatarSize => 'Névjegyek avatarjának mérete';

  @override
  String get contactAvatarSizeSubtitle =>
      'Az avatarok mérete a névjegyekben, a kedvencekben és a névjegyadatokban';

  @override
  String get recentsAvatarSize => 'Legutóbbiak avatárának mérete';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Az avatarok mérete a Legutóbbiak listában';

  @override
  String get openDialpadOnLaunch =>
      'Tárcsázóbillentyűzet megnyitása indításkor';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'A számbillentyűzet megjelenítése az alkalmazás megnyitásakor';

  @override
  String get dialpadDeleteButton => 'Törlés gomb';

  @override
  String get dialpadDeleteColorDefault => 'Téma színe';

  @override
  String get dialpadDeleteSize => 'Méret';

  @override
  String get customDialpadDeletePicker => 'Törlés gomb színe';

  @override
  String get contactPhotoPreviewContacts => 'Kapcsolatok';

  @override
  String get contactPhotoPreviewRecents => 'Legutóbbiak';

  @override
  String get contactPhotoPreviewBothOn =>
      'A kapcsolatok és a Legutóbbi mappában látható fotók';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fényképek csak a névjegyekben - A Legutóbbiak kezdőbetűket jelenítenek meg';

  @override
  String get contactPhotoPickFromGallery => 'Válassz a galériából';

  @override
  String get contactPhotoRemove => 'Fotó eltávolítása';

  @override
  String get contactPhotoUpdated => 'A kapcsolatfelvétel fotója frissítve';

  @override
  String get contactPhotoRemoved => 'Névjegyfotó eltávolítva';

  @override
  String get contactPhotoPickError =>
      'Nem sikerült frissíteni a névjegy fotóját';

  @override
  String get contactPhotoCropTitle => 'Fénykép kivágása';

  @override
  String get contactPhotoCropDone => 'Kész';

  @override
  String get contactPhotoCropCancel => 'Mégse';

  @override
  String get appIcon => 'App ikonra';

  @override
  String get answerMethod => 'Válasz módszer';

  @override
  String get answerSlide => 'Csúsztassa a választ';

  @override
  String get answerSlideSubtitle =>
      'Csúsztassa az ujját balra/jobbra a sávon, mint a Google Phone';

  @override
  String get answerButton => 'Gombérintése';

  @override
  String get answerButtonSubtitle =>
      'Koppintson a válasz vagy elutasítás gombra';

  @override
  String get answerHuawei => 'Huawei stílus';

  @override
  String get answerHuaweiSubtitle =>
      'Húzza a kört a zöld telefonra a fogadáshoz';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei – húzza zöldre/pirosra';

  @override
  String get answerWithVolumeKey => 'Hívásfogadó gomb';

  @override
  String get answerWithVolumeKeySubtitle =>
      'A hangerőgombok fogadják a bejövő hívást';

  @override
  String get endCallWithPowerKey => 'Hívásbefejező gomb';

  @override
  String get endCallWithPowerKeySubtitle =>
      'A bekapcsológomb elutasítja a bejövő hívást vagy befejezi az aktuális hívást';

  @override
  String get calling => 'Hívás';

  @override
  String get callDisplay => 'Hívás kijelző';

  @override
  String get callDisplaySubtitleDefault => 'Név és szám megjelenítése';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Név csak bejövőnél';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Név csak kimenőnél';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Nevezd csak hívás közben';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'A SIM rejtett bejövőnél';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing =>
      'SIM rejtve a kimenő üzeneteknél';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'A SIM hívás közben elrejtve';

  @override
  String get incomingUi => 'Bejövő hívás';

  @override
  String get incomingUiSubtitleDefault =>
      'Teljes képernyő zárolva és feloldva is';

  @override
  String get incomingUiSheetTitle => 'Bejövő hívás';

  @override
  String get incomingUiWhenLocked => 'Amikor a telefon zárolva van';

  @override
  String get incomingUiWhenUnlocked =>
      'A kezdőképernyőn vagy más alkalmazásokban';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Amikor a Nothing Dialer alkalmazásban van, a bejövő hívások alkalmazáson belüli kártyát használnak. A kezdőképernyőn vagy más alkalmazásokban a rendszer felugró ablaka jelenik meg.';

  @override
  String get incomingUiStyleFullscreen => 'Teljes képernyő';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Válasz a zárolási képernyő vagy az aktuális alkalmazás felett';

  @override
  String get incomingUiStylePopup => 'Felugró ablak';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Felső kártya fogadás és elutasítás gombokkal';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Zárolási képernyő teljes képernyőn';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Az Androidnak engedélyeznie kell a teljes képernyős értesítéseket a Nothing Dialer számára, különben a hívások nem fedik le a zárolási képernyőt.';

  @override
  String get incomingUiFullScreenPermissionAction =>
      'Engedélyezés a Beállításokban';

  @override
  String get callDisplaySheetTitle => 'Hívás kijelző';

  @override
  String get callDisplayHideNumberSection => 'Szám elrejtése';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Csak a mentett névjegyekhez. Az ismeretlen számok továbbra is a számot mutatják.';

  @override
  String get callDisplayHideSimSection => 'Hívó SIM elrejtése';

  @override
  String get callDisplayHideNumberIncoming => 'Bejövő hívások';

  @override
  String get callDisplayHideNumberOutgoing => 'Kimenő hívások';

  @override
  String get callDisplayHideNumberInCall => 'Hívás közben';

  @override
  String get callDisplayHideSimIncoming => 'Bejövő hívások';

  @override
  String get callDisplayHideSimOutgoing => 'Kimenő hívások';

  @override
  String get callDisplayHideSimInCall => 'Hívás közben';

  @override
  String get defaultSim => 'Alapértelmezett SIM';

  @override
  String get simIconColor => 'SIM ikon színei';

  @override
  String simIconColorFor(String label) {
    return '$label ikon színe';
  }

  @override
  String get simIconColorSubtitle => 'Jelvény a híváslistában';

  @override
  String get simIconColorDefault => 'Alapértelmezett téma';

  @override
  String get simIconStyleOutline => 'Vázlat';

  @override
  String get simIconStyleFill => 'Töltse ki';

  @override
  String get simIconStyleSection => 'Stílus';

  @override
  String get simIconBadgeColor => 'Szín';

  @override
  String get customSimIconColorPicker => 'Egyedi SIM ikon színe';

  @override
  String get askEveryTime => 'Kérdezd meg minden alkalommal';

  @override
  String get askEveryTimeSubtitle =>
      'A SIM-választó megjelenítése minden hívás előtt';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Nem található SIM-kártya';

  @override
  String couldNotLoadSims(String error) {
    return 'Nem sikerült betölteni a SIM-kártyákat: $error';
  }

  @override
  String get allFavourites => 'Minden kedvenc';

  @override
  String get allFavouritesSubtitle =>
      'A névjegyek átrendezése, eltávolítása és hozzáadása';

  @override
  String get blockedNumbers => 'Blokkolt számok';

  @override
  String get blockedNumbersSubtitle => 'Számok megtekintése és feloldása';

  @override
  String get soundsAndVibration => 'Hangok és rezgés';

  @override
  String get soundsAndVibrationSubtitle => 'Csengőhang, rezgés, tárcsahangok';

  @override
  String couldNotOpenSettings(String error) {
    return 'Nem sikerült megnyitni a beállításokat: $error';
  }

  @override
  String get frequentlyContacted => 'Gyakran felkeresett';

  @override
  String get numberOfRecords => 'Rekordok száma';

  @override
  String get timePeriod => 'Időszak';

  @override
  String get periodLast24Hours => 'Az elmúlt 24 óra';

  @override
  String get periodLast24HoursSubtitle => 'Hívások az elmúlt napból';

  @override
  String get periodLast7Days => 'Az elmúlt 7 nap';

  @override
  String get periodLast7DaysSubtitle => 'Hívások az elmúlt hétről';

  @override
  String get periodLast30Days => 'Az elmúlt 30 nap';

  @override
  String get periodLast30DaysSubtitle => 'Hívások az elmúlt hónapból';

  @override
  String get periodLast12Months => 'Az elmúlt 12 hónap';

  @override
  String get periodLast12MonthsSubtitle => 'Hívások az elmúlt évből';

  @override
  String get periodAllTime => 'Minden alkalommal';

  @override
  String get periodAllTimeSubtitle => 'Teljes hívástörténet';

  @override
  String get frequentMaxOff => 'Le';

  @override
  String frequentMaxCount(int count) {
    return '$count névjegyek';
  }

  @override
  String get torchBlink => 'Fáklya pislogás';

  @override
  String get torchIncomingCall => 'Bejövő hívás fáklya';

  @override
  String get torchOutgoingCall => 'Kimenő hívás fáklya';

  @override
  String get torchOngoingCall => 'Folyamatos hívás fáklya';

  @override
  String get torchIncomingInterval => 'Bejövő pislogási intervallum';

  @override
  String get torchOutgoingInterval => 'Kimenő pislogási intervallum';

  @override
  String get torchOngoingInterval => 'Folyamatos pislogási intervallum';

  @override
  String get torchOff => 'Le';

  @override
  String get torchOffIncomingSubtitle => 'Csengetés közben nincs fáklya';

  @override
  String get torchOffOutgoingSubtitle => 'Tárcsázás közben nincs zseblámpa';

  @override
  String get torchOffOngoingSubtitle => 'Nincs zseblámpa aktív hívás közben';

  @override
  String get torchFixedInterval => 'Fix intervallum';

  @override
  String get torchFixedIntervalSubtitle => 'Beállított sebességgel villog';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds villog';
  }

  @override
  String get flashlightUnavailable =>
      'A zseblámpa nem érhető el ezen az eszközön';

  @override
  String get glyphLights => 'Glyph Lights';

  @override
  String get glyphCallingAnimation => 'Glyph hívó animáció';

  @override
  String get glyphOngoingAnimation => 'Glyph folyamatban lévő hívás animáció';

  @override
  String get glyphNone => 'Egyik sem';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Kapcsolja ki a Glyph fényeket a kimenő hívásoknál';

  @override
  String get glyphNoneInCallSubtitle =>
      'Kapcsolja ki a Glyph fényeket aktív hívás közben';

  @override
  String get glyphBreathProgress => 'Breath & Haladás';

  @override
  String get glyphBreathProgressSubtitle =>
      'A fények lélegzik, miközben a vonal megtelik 65 másodperc felett';

  @override
  String get glyphAccumulate => 'Felhalmozódni';

  @override
  String get glyphAccumulateSubtitle => 'Animáció halmozódása a C1-C4 lámpákon';

  @override
  String get glyphSingle => 'Egyetlen';

  @override
  String get glyphSingleSubtitle => 'Egyetlen lámpa mozog a C1-C4 között';

  @override
  String get glyphBreath => 'Lehelet';

  @override
  String get glyphBreathSubtitle => 'Válasszon fényeket és sebességet';

  @override
  String get glyphSteady => 'Állandó';

  @override
  String get glyphSteadySubtitle => 'A kiválasztott lámpák égve maradnak';

  @override
  String get breathSettings => 'Légzési beállítások';

  @override
  String get activeLights => 'Aktív fények';

  @override
  String lightsCount(int count) {
    return '$count fények';
  }

  @override
  String get speedSettings => 'Sebesség beállítások';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms késleltetés';
  }

  @override
  String get durationAndSpeed => 'Időtartam és sebesség';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s időtartam, ${interval}ms intervallum';
  }

  @override
  String get cancel => 'Mégsem';

  @override
  String get done => 'Kész';

  @override
  String get save => 'Megtakarítás';

  @override
  String get block => 'Tömb';

  @override
  String get delete => 'Töröl';

  @override
  String get recents => 'Legutóbbiak';

  @override
  String get contacts => 'Kapcsolatok';

  @override
  String get hideFavouritesOnRecents =>
      'Kedvencek elrejtése a Legutóbbi oldalon';

  @override
  String get showFavouritesOnRecents =>
      'Kedvencek megjelenítése a Legutóbbi oldalon';

  @override
  String get ongoingCall => 'Folyamatos hívás';

  @override
  String get setAsDefaultTitle => 'BEÁLLÍTÁS MINT\nALAPÉRTELMEZETT';

  @override
  String get setAsDefaultBody =>
      'A Nothing Dialer használatához be kell állítani alapértelmezett telefonalkalmazásként. Ez lehetővé teszi a hívások kezelését, az előzmények megtekintését és a Glyph animációk használatát.';

  @override
  String get setAsDefaultButton => 'BEÁLLÍTÁS ALAPÉRTÉKÉRE';

  @override
  String get nothingDialerBrand => 'SEMMI tárcsázó 1';

  @override
  String get favourites => 'Kedvencek';

  @override
  String get addFavourite => 'Kedvenc hozzáadása';

  @override
  String get favouritesDrawerHint =>
      'Névjegyek hozzáadásához használja a menüt. Koppintson a fiókon kívülre, vagy húzza be a fiókot. Csillagozzon meg egy névjegyet az adatai közül, vagy nyomja meg hosszan a hívást a Legutóbbiak menüben.';

  @override
  String get menu => 'Menü';

  @override
  String get noFavouritesYet =>
      'Még nincs kedvenc.\nNyissa meg a menüt egy névjegy hozzáadásához, vagy csillagozza meg a névjegyet.';

  @override
  String get contactsPermissionNeeded =>
      'Kapcsolatfelvételi engedély szükséges';

  @override
  String get chooseContact => 'Válasszon névjegyet';

  @override
  String get noPhone => 'Nincs telefon';

  @override
  String get pickNumber => 'Válassz számot';

  @override
  String get contactHasNoPhone => 'Ennek a kapcsolatnak nincs telefonszáma';

  @override
  String get blockNumber => 'Blokkszám';

  @override
  String get enterPhoneNumber => 'Adja meg a telefonszámot';

  @override
  String unblockedDisplay(String display) {
    return 'Feloldva $display';
  }

  @override
  String get couldNotUnblockNumber =>
      'Nem sikerült feloldani a szám blokkolását';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked blokkolva • $matched egyezett';
  }

  @override
  String get contactsPermissionMissing =>
      'Hiányzik a kapcsolattartási engedély. Koppintson a javításhoz.';

  @override
  String get noBlockedNumbers => 'Nincsenek letiltott számok';

  @override
  String get unknownContact => 'Ismeretlen kapcsolattartó';

  @override
  String get unblock => 'Blokkolás feloldása';

  @override
  String get permissionNeeded => 'Engedély szükséges';

  @override
  String get grantPhonePermission =>
      'Adjon engedélyt a telefonnak a híváselőzmények megtekintéséhez.';

  @override
  String get grantContactsPermission =>
      'Adjon engedélyt a kapcsolatoknak a címjegyzék megtekintéséhez.';

  @override
  String get openSettings => 'Nyissa meg a Beállítások lehetőséget';

  @override
  String get tryAgain => 'Próbáld újra';

  @override
  String get couldNotLoadContacts => 'Nem sikerült betölteni a névjegyeket';

  @override
  String get contactsLoadError => 'Hiba történt a címjegyzéked olvasásakor.';

  @override
  String get noContactsFound => 'Nem találhatók névjegyek';

  @override
  String get contactsEmptySubtitle =>
      'Itt jelennek meg az eszközéről származó névjegyek.';

  @override
  String get searchContacts => 'Névjegyek keresése…';

  @override
  String get searchRecentCalls => 'A legutóbbi hívások keresése';

  @override
  String get fromContacts => 'A névjegyekből';

  @override
  String get recentsSearchSection => 'Legutóbbi keresés';

  @override
  String get recentsSearchShowContacts =>
      'Névjegyek megjelenítése a keresésben';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'A Legutóbbiak keresése közben a híváslista eredményei alatt is jelenítse meg a megfelelő személyeket a címjegyzékéből.';

  @override
  String get showMailSyncedContacts =>
      'E-maillel szinkronizált névjegyek megjelenítése';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Tartalmazza a telefonszám nélkül e-mailből hozzáadott személyeket is.';

  @override
  String get voiceSearch => 'Hangalapú keresés';

  @override
  String get createNewContact => 'Új kapcsolat létrehozása';

  @override
  String callError(String error) {
    return 'Hívási hiba: $error';
  }

  @override
  String get noRecentCalls => 'Nincsenek legutóbbi hívások';

  @override
  String get callHistoryEmpty => 'A híváslista itt fog megjelenni.';

  @override
  String get loadMore => 'Töltsön be többet';

  @override
  String get frequentlyContactedHeader => 'Gyakran felkeresett';

  @override
  String get recentHistory => 'Legújabb történelem';

  @override
  String get noFavouritesRecentsHint =>
      'Még nincs kedvenc. Csillagozza meg a névjegyet, tartsa lenyomva a hívást, vagy használja a Kedvencek lapot.';

  @override
  String get copyNumber => 'Szám másolata';

  @override
  String get editNumberBeforeCall => 'Hívás előtt módosítsa a számot';

  @override
  String get removeFromFavourites => 'Eltávolítás a kedvencek közül';

  @override
  String get addToFavourites => 'Hozzáadás a kedvencekhez';

  @override
  String get blockNumberQuestion => 'Szám letiltása?';

  @override
  String blockNumberConfirm(String number) {
    return 'A továbbiakban nem fog hívásokat vagy SMS-eket fogadni a következőtől: $number.';
  }

  @override
  String get blocked => 'Zárolt';

  @override
  String get couldNotBlock => 'Nem sikerült blokkolni';

  @override
  String get contactNotOnDevice => 'A névjegy nincs mentve ezen az eszközön';

  @override
  String get unblocked => 'Feloldva';

  @override
  String get numberCopied => 'Szám másolva';

  @override
  String get showLess => 'Mutass kevesebbet';

  @override
  String get showAllTimes => 'Minden időpont megjelenítése';

  @override
  String mostRecent(String time) {
    return 'Legutóbbi · $time';
  }

  @override
  String get videoCall => 'Videohívás';

  @override
  String get couldNotPlaceVideoCall => 'Nem sikerült videohívást kezdeményezni';

  @override
  String get message => 'Üzenet';

  @override
  String get couldNotOpenMessaging =>
      'Nem sikerült megnyitni az üzenetküldő alkalmazást';

  @override
  String get history => 'Történelem';

  @override
  String get viewContact => 'Névjegy megtekintése';

  @override
  String get addToContact => 'Hozzáadás a névjegyhez';

  @override
  String get callTypeMissed => 'Elmaradt';

  @override
  String get callTypeRejected => 'Elutasítva';

  @override
  String get callTypeIncoming => 'Bejövő';

  @override
  String get callTypeOutgoing => 'Kimenő';

  @override
  String get today => 'Ma';

  @override
  String get yesterday => 'Tegnap';

  @override
  String get justNow => 'Éppen most';

  @override
  String minutesAgo(int count) {
    return '$count perce';
  }

  @override
  String hoursAgo(int count) {
    return '$count órája';
  }

  @override
  String get filterAll => 'Minden';

  @override
  String get filterMissed => 'Elmaradt';

  @override
  String get filterContacts => 'Kapcsolatok';

  @override
  String get filterNonContacts => 'Nem érintkezés';

  @override
  String get iconUpdated =>
      'Ikon frissítve. A kezdőképernyő frissítése eltarthat egy ideig.';

  @override
  String get iconSavedRelease =>
      'Választás mentve. A kezdőképernyő ikonja a kiadás buildjei során frissül.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Nem sikerült megváltoztatni az ikont: $error';
  }

  @override
  String get launcherClassicBlack => 'Klasszikus (fekete)';

  @override
  String get launcherLight => 'Fény';

  @override
  String get launcherNothingRed => 'Semmi piros';

  @override
  String get launcherNothingBlue => 'Nothing kék';

  @override
  String get launcherNothingGreen => 'Nothing zöld';

  @override
  String get launcherSolidGreen => 'Egyszínű zöld';

  @override
  String get launcherSolidBlue => 'Egyszínű kék';

  @override
  String get launcherDarkGrey => 'Sötétszürke';

  @override
  String get launcherCream => 'Krém';

  @override
  String get launcherRetroPhone => 'Retro telefon';

  @override
  String get launcherRetroPhoneLight => 'Retro telefon (világos)';

  @override
  String get voiceSearchUnavailable =>
      'A hangalapú keresés nem érhető el ezen az eszközön.';

  @override
  String voiceSearchFailed(String error) {
    return 'A hangalapú keresés sikertelen: $error';
  }

  @override
  String get customColor => 'Szokás';

  @override
  String get selectColor => 'Válasszon színt';

  @override
  String get reset => 'Reset';

  @override
  String get simPickerTitle => 'Válassza a SIM lehetőséget';

  @override
  String get simChooseForCall => 'Válassza a SIM-kártyát ehhez a híváshoz';

  @override
  String get defaultSimAsk => 'Kérdezd meg minden alkalommal';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Elérhetőségek';

  @override
  String get call => 'Hívás';

  @override
  String get share => 'Részesedés';

  @override
  String get favourite => 'Kedvenc';

  @override
  String get unfavourite => 'Nem kedvenc';

  @override
  String get blockContact => 'Névjegy blokkolása';

  @override
  String get unblockContact => 'Kapcsolat feloldása';

  @override
  String get deleteContact => 'Névjegy törlése';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'Email';

  @override
  String get ringtone => 'Csengőhang';

  @override
  String get defaultRingtone => 'Alapértelmezett';

  @override
  String get simForContact => 'SIM-kártya ehhez a névjegyhez';

  @override
  String get callHistoryTitle => 'Hívástörténet';

  @override
  String get noCallsWithNumber => 'Nincs hívás ezen a számon';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Glyph animáció';

  @override
  String get inCallGlyphAnimationStyle => 'Hívás közbeni Glyph animáció';

  @override
  String get recordsOff => 'Le';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Alapértelmezett SIM';

  @override
  String get nothingPhoneOnly => 'Semmi Csak Telefon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'A Glyph funkciókhoz semmi telefon szükséges';

  @override
  String get custom => 'Szokás';

  @override
  String presetColorHex(String hex) {
    return 'Előre beállított · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Egyéni · $hex';
  }

  @override
  String get oneContact => '1 kapcsolat';

  @override
  String upToContacts(int count) {
    return 'Akár $count névjegy';
  }

  @override
  String get answerButtonTapSubtitle => 'A válaszhoz érintse meg a gombot';

  @override
  String get filterCalls => 'Hívások szűrése';

  @override
  String get filterTooltip => 'Szűrő';

  @override
  String get settingsTooltip => 'Beállítások elemre';

  @override
  String get filterAllSubtitle => 'Teljes hívásnapló';

  @override
  String get filterMissedSubtitle => 'Kihagyott és elutasított';

  @override
  String get filterContactsSubtitle => 'Mentett névjegyhez tartozó hívások';

  @override
  String get filterNonContactsSubtitle => 'A számok nincsenek a címjegyzékében';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Folyamatban lévő hívás: $detail';
  }

  @override
  String get defaultSimForCalls => 'Alapértelmezett SIM a hívásokhoz';

  @override
  String get blinkInterval => 'Pislogás intervallum';

  @override
  String get close => 'Közeli';

  @override
  String get frequentlyContactedInfoBody =>
      'A Legutóbbiak lap tetején jeleníti meg a leggyakrabban hívott telefonszámokat annak alapján, hogy hány bejövő, kimenő, nem fogadott vagy elutasított hívás volt az egyes számokkal a választott időszakban.\n\nRekordok száma: állítsa 0-ra a kikapcsoláshoz. Használja az 1–20-at, hogy megmutassa, hány fő névjegy.\n\nAz időtartam csak akkor érvényes, ha legalább egy kapcsolat látható.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count fények, ${ms}ms sebesség';
  }

  @override
  String get deleteContactQuestion => 'Törli a névjegyet?';

  @override
  String get deleteContactBody =>
      'Ez a névjegy véglegesen törlődik az eszközéről.';

  @override
  String get blockContactQuestion => 'Letiltja a névjegyet?';

  @override
  String get unblockContactQuestion => 'Feloldja a névjegy tiltását?';

  @override
  String get blockContactBody =>
      'A továbbiakban nem fog hívásokat vagy SMS-eket fogadni ettől a névjegytől.';

  @override
  String get unblockContactBody =>
      'Hívásokat és SMS-eket fog kapni ettől a kapcsolattól.';

  @override
  String get contactBlocked => 'Névjegy blokkolva';

  @override
  String get contactUnblocked => 'Kapcsolat feloldva';

  @override
  String get noPhoneNumbersToBlock => 'Nincsenek letiltható telefonszámok';

  @override
  String get simSameAsSystem => 'Ugyanaz, mint a rendszer';

  @override
  String get simSameAsSystemSubtitle =>
      'Követi az alapértelmezett SIM-kártyát a Beállításokban';

  @override
  String get simAskEveryTimeForContact =>
      'Mindig jelenítse meg a SIM-választót ehhez a névjegyhez';

  @override
  String get ringtoneSetForContact =>
      'Csengőhang globálisan beállítva ehhez a névjegyhez';

  @override
  String get ringtoneClearedForContact =>
      'A kapcsolattartó csengőhangja visszaállt az alapértelmezettre';

  @override
  String get ringtoneSilent => 'Néma';

  @override
  String failedPickRingtone(String error) {
    return 'Nem sikerült kiválasztani a csengőhangot: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Nem sikerült beállítani a csengőhangot: $error';
  }

  @override
  String genericError(String error) {
    return 'Hiba: $error';
  }

  @override
  String get noCallHistoryFound => 'Nem található híváslista';

  @override
  String get speedDialVoicemail => 'Gyorstárcsázás: Hangposta';

  @override
  String shareContactSubject(String name) {
    return 'Elérhetőség: $name';
  }

  @override
  String get contactInfo => 'Elérhetőségi adatok';

  @override
  String get dontAskAgainSim => 'Ne kérdezz többet';

  @override
  String get simDontAskAgainSubtitle =>
      'Használja ezt a SIM-kártyát alapértelmezettként (módosítás a Beállításokban)';

  @override
  String get addContact => 'Névjegy hozzáadása';

  @override
  String get createContact => 'Kapcsolat létrehozása';

  @override
  String get paste => 'Paszta';

  @override
  String get clear => 'Világos';

  @override
  String get returnToCall => 'Vissza a híváshoz';

  @override
  String get numberOfRecordsTitle => 'Rekordok száma';

  @override
  String get recordsPickerSubtitle =>
      'Hány gyakran keresett bejegyzést kell megjeleníteni (0 = kikapcsolva)';

  @override
  String get torchInfoTitle => 'Fáklya pislog';

  @override
  String get torchInfoBody =>
      'Bejövő, kimenő vagy folyamatban lévő hívások közben villog a fényképezőgép vakuja. Független a Glyph fényektől.';

  @override
  String get glyphMapTitle => 'Karakter elrendezés';

  @override
  String get glyphMapBody =>
      'Semmi Telefon 1 Glyph LED zónák. A kimenő és a hívás közbeni animációk ezeket a csatornákat használják.';

  @override
  String get answerMethodTitle => 'Válasz módszer';

  @override
  String get glyphOutgoingCallStyleTitle => 'Kimenő hívás stílusa';

  @override
  String get glyphInCallAnimationTitle => 'Glyph hívás közbeni animáció';

  @override
  String get themePickerTitle => 'Téma';

  @override
  String get torchIncomingTitle => 'Bejövő hívás fáklya';

  @override
  String get torchOutgoingTitle => 'Kimenő hívás fáklya';

  @override
  String get torchOngoingTitle => 'Folyamatos hívás fáklya';

  @override
  String get timePeriodTitle => 'Időszak';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Törli ezt a hívást az előzményekből?';

  @override
  String get confirmDeleteAllCalls => 'Törli az összes hívást ezzel a számmal?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Üzenet küldése';

  @override
  String get addToExistingContactAction => 'Hozzáadás névjegyhez';

  @override
  String get mobileLabel => 'Mozgó';

  @override
  String get callingSimForContactTitle => 'SIM hívása ehhez a névjegyhez';

  @override
  String get contactSettings => 'Kapcsolati beállítások';

  @override
  String get setCallingSim => 'Hívó SIM beállítása';

  @override
  String get contactRingtone => 'Kapcsolati csengőhang';

  @override
  String get shareContact => 'Névjegy megosztása';

  @override
  String get blockNumbers => 'Számok blokkolása';

  @override
  String get unblockNumbers => 'Számok blokkolásának feloldása';

  @override
  String get connectedApps => 'Csatlakoztatott alkalmazások';

  @override
  String get simNotSet => 'Nincs beállítva';

  @override
  String get ringtoneDefault => 'Alapértelmezett';

  @override
  String get customRingtone => 'Szokás';

  @override
  String get aboutSection => 'Körülbelül';

  @override
  String get aboutFeedbackSection => 'Névjegy és visszajelzés';

  @override
  String get aboutDescription =>
      'A Nothing Dialer nyílt forráskódú. Ha Ön fejlesztő, szívesen fedezi fel a kódot, és járul hozzá.';

  @override
  String get aboutViewSource => 'Megtekintés a GitHubon';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Nem sikerült megnyitni a linket';

  @override
  String get reviewSection => 'Tekintse át';

  @override
  String get reviewDescription =>
      'Élvezed a Semmit Tárcsázót? A Google Playen adott értékelése segít másoknak megtalálni az alkalmazást.';

  @override
  String get reviewRateOnPlay => 'Értékeljen a Google Playen';

  @override
  String get reviewRateOnPlaySubtitle => 'Megnyitja a Play Áruház adatlapját';

  @override
  String get reviewCouldNotOpen => 'Nem sikerült megnyitni a Google Playt';

  @override
  String get breathSpeed => 'Légzési sebesség';

  @override
  String get breathSpeedBlinkHint => 'Alsó = pislogás, magasabb = lassú légzés';

  @override
  String get speedSliderHint => 'Alacsonyabb = gyorsabb, magasabb = lassabb';

  @override
  String get swatchDefault => 'Alapértelmezett';

  @override
  String get customAccentColorPicker => 'Egyedi kiemelő szín';

  @override
  String get customLightBackgroundPicker => 'Egyedi világos háttér';

  @override
  String get customDarkBackgroundPicker => 'Egyedi sötét háttér';

  @override
  String get customCallBackgroundPicker => 'Egyedi hívás háttér';

  @override
  String get ongoingCallStyleTitle => 'Folyamatos hívás stílusa';

  @override
  String get glyphMapUnavailable => 'Glyph térkép nem érhető el';

  @override
  String get animationDelayRange => 'Animáció késleltetése (1 mp - 10 mp)';

  @override
  String get animationDelayRangeSingle =>
      'Animáció késleltetése (0,1 mp - 10 mp)';

  @override
  String get inCallMute => 'Néma';

  @override
  String get inCallKeypad => 'Billentyűzet';

  @override
  String get inCallSpeaker => 'Hangszóró';

  @override
  String get inCallMore => 'Több';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefon';

  @override
  String get inCallAddCall => 'Hívás hozzáadása';

  @override
  String get inCallChangeSim => 'SIM csere';

  @override
  String get inCallDecline => 'Hanyatlás';

  @override
  String get inCallAnswer => 'Válasz';

  @override
  String get inCallMessage => 'Üzenet';

  @override
  String get inCallCalling => 'Hívás…';

  @override
  String get inCallIncoming => 'Bejövő hívás';

  @override
  String get inCallSelectSim => 'SIM-kártya kiválasztása…';

  @override
  String get inCallSwitchingSim => 'SIM váltás…';

  @override
  String get inCallCallEnded => 'A hívás véget ért';

  @override
  String inCallCallingVia(String sim) {
    return 'Hívás a $sim számon keresztül';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Hívás a következő számon: <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Válassza a SIM-kártyát ehhez a híváshoz';

  @override
  String get inCallDragAnswerDecline =>
      'Húzza jobbra a válaszhoz · Húzza balra az elutasításhoz';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (jelenlegi)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Hívjon a <b>$sim</b> számon innen';
  }

  @override
  String get inCallCallFrom => 'Hívás innen:';

  @override
  String get inCallUnknown => 'Ismeretlen';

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
  String get selectContactRingtone => 'Válassza ki a névjegy csengőhangját';

  @override
  String get speakToSearchPrompt => 'Beszéljen a kereséshez';

  @override
  String get phonePermissionRequired => 'Telefonos engedély szükséges';

  @override
  String callFailed(String error) {
    return 'Sikertelen hívás: $error';
  }

  @override
  String get callPermissionDenied => 'Hívási engedély megtagadva';

  @override
  String get alreadyDefaultDialer =>
      'Már be van állítva alapértelmezett tárcsázóként';

  @override
  String get resetCustomization => 'Állítsa vissza a testreszabást';

  @override
  String get resetCustomizationSubtitle =>
      'A kiválasztott beállítások visszaállítása az alapértelmezett értékekre';

  @override
  String get resetCustomizationInfoTitle => 'Mi lesz visszaállítva';

  @override
  String get resetCustomizationInfoBody =>
      'Ezek visszaállnak az alapértelmezett értékekre:\n\n• Nyelv (alapértelmezett eszköz)\n• Téma, háttér, ékezet és hívás háttérszínei\n• Betűtípusok és alkalmazásikon\n• SIM-jelvény színei és stílusai\n• Válaszmód\n• A zseblámpa villog hívás közben\n• Glifhívások és hívás közbeni animációk\n• A jelek hívása és a hívás közbeni animációk\nnem változott alapértelmezett SIM, blokkolt számok, legutóbbi keresés és kedvencek.';

  @override
  String get resetCustomizationConfirmTitle => 'Visszaállítja a testreszabást?';

  @override
  String get resetCustomizationConfirmBody =>
      'A kiválasztott beállítások visszaállnak az alapértelmezett értékekre. Az alapértelmezett SIM-kártya, a blokkolt számok, a legutóbbi számok és a kedvencek változatlanok maradnak.';

  @override
  String get resetCustomizationDone =>
      'A beállítások visszaállnak az alapértelmezett értékekre';

  @override
  String get defaultDialerTitle => 'BEÁLLÍTÁS\nALAPÉRTELMEZETTKÉNT';

  @override
  String get defaultDialerBody =>
      'A Nothing Dialer használatához be kell állítania alapértelmezett telefonalkalmazásként. Ez lehetővé teszi a hívások kezelését, az előzmények megtekintését és a Glyph animációk használatát.';

  @override
  String get defaultDialerButton => 'BEÁLLÍTÁS ALAPÉRTELMEZETTKÉNT';

  @override
  String get appIconPickerTitle => 'Alkalmazásikon';

  @override
  String get iconUpdatedApplied =>
      'Ikon frissítve. A kezdőképernyő frissülése eltarthat egy pillanatig.';

  @override
  String get iconUpdatedSaved =>
      'Választás mentve. A kezdőképernyő ikonja a kiadási buildekben frissül.';

  @override
  String get contactAvatarStyleNormal => 'Normál';

  @override
  String get contactAvatarStyleNothing => 'Nothing stílus';

  @override
  String contactsCount(int count) {
    return '$count névjegy';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count hívás a kiválasztott időszakban';
  }

  @override
  String get notifChannelOngoingCalls => 'Folyamatban lévő hívások';

  @override
  String get notifChannelIncomingCalls => 'Bejövő hívások';

  @override
  String get notifChannelMissedCalls => 'Nem fogadott hívások';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Bejövő hívás innen: $number';
  }

  @override
  String get notifTapToReturn => 'Koppintson a híváshoz való visszatéréshez';

  @override
  String get inCallUnmute => 'Némítás feloldása';

  @override
  String get inCallEnd => 'Befejezés';

  @override
  String get missedCallSingle => 'Nem fogadott hívás';

  @override
  String missedCallCount(int count) {
    return '$count nem fogadott hívás';
  }

  @override
  String get missedCallBack => 'Visszahívás';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Adjon telefonengedélyt a visszahíváshoz';

  @override
  String get nativeCannotPlaceCall => 'Nem sikerült hívást indítani';

  @override
  String get nativeCallFailedGeneric => 'Sikertelen hívás';

  @override
  String get quickReplyInClass => 'Órán vagyok';

  @override
  String get quickReplyCallBack => 'Visszahívom.';

  @override
  String get quickReplyCallLater => 'Később hívlak.';

  @override
  String get quickReplyInBus => 'Buszon vagyok';

  @override
  String get quickReplyWriteOwn => 'Saját üzenet írása...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Nincs beszédfelismerő telepítve erre az eszközre. Telepítse a Google alkalmazást, vagy engedélyezze a Device Speech Services szolgáltatást.';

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
