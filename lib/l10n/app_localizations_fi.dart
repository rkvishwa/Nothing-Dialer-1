// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Ei mitään Dialer';

  @override
  String get settings => 'Asetukset';

  @override
  String get settingsSearchHint => 'Hakuasetukset';

  @override
  String get settingsSearchNoResults => 'Asetuksia ei löytynyt';

  @override
  String get general => 'Kenraali';

  @override
  String get appearanceSection => 'Ulkonäkö';

  @override
  String get inCallScreenSection => 'Puhelun näyttö';

  @override
  String get simAndCallsSection => 'SIM ja puhelut';

  @override
  String get callListsSection => 'Puhelulistat';

  @override
  String get contactsAndRecentsSection => 'Yhteystiedot ja viimeisimmät tiedot';

  @override
  String get glyphCallingSection => 'Glyph - soittaminen';

  @override
  String get glyphOngoingSection => 'Glyph – puhelun aikana';

  @override
  String get torchIncomingGroup => 'Saapuva';

  @override
  String get torchOutgoingGroup => 'Lähtevät';

  @override
  String get torchDuringCallGroup => 'Puhelun aikana';

  @override
  String get theme => 'Teema';

  @override
  String get themeSystemDefault => 'Järjestelmän oletusarvo';

  @override
  String get themeLight => 'Kevyt';

  @override
  String get themeDark => 'Tumma';

  @override
  String get themeFollowSystem => 'Seuraa järjestelmäasetuksia';

  @override
  String get themeAlwaysLight => 'Käytä aina vaaleaa teemaa';

  @override
  String get themeAlwaysDark => 'Käytä aina tummaa teemaa';

  @override
  String get language => 'Kieli';

  @override
  String get languageDeviceDefault => 'Laitteen oletusarvo';

  @override
  String get languagePickerTitle => 'Kieli';

  @override
  String get languageSearchHint => 'Hae kieliä';

  @override
  String get font => 'Fontti';

  @override
  String get fontSystem => 'Järjestelmän oletus';

  @override
  String get fontNdot => 'Ei mitään (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Kaikki fontit eivät tue kaikkia kirjoitusjärjestelmiä. Lataa tämä paketti, jotta kaikki kielet näkyvät oikein.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Nämä fontit on jo ladattu tähän laitteeseen.';

  @override
  String get fontNotoDownload => 'Monikieliset fontit';

  @override
  String get fontNotoDownloading => 'Ladataan…';

  @override
  String get fontNotoReady => 'Ladattu';

  @override
  String get fontNotoDownloadFailed =>
      'Fontin lataus epäonnistui. Tarkista yhteys ja yritä uudelleen.';

  @override
  String get fontNotoUseAfterDownload =>
      'Lataa monikieliset fontit täyttä kielitukea varten';

  @override
  String get fontPickerTitle => 'Fontti';

  @override
  String get fontPreviewSample => 'Ei mitään Dialer';

  @override
  String get fontAppWide => 'Sovelluksen fontti';

  @override
  String get fontApplyTo => 'Hae osoitteeseen';

  @override
  String get fontApplyEntireApp => 'Koko sovellus';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Sama fontti kaikkialla, myös puhelun aikana';

  @override
  String get fontApplyTitlesOnly => 'Otsikot ja otsikot';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Vain suuret otsikot ja osioiden otsikot';

  @override
  String get fontApplyCustomize => 'Mukauta';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Valitse fontti näytön ja tekstityypin mukaan';

  @override
  String get fontCustomizeSection => 'Mukauta näytön mukaan';

  @override
  String get fontCustomizeScreenHint =>
      'Valitse kirjasin jokaiselle tekstityylille. Muuttumattomat tyylit käyttävät yllä olevaa sovellusfonttia.';

  @override
  String get fontResetScreen => 'Nollaa';

  @override
  String get fontUsesAppDefault => 'Sama kuin sovelluksen fontti';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count mukautetut tyylit';
  }

  @override
  String get fontCustomizeGroupCalls => 'Puhelut & ihmiset';

  @override
  String get fontCustomizeGroupDialer => 'Soittaja';

  @override
  String get fontCustomizeGroupApp => 'Sovellus ja järjestelmä';

  @override
  String get fontCustomizeEditScreens => 'Muokkaa näyttökohtaisia fontteja';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Napauta näyttöä ja säädä sitten tekstin tyylejä';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Räätälöidyt $count-näytöt';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fontti $role:lle';
  }

  @override
  String get fontChipSystem => 'Järjestelmä';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Sivun otsikko';

  @override
  String get fontRoleSectionHeader => 'Osion otsikko';

  @override
  String get fontRolePrimary => 'Ensisijainen teksti';

  @override
  String get fontRoleSecondary => 'Toissijainen teksti';

  @override
  String get fontRoleButton => 'Painikkeet';

  @override
  String get fontRoleDialKey => 'Näppäimistön näppäimet';

  @override
  String get fontSurfaceRecents => 'Viimeaikaiset';

  @override
  String get fontSurfaceContacts => 'Yhteystiedot';

  @override
  String get fontSurfaceSettings => 'Asetukset';

  @override
  String get fontSurfaceDialpad => 'Näppäimistö';

  @override
  String get fontSurfaceShell => 'Navigointi';

  @override
  String get fontSurfaceDefaultDialer => 'Oletusvalintakehote';

  @override
  String get fontSurfaceFavourites => 'Suosikit';

  @override
  String get fontSurfaceBlocked => 'Estetyt numerot';

  @override
  String get fontSurfaceContactDetail => 'Yhteystiedot';

  @override
  String get fontSurfaceCallHistory => 'Puheluhistoria';

  @override
  String get fontSurfaceSheets => 'Arkit ja poimijat';

  @override
  String get fontSurfaceInCall => 'Puhelun näyttö';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - koko sovellus';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - vain otsikot';
  }

  @override
  String get fontSubtitleCustomize => 'Mukautettu näyttöä kohden';

  @override
  String get fontTextSizeSection => 'Tekstin koko';

  @override
  String get fontTextSizeTitle => 'Otsikot';

  @override
  String get fontTextSizeSubtitle => 'Tekstitykset';

  @override
  String get fontTextSizeContent => 'Runkoteksti';

  @override
  String get fontTextSizeHint =>
      'Nykyinen koko on keskellä. Työnnä pienemmäksi tai suuremmaksi tarpeen mukaan.';

  @override
  String get fontTextSizeDefault => 'Oletus';

  @override
  String get fontTextSizeCustom => 'Mukautetut koot';

  @override
  String get fontTextSizeReset => 'Palauta oletusarvo';

  @override
  String get fontTextSizePreviewLabel => 'Esikatselu';

  @override
  String get background => 'Tausta';

  @override
  String get accent => 'Aksentti';

  @override
  String get lightBackground => 'vaalea tausta';

  @override
  String get lightAccent => 'Kevyt aksentti';

  @override
  String get darkBackground => 'tumma tausta';

  @override
  String get darkAccent => 'Tumma aksentti';

  @override
  String get callBackground => 'Puhelun tausta';

  @override
  String get contactPhotos => 'Yhteystiedot kuvat';

  @override
  String get contactPhotoDisplayMode => 'Näyttötila';

  @override
  String get contactPhotoModeOff => 'Pois päältä';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Näytä vain nimikirjaimet, ei yhteystietoja';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Näytä muotoon leikatut valokuvat luetteloissa ja puheluissa';

  @override
  String get contactPhotoModeFullscreen => 'Koko näyttö';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Käytä yhteystietokuvaa taustana yksityiskohdissa ja puhelun aikana';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Taustan sijainti';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Koko näyttö';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Kuva täyttää koko näytön sisällön takana';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Yläosa';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Kuva yläpuoliskossa, vähemmän zoomia, kasvot näkyvät paremmin';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Keskellä';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Kuva pystysuunnassa keskitettynä näytöllä';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Alaosa';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Kuva näytön alapuoliskossa';

  @override
  String get contactAvatarShape => 'Avatarin muoto';

  @override
  String get contactAvatarShapeSubtitle =>
      'Muoto, jota käytetään avatareissa yhteystiedoissa, suosikeissa ja puhelunäytössä';

  @override
  String get contactAvatarShapeCircle => 'Ympyrä';

  @override
  String get contactAvatarShapeRoundedSquare => 'Pyöristetty neliö';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'Timantti';

  @override
  String get contactAvatarShapeHexagon => 'Kuusikulmainen';

  @override
  String get contactAvatarShapeOctagon => 'Kahdeksankulmio';

  @override
  String get contactAvatarShapeStar => 'Tähti';

  @override
  String get contactAvatarShapeShield => 'Kilpi';

  @override
  String get contactAvatarShapePentagon => 'Pentagon';

  @override
  String get recentsContactPhotosSection => 'Viimeaikaiset';

  @override
  String get recentsShowContactPhotos => 'Näytä kuvat viimeisimmistä';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Näytä kontaktien valokuvat Viimeaikaiset-näytössä. Oletuksena pois päältä.';

  @override
  String get recentsAvatarShape => 'Viimeaikainen avatar-muoto';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Muoto, jota käytetään avatareille vain Äskettäin -näytössä';

  @override
  String get contactAvatarSize => 'Yhteystiedon avatarin koko';

  @override
  String get contactAvatarSizeSubtitle =>
      'Avatar-kuvien koko yhteystiedoissa, suosikeissa ja yhteystietojen tiedoissa';

  @override
  String get recentsAvatarSize => 'Viimeisimpien avatarin koko';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Avatar-kuvien koko Viimeisimmät-luettelossa';

  @override
  String get openDialpadOnLaunch => 'Avaa näppäimistö käynnistyksen yhteydessä';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Näytä näppäimistö, kun avaat sovelluksen';

  @override
  String get dialpadDeleteButton => 'Poistopainike';

  @override
  String get dialpadDeleteColorDefault => 'Teeman väri';

  @override
  String get dialpadDeleteSize => 'Koko';

  @override
  String get customDialpadDeletePicker => 'Poistopainikkeen väri';

  @override
  String get contactPhotoPreviewContacts => 'Yhteystiedot';

  @override
  String get contactPhotoPreviewRecents => 'Viimeaikaiset';

  @override
  String get contactPhotoPreviewBothOn =>
      'Valokuvat näkyvät yhteystiedoissa ja Viimeaikaisissa';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Valokuvat vain yhteystiedoissa - Äskettäiset näyttää nimikirjaimet';

  @override
  String get contactPhotoPickFromGallery => 'Valitse galleriasta';

  @override
  String get contactPhotoRemove => 'Poista valokuva';

  @override
  String get contactPhotoUpdated => 'Yhteystiedot päivitetty';

  @override
  String get contactPhotoRemoved => 'Yhteyshenkilön kuva poistettu';

  @override
  String get contactPhotoPickError =>
      'Yhteystietokuvan päivittäminen epäonnistui';

  @override
  String get contactPhotoCropTitle => 'Rajaa valokuva';

  @override
  String get contactPhotoCropDone => 'Valmis';

  @override
  String get contactPhotoCropCancel => 'Peruuta';

  @override
  String get appIcon => 'Sovelluskuvake';

  @override
  String get answerMethod => 'Vastausmenetelmä';

  @override
  String get answerSlide => 'Vastaa liu\'uttamalla';

  @override
  String get answerSlideSubtitle =>
      'Pyyhkäise palkkia vasemmalle/oikealle, kuten Google Phone';

  @override
  String get answerButton => 'Painikkeen napautus';

  @override
  String get answerButtonSubtitle =>
      'Napauta vastaus- tai hylkäämispainikkeita';

  @override
  String get answerHuawei => 'Huawein tyyliin';

  @override
  String get answerHuaweiSubtitle =>
      'Vastaa vetämällä ympyrä vihreän puhelimen kohdalle';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei – vedä vihreään/punaiseen';

  @override
  String get answerWithVolumeKey => 'Vastausnäppäin';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Äänenvoimakkuusnäppäimet vastaavat saapuvaan puheluun';

  @override
  String get endCallWithPowerKey => 'Lopeta puhelu -näppäin';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Virtapainike hylkää saapuvan puhelun tai lopettaa nykyisen puhelun';

  @override
  String get calling => 'Soittaminen';

  @override
  String get callDisplay => 'Puhelun näyttö';

  @override
  String get callDisplaySubtitleDefault => 'Näytä nimi ja numero';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nimi vain saapuessa';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing =>
      'Nimi vain lähtevissä tapauksissa';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Nimeä vain puhelun aikana';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM piilotettu saapuville';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing =>
      'SIM piilotettu lähtevissä yhteyksissä';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'SIM piilotettu puhelun aikana';

  @override
  String get incomingUi => 'Saapuva puhelu';

  @override
  String get incomingUiSubtitleDefault => 'Koko näyttö lukittuna ja avattuna';

  @override
  String get incomingUiSheetTitle => 'Saapuva puhelu';

  @override
  String get incomingUiWhenLocked => 'Kun puhelin on lukittu';

  @override
  String get incomingUiWhenUnlocked =>
      'Aloitusnäytössä tai muissa sovelluksissa';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Kun olet Nothing Dialerissa, saapuvat puhelut käyttävät sovelluksen sisäistä korttia. Järjestelmän ponnahdusikkunaa käytetään aloitusnäytössä tai muissa sovelluksissa.';

  @override
  String get incomingUiStyleFullscreen => 'Koko näyttö';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Vastaa lukitusnäytön tai nykyisen sovelluksen päällä';

  @override
  String get incomingUiStylePopup => 'Ponnahdusikkuna';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Yläkortti vastaus- ja hylkäyspainikkeilla';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Lukitusnäyttö koko näytöllä';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Androidin on sallittava koko näytön ilmoitukset sovellukselle Nothing Dialer, muuten puhelut eivät peitä lukitusnäyttöä.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Salli asetuksissa';

  @override
  String get callDisplaySheetTitle => 'Puhelun näyttö';

  @override
  String get callDisplayHideNumberSection => 'Piilota numero';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Vain tallennetuille yhteystiedoille. Tuntemattomat numerot näyttävät edelleen numeron.';

  @override
  String get callDisplayHideSimSection => 'Piilota soittava SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Saapuvat puhelut';

  @override
  String get callDisplayHideNumberOutgoing => 'Lähtevät puhelut';

  @override
  String get callDisplayHideNumberInCall => 'Puhelun aikana';

  @override
  String get callDisplayHideSimIncoming => 'Saapuvat puhelut';

  @override
  String get callDisplayHideSimOutgoing => 'Lähtevät puhelut';

  @override
  String get callDisplayHideSimInCall => 'Puhelun aikana';

  @override
  String get defaultSim => 'Oletus-SIM';

  @override
  String get simIconColor => 'SIM-kuvakkeen värit';

  @override
  String simIconColorFor(String label) {
    return '$label kuvakkeen väri';
  }

  @override
  String get simIconColorSubtitle => 'Tunnus puheluhistoriassa';

  @override
  String get simIconColorDefault => 'Teeman oletus';

  @override
  String get simIconStyleOutline => 'Outline';

  @override
  String get simIconStyleFill => 'Täytä';

  @override
  String get simIconStyleSection => 'Tyyli';

  @override
  String get simIconBadgeColor => 'Väri';

  @override
  String get customSimIconColorPicker => 'Mukautettu SIM-kuvakkeen väri';

  @override
  String get askEveryTime => 'Kysy joka kerta';

  @override
  String get askEveryTimeSubtitle =>
      'Näytä SIM-valitsin ennen jokaista puhelua';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'SIM-kortteja ei löytynyt';

  @override
  String couldNotLoadSims(String error) {
    return 'SIM-kortteja ei voitu ladata: $error';
  }

  @override
  String get allFavourites => 'Kaikki suosikit';

  @override
  String get allFavouritesSubtitle =>
      'Järjestä uudelleen, poista ja lisää yhteystiedoista';

  @override
  String get blockedNumbers => 'Estetyt numerot';

  @override
  String get blockedNumbersSubtitle => 'Tarkastele numeroita ja poista esto';

  @override
  String get soundsAndVibration => 'Äänet ja värinä';

  @override
  String get soundsAndVibrationSubtitle =>
      'Soittoääni, värinä, valintanäppäimen äänet';

  @override
  String couldNotOpenSettings(String error) {
    return 'Asetuksia ei voitu avata: $error';
  }

  @override
  String get frequentlyContacted => 'Usein oltu yhteydessä';

  @override
  String get numberOfRecords => 'Tietueiden määrä';

  @override
  String get timePeriod => 'Aikajakso';

  @override
  String get periodLast24Hours => 'Viimeiset 24 tuntia';

  @override
  String get periodLast24HoursSubtitle => 'Puhelut viime päivästä';

  @override
  String get periodLast7Days => 'Viimeiset 7 päivää';

  @override
  String get periodLast7DaysSubtitle => 'Puhelut viime viikolta';

  @override
  String get periodLast30Days => 'Viimeiset 30 päivää';

  @override
  String get periodLast30DaysSubtitle => 'Puhelut kuluneelta kuukaudelta';

  @override
  String get periodLast12Months => 'Viimeiset 12 kuukautta';

  @override
  String get periodLast12MonthsSubtitle => 'Puhelut kuluneelta vuodelta';

  @override
  String get periodAllTime => 'Koko ajan';

  @override
  String get periodAllTimeSubtitle => 'Koko puheluhistoria';

  @override
  String get frequentMaxOff => 'Pois';

  @override
  String frequentMaxCount(int count) {
    return '$count yhteystiedot';
  }

  @override
  String get torchBlink => 'Soihdun vilkku';

  @override
  String get torchIncomingCall => 'Saapuvan puhelun taskulamppu';

  @override
  String get torchOutgoingCall => 'Lähtevän puhelun taskulamppu';

  @override
  String get torchOngoingCall => 'Jatkuva puhelu taskulamppu';

  @override
  String get torchIncomingInterval => 'Tulevan vilkkumisen aikaväli';

  @override
  String get torchOutgoingInterval => 'Lähtevän vilkkumisen aikaväli';

  @override
  String get torchOngoingInterval => 'Jatkuva vilkkuminen';

  @override
  String get torchOff => 'Pois';

  @override
  String get torchOffIncomingSubtitle => 'Ei taskulamppua soitettaessa';

  @override
  String get torchOffOutgoingSubtitle => 'Ei taskulamppua valittaessa';

  @override
  String get torchOffOngoingSubtitle =>
      'Ei taskulamppua aktiivisen puhelun aikana';

  @override
  String get torchFixedInterval => 'Kiinteä intervalli';

  @override
  String get torchFixedIntervalSubtitle => 'Vilkkuu asetetulla nopeudella';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds vilkkuu';
  }

  @override
  String get flashlightUnavailable =>
      'Taskulamppu ei ole käytettävissä tällä laitteella';

  @override
  String get glyphLights => 'Glyph Lights';

  @override
  String get glyphCallingAnimation => 'Glyph kutsuvan animaatio';

  @override
  String get glyphOngoingAnimation =>
      'Glyph käynnissä olevan puhelun animaatio';

  @override
  String get glyphNone => 'Ei mitään';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Poista Glyph-valot käytöstä lähteville puheluille';

  @override
  String get glyphNoneInCallSubtitle =>
      'Poista Glyph-valot käytöstä puhelun aikana';

  @override
  String get glyphBreathProgress => 'Breath & Progress';

  @override
  String get glyphBreathProgressSubtitle =>
      'Valot hengittävät, kun jono täyttyy yli 65 sekunnissa';

  @override
  String get glyphAccumulate => 'Kerää';

  @override
  String get glyphAccumulateSubtitle => 'Keräävä animaatio valoissa C1-C4';

  @override
  String get glyphSingle => 'Sinkku';

  @override
  String get glyphSingleSubtitle => 'Yksittäinen valo liikkuu C1-C4 poikki';

  @override
  String get glyphBreath => 'Hengitä';

  @override
  String get glyphBreathSubtitle => 'Valitse valot ja nopeus';

  @override
  String get glyphSteady => 'Vakaa';

  @override
  String get glyphSteadySubtitle => 'Valitut valot jäävät päälle';

  @override
  String get breathSettings => 'Hengitysasetukset';

  @override
  String get activeLights => 'Aktiiviset valot';

  @override
  String lightsCount(int count) {
    return '$count valot';
  }

  @override
  String get speedSettings => 'Nopeusasetukset';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms viive';
  }

  @override
  String get durationAndSpeed => 'Kesto ja nopeus';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s kesto, ${interval}ms väli';
  }

  @override
  String get cancel => 'Peruuttaa';

  @override
  String get done => 'Tehty';

  @override
  String get save => 'Tallentaa';

  @override
  String get block => 'Lohko';

  @override
  String get delete => 'Poistaa';

  @override
  String get recents => 'Viimeaikaiset';

  @override
  String get contacts => 'Yhteystiedot';

  @override
  String get hideFavouritesOnRecents => 'Piilota suosikit äskettäin';

  @override
  String get showFavouritesOnRecents => 'Näytä suosikit äskettäin';

  @override
  String get ongoingCall => 'Meneillään oleva puhelu';

  @override
  String get setAsDefaultTitle => 'SET AS\nOLETUS';

  @override
  String get setAsDefaultBody =>
      'Jos haluat käyttää Nothing Dialeria, se on asetettava oletuspuhelinsovellukseksi. Tämän avulla voit hallita puheluita, tarkastella historiaa ja käyttää Glyph-animaatioita.';

  @override
  String get setAsDefaultButton => 'ASETETA OLETUKSEKSI';

  @override
  String get nothingDialerBrand => 'EI MITÄÄN DIALER 1';

  @override
  String get favourites => 'Suosikit';

  @override
  String get addFavourite => 'Lisää suosikki';

  @override
  String get favouritesDrawerHint =>
      'Käytä valikkoa yhteystietojen lisäämiseen. Napauta laatikon ulkopuolella tai pyyhkäise se kiinni. Tähdellä yhteystieto heidän tiedoistaan ​​tai paina pitkään puhelua Viimeisimmät-kohdassa.';

  @override
  String get menu => 'Valikko';

  @override
  String get noFavouritesYet =>
      'Ei vielä suosikkeja.\nAvaa valikko lisätäksesi yhteystieto tai tähdellä yhteystieto.';

  @override
  String get contactsPermissionNeeded => 'Yhteystiedot tarvitaan';

  @override
  String get chooseContact => 'Valitse yhteystieto';

  @override
  String get noPhone => 'Ei puhelinta';

  @override
  String get pickNumber => 'Valitse numero';

  @override
  String get contactHasNoPhone => 'Tällä kontaktilla ei ole puhelinnumeroa';

  @override
  String get blockNumber => 'Estä numero';

  @override
  String get enterPhoneNumber => 'Anna puhelinnumero';

  @override
  String unblockedDisplay(String display) {
    return 'Esto poistettu $display';
  }

  @override
  String get couldNotUnblockNumber => 'Numeron estoa ei voitu poistaa';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked estetty • $matched osunut';
  }

  @override
  String get contactsPermissionMissing =>
      'Yhteystiedot puuttuvat. Korjaa napauttamalla.';

  @override
  String get noBlockedNumbers => 'Ei estettyjä numeroita';

  @override
  String get unknownContact => 'Tuntematon yhteyshenkilö';

  @override
  String get unblock => 'Kumoa esto';

  @override
  String get permissionNeeded => 'Lupa tarvitaan';

  @override
  String get grantPhonePermission =>
      'Myönnä puhelimelle lupa nähdäksesi puheluhistoriasi.';

  @override
  String get grantContactsPermission =>
      'Myönnä yhteyshenkilöille lupa nähdä osoitekirjasi.';

  @override
  String get openSettings => 'Avaa Asetukset';

  @override
  String get tryAgain => 'Yritä uudelleen';

  @override
  String get couldNotLoadContacts => 'Yhteystietoja ei voitu ladata';

  @override
  String get contactsLoadError =>
      'Jotain meni pieleen osoitekirjaasi luettaessa.';

  @override
  String get noContactsFound => 'Yhteystietoja ei löytynyt';

  @override
  String get contactsEmptySubtitle => 'Laitteesi yhteystiedot näkyvät täällä.';

  @override
  String get searchContacts => 'Hae yhteystietoja…';

  @override
  String get searchRecentCalls => 'Hae viimeaikaisia ​​puheluita';

  @override
  String get fromContacts => 'Kontakteista';

  @override
  String get recentsSearchSection => 'Viimeaikainen haku';

  @override
  String get recentsSearchShowContacts => 'Näytä yhteystiedot haussa';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Kun haet Viimeisimmät, näytä myös vastaavat ihmiset osoitekirjastasi soittohistorian tulosten alla.';

  @override
  String get showMailSyncedContacts =>
      'Näytä sähköpostin kanssa synkronoidut yhteystiedot';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Sisällytä sähköpostista ilman puhelinnumeroa lisätyt henkilöt.';

  @override
  String get voiceSearch => 'Äänihaku';

  @override
  String get createNewContact => 'Luo uusi yhteystieto';

  @override
  String callError(String error) {
    return 'Puheluvirhe: $error';
  }

  @override
  String get noRecentCalls => 'Ei viimeaikaisia ​​puheluita';

  @override
  String get callHistoryEmpty => 'Puheluhistoriasi näkyy tässä.';

  @override
  String get loadMore => 'Lataa lisää';

  @override
  String get frequentlyContactedHeader => 'Usein oltu yhteydessä';

  @override
  String get recentHistory => 'Lähihistoria';

  @override
  String get noFavouritesRecentsHint =>
      'Ei vielä suosikkeja. Tähdellä yhteystieto, paina pitkään puhelua tai käytä Suosikit-välilehteä.';

  @override
  String get copyNumber => 'Kopioi numero';

  @override
  String get editNumberBeforeCall => 'Muokkaa numeroa ennen soittamista';

  @override
  String get removeFromFavourites => 'Poista suosikeista';

  @override
  String get addToFavourites => 'Lisää suosikkeihin';

  @override
  String get blockNumberQuestion => 'Estä numero?';

  @override
  String blockNumberConfirm(String number) {
    return 'Et enää saa puheluita tai tekstiviestejä numerosta $number.';
  }

  @override
  String get blocked => 'Estetty';

  @override
  String get couldNotBlock => 'Ei voitu estää';

  @override
  String get contactNotOnDevice =>
      'Yhteystietoa ei ole tallennettu tälle laitteelle';

  @override
  String get unblocked => 'Esto kumottu';

  @override
  String get numberCopied => 'Numero kopioitu';

  @override
  String get showLess => 'Näytä vähemmän';

  @override
  String get showAllTimes => 'Näytä kaikki ajat';

  @override
  String mostRecent(String time) {
    return 'Uusin · $time';
  }

  @override
  String get videoCall => 'Videopuhelu';

  @override
  String get couldNotPlaceVideoCall => 'Videopuhelua ei voitu soittaa';

  @override
  String get message => 'Viesti';

  @override
  String get couldNotOpenMessaging => 'Viestisovellusta ei voitu avata';

  @override
  String get history => 'Historia';

  @override
  String get viewContact => 'Näytä yhteystieto';

  @override
  String get addToContact => 'Lisää yhteystietoon';

  @override
  String get callTypeMissed => 'Jäi väliin';

  @override
  String get callTypeRejected => 'Hylätty';

  @override
  String get callTypeIncoming => 'Saapuva';

  @override
  String get callTypeOutgoing => 'Lähtevät';

  @override
  String get today => 'Tänään';

  @override
  String get yesterday => 'Eilen';

  @override
  String get justNow => 'Juuri nyt';

  @override
  String minutesAgo(int count) {
    return '$count min sitten';
  }

  @override
  String hoursAgo(int count) {
    return '$count tuntia sitten';
  }

  @override
  String get filterAll => 'Kaikki';

  @override
  String get filterMissed => 'Jäi väliin';

  @override
  String get filterContacts => 'Yhteystiedot';

  @override
  String get filterNonContacts => 'Ei kontakteja';

  @override
  String get iconUpdated =>
      'Ikoni päivitetty. Aloitusnäytön päivittäminen voi kestää hetken.';

  @override
  String get iconSavedRelease =>
      'Valinta tallennettu. Aloitusnäytön kuvake päivittyy julkaisuversioissa.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Kuvaketta ei voitu muuttaa: $error';
  }

  @override
  String get launcherClassicBlack => 'Klassinen (musta)';

  @override
  String get launcherLight => 'Kevyt';

  @override
  String get launcherNothingRed => 'Ei mitään punaista';

  @override
  String get launcherNothingBlue => 'Nothing sininen';

  @override
  String get launcherNothingGreen => 'Nothing vihreä';

  @override
  String get launcherSolidGreen => 'Yhtenäinen vihreä';

  @override
  String get launcherSolidBlue => 'Yhtenäinen sininen';

  @override
  String get launcherDarkGrey => 'Tumman harmaa';

  @override
  String get launcherCream => 'Kerma';

  @override
  String get launcherRetroPhone => 'Retro puhelin';

  @override
  String get launcherRetroPhoneLight => 'Retro puhelin (kevyt)';

  @override
  String get voiceSearchUnavailable =>
      'Puhehaku ei ole käytettävissä tällä laitteella.';

  @override
  String voiceSearchFailed(String error) {
    return 'Puhehaku epäonnistui: $error';
  }

  @override
  String get customColor => 'Mukautettu';

  @override
  String get selectColor => 'Valitse väri';

  @override
  String get reset => 'Nollaa';

  @override
  String get simPickerTitle => 'Valitse SIM';

  @override
  String get simChooseForCall => 'Valitse SIM tälle puhelulle';

  @override
  String get defaultSimAsk => 'Kysy joka kerta';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Yhteystiedot';

  @override
  String get call => 'Soittaa';

  @override
  String get share => 'Jakaa';

  @override
  String get favourite => 'Suosikki';

  @override
  String get unfavourite => 'Epäsuosikki';

  @override
  String get blockContact => 'Estä yhteystieto';

  @override
  String get unblockContact => 'Poista kontaktin esto';

  @override
  String get deleteContact => 'Poista yhteystieto';

  @override
  String get phone => 'Puhelin';

  @override
  String get email => 'Sähköposti';

  @override
  String get ringtone => 'Soittoääni';

  @override
  String get defaultRingtone => 'Oletus';

  @override
  String get simForContact => 'SIM tälle yhteyshenkilölle';

  @override
  String get callHistoryTitle => 'Puheluhistoria';

  @override
  String get noCallsWithNumber => 'Ei puheluita tällä numerolla';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Glyfi animaatio';

  @override
  String get inCallGlyphAnimationStyle => 'Glyph-animaatio puhelun aikana';

  @override
  String get recordsOff => 'Pois';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Oletus-SIM';

  @override
  String get nothingPhoneOnly => 'Ei mitään Vain puhelin';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Glyph-ominaisuudet vaativat Nothing Phonen';

  @override
  String get custom => 'Mukautettu';

  @override
  String presetColorHex(String hex) {
    return 'Esiasetus · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Mukautettu · $hex';
  }

  @override
  String get oneContact => '1 yhteystieto';

  @override
  String upToContacts(int count) {
    return 'Jopa $count yhteystietoa';
  }

  @override
  String get answerButtonTapSubtitle => 'Vastaa napauttamalla painiketta';

  @override
  String get filterCalls => 'Suodata puhelut';

  @override
  String get filterTooltip => 'Suodattaa';

  @override
  String get settingsTooltip => 'Asetukset';

  @override
  String get filterAllSubtitle => 'Koko puheluloki';

  @override
  String get filterMissedSubtitle => 'Kaipattu ja hylätty';

  @override
  String get filterContactsSubtitle =>
      'Puhelut yhdistettiin tallennettuun yhteystietoon';

  @override
  String get filterNonContactsSubtitle => 'Numerot eivät ole osoitekirjassasi';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Käynnissä oleva puhelu: $detail';
  }

  @override
  String get defaultSimForCalls => 'Oletus-SIM-kortti puheluille';

  @override
  String get blinkInterval => 'Räpytyksen aikaväli';

  @override
  String get close => 'Lähellä';

  @override
  String get frequentlyContactedInfoBody =>
      'Näyttää eniten soittamasi puhelinnumerot Viimeisimmät-välilehden yläosassa sen mukaan, kuinka monta saapuvaa, lähtevää, vastaamatonta tai hylättyä puhelua sinulla oli kullakin numerolla valitsemasi ajanjakson aikana.\n\nTietueiden määrä: aseta arvoksi 0, jos haluat poistaa tämän käytöstä. Käytä numeroita 1–20 näyttääksesi monta suosituinta yhteystietoa.\n\nAikajakso on voimassa vain, kun vähintään yksi yhteystieto on näkyvissä.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count valot, ${ms}ms nopeus';
  }

  @override
  String get deleteContactQuestion => 'Poistetaanko yhteystieto?';

  @override
  String get deleteContactBody =>
      'Tämä yhteystieto poistetaan pysyvästi laitteestasi.';

  @override
  String get blockContactQuestion => 'Estä kontakti?';

  @override
  String get unblockContactQuestion => 'Poistetaanko kontaktin esto?';

  @override
  String get blockContactBody =>
      'Et enää saa puheluita tai tekstiviestejä tältä yhteyshenkilöltä.';

  @override
  String get unblockContactBody =>
      'Alat vastaanottaa puheluita ja tekstiviestejä tältä yhteyshenkilöltä.';

  @override
  String get contactBlocked => 'Yhteyshenkilö estetty';

  @override
  String get contactUnblocked => 'Yhteyshenkilön esto kumottu';

  @override
  String get noPhoneNumbersToBlock => 'Ei estäviä puhelinnumeroita';

  @override
  String get simSameAsSystem => 'Sama kuin järjestelmä';

  @override
  String get simSameAsSystemSubtitle => 'Seuraa oletus-SIM-korttia asetuksissa';

  @override
  String get simAskEveryTimeForContact =>
      'Näytä aina tämän yhteystiedon SIM-valitsin';

  @override
  String get ringtoneSetForContact =>
      'Soittoääni asetettu maailmanlaajuisesti tälle yhteyshenkilölle';

  @override
  String get ringtoneClearedForContact =>
      'Yhteyshenkilön soittoääni palautettu oletusasetuksiin';

  @override
  String get ringtoneSilent => 'Hiljainen';

  @override
  String failedPickRingtone(String error) {
    return 'Soittoäänen valinta epäonnistui: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Soittoäänen asettaminen epäonnistui: $error';
  }

  @override
  String genericError(String error) {
    return 'Virhe: $error';
  }

  @override
  String get noCallHistoryFound => 'Puheluhistoriaa ei löytynyt';

  @override
  String get speedDialVoicemail => 'Pikavalinta: Vastaaja';

  @override
  String shareContactSubject(String name) {
    return 'Ota yhteyttä: $name';
  }

  @override
  String get contactInfo => 'Yhteystiedot';

  @override
  String get dontAskAgainSim => 'Älä kysy uudelleen';

  @override
  String get simDontAskAgainSubtitle =>
      'Käytä tätä SIM-korttia oletuksena (muuta asetuksissa)';

  @override
  String get addContact => 'Lisää yhteystieto';

  @override
  String get createContact => 'Luo yhteystieto';

  @override
  String get paste => 'Liitä';

  @override
  String get clear => 'Selkeä';

  @override
  String get returnToCall => 'Palaa puheluun';

  @override
  String get numberOfRecordsTitle => 'Tietueiden määrä';

  @override
  String get recordsPickerSubtitle =>
      'Kuinka monta näytettävää usein käytettyä merkintää (0 = pois)';

  @override
  String get torchInfoTitle => 'Taskulamppu vilkkuu';

  @override
  String get torchInfoBody =>
      'Vilkkuu kameran salamaa saapuvien, lähtevien tai meneillään olevien puhelujen aikana. Riippumaton Glyph-valoista.';

  @override
  String get glyphMapTitle => 'Glyfi-asettelu';

  @override
  String get glyphMapBody =>
      'Ei mitään Puhelin 1 Glyph LED -vyöhykkeet. Lähtevät ja puhelun aikana animaatiot käyttävät näitä kanavia.';

  @override
  String get answerMethodTitle => 'Vastausmenetelmä';

  @override
  String get glyphOutgoingCallStyleTitle => 'Lähtevän puhelun tyyli';

  @override
  String get glyphInCallAnimationTitle => 'Glyph puhelun animaatio';

  @override
  String get themePickerTitle => 'Teema';

  @override
  String get torchIncomingTitle => 'Saapuvan puhelun taskulamppu';

  @override
  String get torchOutgoingTitle => 'Lähtevän puhelun taskulamppu';

  @override
  String get torchOngoingTitle => 'Jatkuva puhelu taskulamppu';

  @override
  String get timePeriodTitle => 'Aikajakso';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Poistetaanko tämä puhelu historiasta?';

  @override
  String get confirmDeleteAllCalls =>
      'Poistetaanko kaikki puhelut tällä numerolla?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Lähetä viesti';

  @override
  String get addToExistingContactAction => 'Lisää yhteystietoon';

  @override
  String get mobileLabel => 'mobiili';

  @override
  String get callingSimForContactTitle =>
      'Soitetaan tämän yhteystiedon SIM-kortille';

  @override
  String get contactSettings => 'Yhteystiedot';

  @override
  String get setCallingSim => 'Aseta soittava SIM';

  @override
  String get contactRingtone => 'Yhteyden soittoääni';

  @override
  String get shareContact => 'Jaa yhteystieto';

  @override
  String get blockNumbers => 'Estä numerot';

  @override
  String get unblockNumbers => 'Kumoa numeroiden esto';

  @override
  String get connectedApps => 'Yhdistetyt sovellukset';

  @override
  String get simNotSet => 'Ei asetettu';

  @override
  String get ringtoneDefault => 'Oletus';

  @override
  String get customRingtone => 'Mukautettu';

  @override
  String get aboutSection => 'Noin';

  @override
  String get aboutFeedbackSection => 'Tietoja & palaute';

  @override
  String get aboutDescription =>
      'Nothing Dialer on avoimen lähdekoodin. Jos olet kehittäjä, olet tervetullut tutustumaan koodiin ja osallistumaan.';

  @override
  String get aboutViewSource => 'Katso GitHubissa';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Linkkiä ei voitu avata';

  @override
  String get reviewSection => 'Arvostelu';

  @override
  String get reviewDescription =>
      'Nautitko Nothing Dialerista? Google Play -arviosi auttaa muita löytämään sovelluksen.';

  @override
  String get reviewRateOnPlay => 'Arvioi Google Playssa';

  @override
  String get reviewRateOnPlaySubtitle => 'Avaa Play Kaupan tiedot';

  @override
  String get reviewCouldNotOpen => 'Google Playta ei voitu avata';

  @override
  String get breathSpeed => 'Hengityksen nopeus';

  @override
  String get breathSpeedBlinkHint =>
      'Alempi = vilkkua, korkeampi = hidas hengitys';

  @override
  String get speedSliderHint => 'Alempi = nopeampi, korkeampi = hitaampi';

  @override
  String get swatchDefault => 'Oletus';

  @override
  String get customAccentColorPicker => 'Mukautettu korostusväri';

  @override
  String get customLightBackgroundPicker => 'Mukautettu vaalea tausta';

  @override
  String get customDarkBackgroundPicker => 'Mukautettu tumma tausta';

  @override
  String get customCallBackgroundPicker => 'Mukautettu puhelun tausta';

  @override
  String get ongoingCallStyleTitle => 'Jatkuva puhelu tyyli';

  @override
  String get glyphMapUnavailable => 'Glyfikartta ei ole saatavilla';

  @override
  String get animationDelayRange => 'Animaation viive (1 s - 10 s)';

  @override
  String get animationDelayRangeSingle => 'Animaatioviive (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Mykistä';

  @override
  String get inCallKeypad => 'Näppäimistö';

  @override
  String get inCallSpeaker => 'Kaiutin';

  @override
  String get inCallMore => 'Lisää';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Puhelin';

  @override
  String get inCallAddCall => 'Lisää puhelu';

  @override
  String get inCallChangeSim => 'Vaihda SIM';

  @override
  String get inCallDecline => 'Hylkää';

  @override
  String get inCallAnswer => 'Vastaus';

  @override
  String get inCallMessage => 'Viesti';

  @override
  String get inCallCalling => 'Soitetaan…';

  @override
  String get inCallIncoming => 'Saapuva puhelu';

  @override
  String get inCallSelectSim => 'Valitse SIM…';

  @override
  String get inCallSwitchingSim => 'Vaihdetaan SIM-korttia…';

  @override
  String get inCallCallEnded => 'Puhelu päättyi';

  @override
  String inCallCallingVia(String sim) {
    return 'Soita numerolla $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Soita numerolla <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Valitse SIM tälle puhelulle';

  @override
  String get inCallDragAnswerDecline =>
      'Vastaa vetämällä oikealle · Hylkää vetämällä vasemmalle';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobiili $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (nykyinen)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Soita numeroon <b>$sim</b> alkaen';
  }

  @override
  String get inCallCallFrom => 'Soita osoitteesta';

  @override
  String get inCallUnknown => 'Tuntematon';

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
  String get selectContactRingtone => 'Valitse yhteyshenkilön soittoääni';

  @override
  String get speakToSearchPrompt => 'Puhu etsiäksesi';

  @override
  String get phonePermissionRequired => 'Puhelinlupa vaaditaan';

  @override
  String callFailed(String error) {
    return 'Puhelu epäonnistui: $error';
  }

  @override
  String get callPermissionDenied => 'Puhelulupa evätty';

  @override
  String get alreadyDefaultDialer => 'Asetettu jo oletusvalitsijaksi';

  @override
  String get resetCustomization => 'Nollaa mukauttaminen';

  @override
  String get resetCustomizationSubtitle =>
      'Palauta valitut asetukset oletusasetuksiin';

  @override
  String get resetCustomizationInfoTitle => 'Mikä nollataan';

  @override
  String get resetCustomizationInfoBody =>
      'Nämä palaavat oletusasetuksiinsa:\n\n• Kieli (laitteen oletus)\n• Teeman, taustan, korostuksen ja puhelun taustavärit\n• Fontit ja sovelluskuvake\n• SIM-tunnuksen värit ja tyylit\n• Vastaustapa\n• Taskulamppu vilkkuu puheluiden aikana\n• Glyfipuhelut ja puhelunaikaiset animaatiot\n•BR>\nYhteydenottoaikaa ei ole vaihdettu. oletus-SIM, estetyt numerot, viimeisimmät haut ja suosikit.';

  @override
  String get resetCustomizationConfirmTitle => 'Nollataanko mukauttaminen?';

  @override
  String get resetCustomizationConfirmBody =>
      'Valitut asetukset palautuvat oletusasetuksiinsa. Oletus-SIM, estetyt numerot, viimeisimmät ja suosikit pysyvät ennallaan.';

  @override
  String get resetCustomizationDone => 'Asetukset palautetaan oletusasetuksiin';

  @override
  String get defaultDialerTitle => 'ASETA\nOLETUKSEKSI';

  @override
  String get defaultDialerBody =>
      'Nothing Dialerin käyttäminen edellyttää sen asettamista oletuspuhelinsovellukseksi. Näin voit hallita puheluita, tarkastella historiaa ja käyttää Glyph-animaatioita.';

  @override
  String get defaultDialerButton => 'ASETA OLETUKSEKSI';

  @override
  String get appIconPickerTitle => 'Sovelluksen kuvake';

  @override
  String get iconUpdatedApplied =>
      'Kuvake päivitetty. Aloitusnäytön päivittyminen voi kestää hetken.';

  @override
  String get iconUpdatedSaved =>
      'Valinta tallennettu. Aloitusnäytön kuvake päivittyy julkaisuversioissa.';

  @override
  String get contactAvatarStyleNormal => 'Normaali';

  @override
  String get contactAvatarStyleNothing => 'Nothing-tyyli';

  @override
  String contactsCount(int count) {
    return '$count yhteystietoa';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count puhelua valitulla jaksolla';
  }

  @override
  String get notifChannelOngoingCalls => 'Käynnissä olevat puhelut';

  @override
  String get notifChannelIncomingCalls => 'Saapuvat puhelut';

  @override
  String get notifChannelMissedCalls => 'Vastaamattomat puhelut';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Saapuva puhelu numerosta $number';
  }

  @override
  String get notifTapToReturn => 'Napauta palataksesi puheluun';

  @override
  String get inCallUnmute => 'Poista mykistys';

  @override
  String get inCallEnd => 'Lopeta';

  @override
  String get missedCallSingle => 'Vastaamaton puhelu';

  @override
  String missedCallCount(int count) {
    return '$count vastaamatonta puhelua';
  }

  @override
  String get missedCallBack => 'Soita takaisin';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Myönnä puhelinlupa takaisinsoittoa varten';

  @override
  String get nativeCannotPlaceCall => 'Puhelua ei voi soittaa';

  @override
  String get nativeCallFailedGeneric => 'Puhelu epäonnistui';

  @override
  String get quickReplyInClass => 'Tunnilla';

  @override
  String get quickReplyCallBack => 'Soitan sinulle takaisin.';

  @override
  String get quickReplyCallLater => 'Soitan sinulle myöhemmin.';

  @override
  String get quickReplyInBus => 'Bussissa';

  @override
  String get quickReplyWriteOwn => 'Kirjoita oma...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Tähän laitteeseen ei ole asennettu puheentunnistinta. Asenna Google-sovellus tai ota Device Speech Services käyttöön.';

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
