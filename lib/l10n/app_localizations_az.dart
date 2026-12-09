// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appTitle => 'Heç bir şey Zəng edən';

  @override
  String get settings => 'Parametrlər';

  @override
  String get settingsSearchHint => 'Axtarış parametrləri';

  @override
  String get settingsSearchNoResults => 'Heç bir parametr tapılmadı';

  @override
  String get general => 'General';

  @override
  String get appearanceSection => 'Görünüş';

  @override
  String get inCallScreenSection => 'Zəng ekranı';

  @override
  String get simAndCallsSection => 'SIM və zənglər';

  @override
  String get callListsSection => 'Zəng siyahıları';

  @override
  String get contactsAndRecentsSection => 'Kontaktlar və sonlar';

  @override
  String get glyphCallingSection => 'Qlif - çağırış';

  @override
  String get glyphOngoingSection => 'Qlif - zəng zamanı';

  @override
  String get torchIncomingGroup => 'Gələn';

  @override
  String get torchOutgoingGroup => 'Gedən';

  @override
  String get torchDuringCallGroup => 'Zəng zamanı';

  @override
  String get theme => 'Mövzu';

  @override
  String get themeSystemDefault => 'Sistem Defolt';

  @override
  String get themeLight => 'İşıq';

  @override
  String get themeDark => 'Qaranlıq';

  @override
  String get themeFollowSystem => 'Sistem parametrlərini izləyin';

  @override
  String get themeAlwaysLight => 'Həmişə yüngül mövzudan istifadə edin';

  @override
  String get themeAlwaysDark => 'Həmişə qaranlıq temadan istifadə edin';

  @override
  String get language => 'Dil';

  @override
  String get languageDeviceDefault => 'Cihaz defolt';

  @override
  String get languagePickerTitle => 'Dil';

  @override
  String get languageSearchHint => 'Dilləri axtarın';

  @override
  String get font => 'Şrift';

  @override
  String get fontSystem => 'Sistem standartı';

  @override
  String get fontNdot => 'Heç nə (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Bəzi şriftlər bütün yazı sistemlərini əhatə etmir. Bütün dillərin düzgün görünməsi üçün bu paketi endirin.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Bu şriftlər artıq bu cihazda endirilib.';

  @override
  String get fontNotoDownload => 'Çoxdilli şriftlər';

  @override
  String get fontNotoDownloading => 'Endirilir…';

  @override
  String get fontNotoReady => 'Endirildi';

  @override
  String get fontNotoDownloadFailed =>
      'Şrifti yükləmək alınmadı. Bağlantınızı yoxlayın və yenidən cəhd edin.';

  @override
  String get fontNotoUseAfterDownload =>
      'Tam dil dəstəyi üçün çoxdilli şriftləri endirin';

  @override
  String get fontPickerTitle => 'Şrift';

  @override
  String get fontPreviewSample => 'Heç bir şey Zəng edən';

  @override
  String get fontAppWide => 'Proqram şrifti';

  @override
  String get fontApplyTo => 'müraciət edin';

  @override
  String get fontApplyEntireApp => 'Bütün proqram';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Hər yerdə eyni şrift, o cümlədən zəng zamanı';

  @override
  String get fontApplyTitlesOnly => 'Başlıqlar və başlıqlar';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Yalnız böyük başlıqlar və bölmə başlıqları';

  @override
  String get fontApplyCustomize => 'Fərdiləşdirin';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Ekrana və mətn növünə görə şrift seçin';

  @override
  String get fontCustomizeSection => 'Ekrana görə fərdiləşdirin';

  @override
  String get fontCustomizeScreenHint =>
      'Hər mətn üslubu üçün şrift seçin. Dəyişməmiş üslublar yuxarıdakı proqram şriftindən istifadə edir.';

  @override
  String get fontResetScreen => 'Sıfırlayın';

  @override
  String get fontUsesAppDefault => 'Proqram şrifti ilə eynidir';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count fərdi üslubları';
  }

  @override
  String get fontCustomizeGroupCalls => 'Zənglər və insanlar';

  @override
  String get fontCustomizeGroupDialer => 'Zəng edən';

  @override
  String get fontCustomizeGroupApp => 'Proqram və sistem';

  @override
  String get fontCustomizeEditScreens => 'Ekran başına şriftləri redaktə edin';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Ekrana toxunun, sonra mətn üslublarını tənzimləyin';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count ekranları fərdiləşdirilmişdir';
  }

  @override
  String fontRolePickerTitle(String role) {
    return '$role üçün şrift';
  }

  @override
  String get fontChipSystem => 'Sistem';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Səhifə başlığı';

  @override
  String get fontRoleSectionHeader => 'Bölmə başlığı';

  @override
  String get fontRolePrimary => 'Əsas mətn';

  @override
  String get fontRoleSecondary => 'İkinci dərəcəli mətn';

  @override
  String get fontRoleButton => 'Düymələr';

  @override
  String get fontRoleDialKey => 'Nömrə düymələri';

  @override
  String get fontSurfaceRecents => 'Son zamanlar';

  @override
  String get fontSurfaceContacts => 'Əlaqələr';

  @override
  String get fontSurfaceSettings => 'Parametrlər';

  @override
  String get fontSurfaceDialpad => 'Nömrə paneli';

  @override
  String get fontSurfaceShell => 'Naviqasiya';

  @override
  String get fontSurfaceDefaultDialer => 'Defolt zəng edən sorğu';

  @override
  String get fontSurfaceFavourites => 'Sevimlilər';

  @override
  String get fontSurfaceBlocked => 'Bloklanmış nömrələr';

  @override
  String get fontSurfaceContactDetail => 'Əlaqə təfərrüatı';

  @override
  String get fontSurfaceCallHistory => 'Zəng tarixçəsi';

  @override
  String get fontSurfaceSheets => 'Çarşaflar və seçicilər';

  @override
  String get fontSurfaceInCall => 'Zəng ekranı';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - bütün proqram';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - yalnız başlıqlar';
  }

  @override
  String get fontSubtitleCustomize => 'Hər ekran üçün fərdi';

  @override
  String get fontTextSizeSection => 'Mətn ölçüsü';

  @override
  String get fontTextSizeTitle => 'Başlıqlar';

  @override
  String get fontTextSizeSubtitle => 'Altyazılar';

  @override
  String get fontTextSizeContent => 'Bədən mətni';

  @override
  String get fontTextSizeHint =>
      'Hazırkı ölçü ortadadır. Lazım olduqda daha kiçik və ya böyüdün.';

  @override
  String get fontTextSizeDefault => 'Defolt';

  @override
  String get fontTextSizeCustom => 'Xüsusi ölçülər';

  @override
  String get fontTextSizeReset => 'Standarta sıfırlayın';

  @override
  String get fontTextSizePreviewLabel => 'Önizləmə';

  @override
  String get background => 'Fon';

  @override
  String get accent => 'Vurğu';

  @override
  String get lightBackground => 'Yüngül fon';

  @override
  String get lightAccent => 'Yüngül vurğu';

  @override
  String get darkBackground => 'Tünd fon';

  @override
  String get darkAccent => 'Tünd vurğu';

  @override
  String get callBackground => 'Zəng fonu';

  @override
  String get contactPhotos => 'Əlaqə şəkilləri';

  @override
  String get contactPhotoDisplayMode => 'Ekran rejimi';

  @override
  String get contactPhotoModeOff => 'Söndür';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Yalnız baş hərfləri göstərin, əlaqə şəkilləri yoxdur';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Siyahılarda və zənglərdə şəklə kəsilmiş fotoşəkilləri göstərin';

  @override
  String get contactPhotoModeFullscreen => 'Tam ekran';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Əlaqə şəklini təfərrüatlarda və zəng ekranlarında fon kimi istifadə edin';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Fon mövqeyi';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Tam ekran';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Şəkil məzmunun arxasında bütün ekranı doldurur';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Yuxarı sahə';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Şəkil yuxarı yarıda, az yaxınlaşdırma, üz daha çox görünür';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Orta';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Şəkil ekranda şaquli olaraq mərkəzləşdirilib';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Aşağı sahə';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Şəkil ekranın aşağı yarısında';

  @override
  String get contactAvatarShape => 'Avatar forması';

  @override
  String get contactAvatarShapeSubtitle =>
      'Kontaktlarda, sevimlilərdə və zəng ekranında avatarlar üçün istifadə edilən forma';

  @override
  String get contactAvatarShapeCircle => 'Dairə';

  @override
  String get contactAvatarShapeRoundedSquare => 'Dairəvi kvadrat';

  @override
  String get contactAvatarShapeSquircle => 'Squircle';

  @override
  String get contactAvatarShapeDiamond => 'almaz';

  @override
  String get contactAvatarShapeHexagon => 'Altıbucaqlı';

  @override
  String get contactAvatarShapeOctagon => 'səkkizbucaqlı';

  @override
  String get contactAvatarShapeStar => 'Ulduz';

  @override
  String get contactAvatarShapeShield => 'Qalxan';

  @override
  String get contactAvatarShapePentagon => 'Pentaqon';

  @override
  String get recentsContactPhotosSection => 'Son zamanlar';

  @override
  String get recentsShowContactPhotos => 'Fotoları Sonlarda göstərin';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Sonlar ekranında əlaqə şəkillərini göstərin. Defolt olaraq söndürülür.';

  @override
  String get recentsAvatarShape => 'Son avatar forması';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma yalnız Sonlar ekranında avatarlar üçün istifadə olunur';

  @override
  String get contactAvatarSize => 'Kontakt avatarının ölçüsü';

  @override
  String get contactAvatarSizeSubtitle =>
      'Kontaktlar, seçilmişlər və kontakt məlumatlarında avatarların ölçüsü';

  @override
  String get recentsAvatarSize => 'Sonuncuların avatar ölçüsü';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Sonuncular siyahısındakı avatarların ölçüsü';

  @override
  String get openDialpadOnLaunch => 'İşə salarkən nömrə yığım panelini aç';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Tətbiqi açdığınız zaman nömrə yığma panelini göstərin';

  @override
  String get dialpadDeleteButton => 'Silmə düyməsi';

  @override
  String get dialpadDeleteColorDefault => 'Tema rəngi';

  @override
  String get dialpadDeleteSize => 'Ölçü';

  @override
  String get customDialpadDeletePicker => 'Silmə düyməsinin rəngi';

  @override
  String get contactPhotoPreviewContacts => 'Əlaqələr';

  @override
  String get contactPhotoPreviewRecents => 'Son zamanlar';

  @override
  String get contactPhotoPreviewBothOn =>
      'Şəkillər kontaktlarda və Sonlarda göstərilir';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Yalnız kontaktlarda olan şəkillər - Sonlar baş hərfləri göstərir';

  @override
  String get contactPhotoPickFromGallery => 'Qalereyadan seçin';

  @override
  String get contactPhotoRemove => 'Fotonu silin';

  @override
  String get contactPhotoUpdated => 'Əlaqə şəkli yeniləndi';

  @override
  String get contactPhotoRemoved => 'Əlaqə şəkli silindi';

  @override
  String get contactPhotoPickError => 'Kontakt şəklini yeniləmək mümkün olmadı';

  @override
  String get contactPhotoCropTitle => 'Fotonu kəsin';

  @override
  String get contactPhotoCropDone => 'Bitdi';

  @override
  String get contactPhotoCropCancel => 'Ləğv et';

  @override
  String get appIcon => 'Proqram ikonu';

  @override
  String get answerMethod => 'Cavab üsulu';

  @override
  String get answerSlide => 'Cavab vermək üçün sürüşdürün';

  @override
  String get answerSlideSubtitle =>
      'Google Telefon kimi paneldə sola/sağa sürüşdürün';

  @override
  String get answerButton => 'Düyməni vurun';

  @override
  String get answerButtonSubtitle => 'Cavab və ya imtina düymələrinə toxunun';

  @override
  String get answerHuawei => 'Huawei tərzi';

  @override
  String get answerHuaweiSubtitle =>
      'Cavab vermək üçün dairəni yaşıl telefona çəkin';

  @override
  String get answerHuaweiTileSubtitle =>
      'Huawei - yaşıl / qırmızıya sürükləyin';

  @override
  String get answerWithVolumeKey => 'Cavab düyməsi';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Səs düymələri gələn zəngə cavab verir';

  @override
  String get endCallWithPowerKey => 'Zəngi bitirmə düyməsi';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Güc düyməsi gələn zəngi rədd edir və ya cari zəngi bitirir';

  @override
  String get calling => 'Zəng edir';

  @override
  String get callDisplay => 'Zəng ekranı';

  @override
  String get callDisplaySubtitleDefault => 'Ad və nömrəni göstərin';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Yalnız gələndə ad';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Yalnız gedəndə ad';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Yalnız zəng zamanı ad verin';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM gələndə gizlənir';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SİM gedəndə gizlədilib';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'Zəng zamanı SIM gizlidir';

  @override
  String get incomingUi => 'Gələn zəng';

  @override
  String get incomingUiSubtitleDefault =>
      'Kilidli və kilidsiz vəziyyətdə tam ekran';

  @override
  String get incomingUiSheetTitle => 'Gələn zəng';

  @override
  String get incomingUiWhenLocked => 'Telefon kilidli olduqda';

  @override
  String get incomingUiWhenUnlocked => 'Ana ekranda və ya digər tətbiqlərdə';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Nothing Dialer daxilində olarkən gələn zənglər tətbiqdaxili kartdan istifadə edir. Ana ekranda və ya digər tətbiqlərdə sistem pəncərəsi istifadə olunur.';

  @override
  String get incomingUiStyleFullscreen => 'Tam ekran';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Kilid ekranı və ya cari tətbiq üzərində cavab verin';

  @override
  String get incomingUiStylePopup => 'Açılan pəncərə';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Cavab və rədd düyməli yuxarı kart';

  @override
  String get incomingUiFullScreenPermissionTitle => 'Kilid ekranı tam ekran';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android Nothing Dialer üçün tam ekran bildirişlərinə icazə verməlidir, əks halda zənglər kilid ekranını örtməyəcək.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Ayarlarda icazə ver';

  @override
  String get callDisplaySheetTitle => 'Zəng ekranı';

  @override
  String get callDisplayHideNumberSection => 'Nömrəni gizlədin';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Yalnız saxlanmış kontaktlar üçün. Naməlum nömrələr hələ də nömrəni göstərir.';

  @override
  String get callDisplayHideSimSection => 'Zəng SİM-ini gizlədin';

  @override
  String get callDisplayHideNumberIncoming => 'Daxil olan zənglər';

  @override
  String get callDisplayHideNumberOutgoing => 'Gedən zənglər';

  @override
  String get callDisplayHideNumberInCall => 'Zəng zamanı';

  @override
  String get callDisplayHideSimIncoming => 'Daxil olan zənglər';

  @override
  String get callDisplayHideSimOutgoing => 'Gedən zənglər';

  @override
  String get callDisplayHideSimInCall => 'Zəng zamanı';

  @override
  String get defaultSim => 'Defolt SIM';

  @override
  String get simIconColor => 'SIM ikon rəngləri';

  @override
  String simIconColorFor(String label) {
    return '$label ikon rəngi';
  }

  @override
  String get simIconColorSubtitle => 'Zəng tarixçəsində nişan';

  @override
  String get simIconColorDefault => 'Mövzu defolt';

  @override
  String get simIconStyleOutline => 'Kontur';

  @override
  String get simIconStyleFill => 'Doldur';

  @override
  String get simIconStyleSection => 'Stil';

  @override
  String get simIconBadgeColor => 'Rəng';

  @override
  String get customSimIconColorPicker => 'Fərdi SIM ikon rəngi';

  @override
  String get askEveryTime => 'Hər dəfə soruş';

  @override
  String get askEveryTimeSubtitle =>
      'Hər zəngdən əvvəl SIM seçicisini göstərin';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'SİM kart tapılmadı';

  @override
  String couldNotLoadSims(String error) {
    return 'SIM-ləri yükləmək mümkün olmadı: $error';
  }

  @override
  String get allFavourites => 'Bütün sevimlilər';

  @override
  String get allFavouritesSubtitle =>
      'Yenidən sıralayın, silin və kontaktlardan əlavə edin';

  @override
  String get blockedNumbers => 'Bloklanmış nömrələr';

  @override
  String get blockedNumbersSubtitle => 'Nömrələrə baxın və blokdan çıxarın';

  @override
  String get soundsAndVibration => 'Səslər və vibrasiya';

  @override
  String get soundsAndVibrationSubtitle =>
      'Zəng melodiyası, vibrasiya, dial pad tonları';

  @override
  String couldNotOpenSettings(String error) {
    return 'Parametrləri açmaq mümkün olmadı: $error';
  }

  @override
  String get frequentlyContacted => 'Tez-tez Əlaqə';

  @override
  String get numberOfRecords => 'Qeydlərin sayı';

  @override
  String get timePeriod => 'Vaxt dövrü';

  @override
  String get periodLast24Hours => 'Son 24 saat';

  @override
  String get periodLast24HoursSubtitle => 'Ötən gündən gələn zənglər';

  @override
  String get periodLast7Days => 'Son 7 gün';

  @override
  String get periodLast7DaysSubtitle => 'Keçən həftədən gələn zənglər';

  @override
  String get periodLast30Days => 'Son 30 gün';

  @override
  String get periodLast30DaysSubtitle => 'Keçən aydan gələn zənglər';

  @override
  String get periodLast12Months => 'Son 12 ay';

  @override
  String get periodLast12MonthsSubtitle => 'Keçən ildən gələn zənglər';

  @override
  String get periodAllTime => 'Bütün zamanlar';

  @override
  String get periodAllTimeSubtitle => 'Bütün zəng tarixçəsi';

  @override
  String get frequentMaxOff => 'Söndür';

  @override
  String frequentMaxCount(int count) {
    return '$count kontaktlar';
  }

  @override
  String get torchBlink => 'Məşəl yanıb-sönür';

  @override
  String get torchIncomingCall => 'Daxil olan zəng məşəli';

  @override
  String get torchOutgoingCall => 'Gedən zəng məşəli';

  @override
  String get torchOngoingCall => 'Davam edən zəng məşəli';

  @override
  String get torchIncomingInterval => 'Gələn yanıb-sönmə intervalı';

  @override
  String get torchOutgoingInterval => 'Gedən yanıb-sönmə intervalı';

  @override
  String get torchOngoingInterval => 'Davam edən yanıb-sönmə intervalı';

  @override
  String get torchOff => 'Söndür';

  @override
  String get torchOffIncomingSubtitle => 'Zəng çalarkən məşəl yoxdur';

  @override
  String get torchOffOutgoingSubtitle => 'Nömrə yığarkən məşəl yoxdur';

  @override
  String get torchOffOngoingSubtitle => 'Aktiv zəng zamanı məşəl yoxdur';

  @override
  String get torchFixedInterval => 'Sabit interval';

  @override
  String get torchFixedIntervalSubtitle =>
      'Müəyyən edilmiş sürətlə yanıb-sönün';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds yanıb-sönür';
  }

  @override
  String get flashlightUnavailable => 'Fənər bu cihazda mövcud deyil';

  @override
  String get glyphLights => 'Qlif işıqları';

  @override
  String get glyphCallingAnimation => 'Qlif çağıran animasiya';

  @override
  String get glyphOngoingAnimation => 'Qlif davam edən zəng animasiyası';

  @override
  String get glyphNone => 'Heç biri';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Gedən zənglər üçün Qlif işıqlarını söndürün';

  @override
  String get glyphNoneInCallSubtitle =>
      'Zəng zamanı aktiv şəkildə Qlif işıqlarını söndürün';

  @override
  String get glyphBreathProgress => 'Nəfəs və Tərəqqi';

  @override
  String get glyphBreathProgressSubtitle =>
      'Xətt 65 saniyədən çox dolarkən işıqlar nəfəs alır';

  @override
  String get glyphAccumulate => 'Yığmaq';

  @override
  String get glyphAccumulateSubtitle => 'C1-C4 işıqlarında animasiya yığılır';

  @override
  String get glyphSingle => 'subay';

  @override
  String get glyphSingleSubtitle => 'C1-C4 arasında hərəkət edən tək işıq';

  @override
  String get glyphBreath => 'Nəfəs';

  @override
  String get glyphBreathSubtitle => 'İşıqları və sürəti seçin';

  @override
  String get glyphSteady => 'Sabit';

  @override
  String get glyphSteadySubtitle => 'Seçilmiş işıqlar yanır';

  @override
  String get breathSettings => 'Nəfəs Parametrləri';

  @override
  String get activeLights => 'Aktiv İşıqlar';

  @override
  String lightsCount(int count) {
    return '$count işıqlar';
  }

  @override
  String get speedSettings => 'Sürət Parametrləri';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms gecikmə';
  }

  @override
  String get durationAndSpeed => 'Müddət və Sürət';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s müddət, ${interval}ms interval';
  }

  @override
  String get cancel => 'Ləğv et';

  @override
  String get done => 'Bitdi';

  @override
  String get save => 'Saxla';

  @override
  String get block => 'Blok';

  @override
  String get delete => 'Sil';

  @override
  String get recents => 'Son zamanlar';

  @override
  String get contacts => 'Əlaqələr';

  @override
  String get hideFavouritesOnRecents => 'Ən Sonlarda sevimliləri gizlədin';

  @override
  String get showFavouritesOnRecents => 'Ən Sonlarda sevimliləri göstərin';

  @override
  String get ongoingCall => 'Davam edən zəng';

  @override
  String get setAsDefaultTitle => 'KİMİ SET\nDEFAULT';

  @override
  String get setAsDefaultBody =>
      'Nothing Dialer-dən istifadə etmək üçün o, defolt telefon tətbiqiniz kimi təyin edilməlidir. Bu, sizə zəngləri idarə etməyə, tarixçəyə baxmağa və Qlif animasiyalarından istifadə etməyə imkan verir.';

  @override
  String get setAsDefaultButton => 'DEFAULT KİMİ AYARLAYIN';

  @override
  String get nothingDialerBrand => 'HEÇ BİR ŞEY YÖNDÜRÜCÜ 1';

  @override
  String get favourites => 'Sevimlilər';

  @override
  String get addFavourite => 'Sevimli əlavə edin';

  @override
  String get favouritesDrawerHint =>
      'Kontaktlar əlavə etmək üçün menyudan istifadə edin. Raydan kənara toxunun və ya onu bağlayın. Kontaktı onun təfərrüatlarından ulduzla və ya Sonlar bölməsində zəngə uzun basın.';

  @override
  String get menu => 'Menyu';

  @override
  String get noFavouritesYet =>
      'Hələ favorit yoxdur.\nBiri əlavə etmək və ya kontakta ulduz qoymaq üçün menyunu açın.';

  @override
  String get contactsPermissionNeeded => 'Əlaqə icazəsi lazımdır';

  @override
  String get chooseContact => 'Əlaqə seçin';

  @override
  String get noPhone => 'Telefon yoxdur';

  @override
  String get pickNumber => 'Nömrə seçin';

  @override
  String get contactHasNoPhone => 'Bu kontaktın telefon nömrəsi yoxdur';

  @override
  String get blockNumber => 'Blok nömrəsi';

  @override
  String get enterPhoneNumber => 'Telefon nömrəsini daxil edin';

  @override
  String unblockedDisplay(String display) {
    return 'Blokdan çıxarıldı $display';
  }

  @override
  String get couldNotUnblockNumber => 'Nömrəni blokdan çıxarmaq mümkün olmadı';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloklandı • $matched uyğunlaşdırıldı';
  }

  @override
  String get contactsPermissionMissing =>
      'Kontakt icazəsi yoxdur. Düzəltmək üçün toxunun.';

  @override
  String get noBlockedNumbers => 'Bloklanmış nömrə yoxdur';

  @override
  String get unknownContact => 'Naməlum kontakt';

  @override
  String get unblock => 'Blokdan çıxarın';

  @override
  String get permissionNeeded => 'İcazə lazımdır';

  @override
  String get grantPhonePermission =>
      'Zəng tarixçənizi görmək üçün telefon icazəsi verin.';

  @override
  String get grantContactsPermission =>
      'Əlaqələrinizə ünvan kitabçanıza baxmaq üçün icazə verin.';

  @override
  String get openSettings => 'Parametrləri açın';

  @override
  String get tryAgain => 'Yenidən cəhd edin';

  @override
  String get couldNotLoadContacts => 'Kontaktları yükləmək mümkün olmadı';

  @override
  String get contactsLoadError => 'Ünvan kitabçanızı oxuyarkən xəta baş verdi.';

  @override
  String get noContactsFound => 'Kontakt tapılmadı';

  @override
  String get contactsEmptySubtitle =>
      'Cihazınızdakı kontaktlar burada görünəcək.';

  @override
  String get searchContacts => 'Kontaktları axtarın...';

  @override
  String get searchRecentCalls => 'Son zəngləri axtarın';

  @override
  String get fromContacts => 'Əlaqələrdən';

  @override
  String get recentsSearchSection => 'Son axtarış';

  @override
  String get recentsSearchShowContacts => 'Axtarışda kontaktları göstərin';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Sonuncuları axtararkən, həmçinin zəng tarixçəsi nəticələrinin altında ünvan kitabçanızdan uyğun gələn insanları göstərin.';

  @override
  String get showMailSyncedContacts =>
      'Poçtla sinxronlaşdırılmış kontaktları göstər';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Telefon nömrəsi olmadan e-poçtdan əlavə edilən şəxsləri daxil edin.';

  @override
  String get voiceSearch => 'Səsli axtarış';

  @override
  String get createNewContact => 'Yeni əlaqə yaradın';

  @override
  String callError(String error) {
    return 'Zəng xətası: $error';
  }

  @override
  String get noRecentCalls => 'Son zənglər yoxdur';

  @override
  String get callHistoryEmpty => 'Zəng tarixçəniz burada görünəcək.';

  @override
  String get loadMore => 'Daha çox yükləyin';

  @override
  String get frequentlyContactedHeader => 'Tez-tez əlaqə saxlanılır';

  @override
  String get recentHistory => 'Yaxın tarix';

  @override
  String get noFavouritesRecentsHint =>
      'Hələ favorit yoxdur. Kontaktı ulduzla vurun, zəngə uzun basın və ya Sevimlilər nişanından istifadə edin.';

  @override
  String get copyNumber => 'Nömrəni kopyalayın';

  @override
  String get editNumberBeforeCall => 'Zəng etməzdən əvvəl nömrəni redaktə edin';

  @override
  String get removeFromFavourites => 'Sevimlilərdən silin';

  @override
  String get addToFavourites => 'Sevimlilərə əlavə edin';

  @override
  String get blockNumberQuestion => 'Blok nömrəsi?';

  @override
  String blockNumberConfirm(String number) {
    return 'Siz artıq $number nömrəsindən zəng və ya mətnləri qəbul etməyəcəksiniz.';
  }

  @override
  String get blocked => 'Blok edilib';

  @override
  String get couldNotBlock => 'Blok etmək mümkün olmadı';

  @override
  String get contactNotOnDevice => 'Kontakt bu cihazda yadda saxlanmayıb';

  @override
  String get unblocked => 'Blokdan çıxarıldı';

  @override
  String get numberCopied => 'Nömrə kopyalandı';

  @override
  String get showLess => 'Daha az göstər';

  @override
  String get showAllTimes => 'Bütün vaxtları göstərin';

  @override
  String mostRecent(String time) {
    return 'Ən son · $time';
  }

  @override
  String get videoCall => 'Video zəng';

  @override
  String get couldNotPlaceVideoCall => 'Video zəng etmək mümkün olmadı';

  @override
  String get message => 'Mesaj';

  @override
  String get couldNotOpenMessaging =>
      'Mesajlaşma tətbiqini açmaq mümkün olmadı';

  @override
  String get history => 'Tarix';

  @override
  String get viewContact => 'Əlaqəyə baxın';

  @override
  String get addToContact => 'Əlaqəyə əlavə edin';

  @override
  String get callTypeMissed => 'Buraxılmış';

  @override
  String get callTypeRejected => 'Rədd edildi';

  @override
  String get callTypeIncoming => 'Gələn';

  @override
  String get callTypeOutgoing => 'Gedən';

  @override
  String get today => 'Bu gün';

  @override
  String get yesterday => 'Dünən';

  @override
  String get justNow => 'Sadəcə indi';

  @override
  String minutesAgo(int count) {
    return '$count dəqiqə əvvəl';
  }

  @override
  String hoursAgo(int count) {
    return '$count saat əvvəl';
  }

  @override
  String get filterAll => 'Hamısı';

  @override
  String get filterMissed => 'Buraxılmış';

  @override
  String get filterContacts => 'Əlaqələr';

  @override
  String get filterNonContacts => 'Kontaktsızlar';

  @override
  String get iconUpdated =>
      'İşarə yeniləndi. Əsas ekranınızın təzələnməsi bir an çəkə bilər.';

  @override
  String get iconSavedRelease =>
      'Seçim yadda saxlanıldı. Əsas ekran simvolu buraxılış quruluşlarında yenilənir.';

  @override
  String couldNotChangeIcon(String error) {
    return 'İkonanı dəyişmək mümkün olmadı: $error';
  }

  @override
  String get launcherClassicBlack => 'Klassik (qara)';

  @override
  String get launcherLight => 'İşıq';

  @override
  String get launcherNothingRed => 'Qırmızı bir şey yoxdur';

  @override
  String get launcherNothingBlue => 'Nothing mavi';

  @override
  String get launcherNothingGreen => 'Nothing yaşıl';

  @override
  String get launcherSolidGreen => 'Tünd yaşıl';

  @override
  String get launcherSolidBlue => 'Tünd mavi';

  @override
  String get launcherDarkGrey => 'Tünd boz';

  @override
  String get launcherCream => 'Krem';

  @override
  String get launcherRetroPhone => 'Retro telefon';

  @override
  String get launcherRetroPhoneLight => 'Retro telefon (işıq)';

  @override
  String get voiceSearchUnavailable => 'Bu cihazda səsli axtarış mövcud deyil.';

  @override
  String voiceSearchFailed(String error) {
    return 'Səsli axtarış alınmadı: $error';
  }

  @override
  String get customColor => 'Xüsusi';

  @override
  String get selectColor => 'Rəng seçin';

  @override
  String get reset => 'Sıfırlayın';

  @override
  String get simPickerTitle => 'SIM seçin';

  @override
  String get simChooseForCall => 'Bu zəng üçün SIM seçin';

  @override
  String get defaultSimAsk => 'Hər dəfə soruş';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Əlaqə məlumatları';

  @override
  String get call => 'Zəng edin';

  @override
  String get share => 'Paylaşın';

  @override
  String get favourite => 'Sevimli';

  @override
  String get unfavourite => 'Sevimli deyil';

  @override
  String get blockContact => 'Kontaktı bloklayın';

  @override
  String get unblockContact => 'Kontaktı blokdan çıxarın';

  @override
  String get deleteContact => 'Kontaktı silin';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-poçt';

  @override
  String get ringtone => 'Zəng melodiyası';

  @override
  String get defaultRingtone => 'Defolt';

  @override
  String get simForContact => 'Bu kontakt üçün SIM';

  @override
  String get callHistoryTitle => 'Zəng tarixçəsi';

  @override
  String get noCallsWithNumber => 'Bu nömrə ilə zəng yoxdur';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}dəq ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Qlif animasiyası';

  @override
  String get inCallGlyphAnimationStyle => 'Zəngdə Glif animasiyası';

  @override
  String get recordsOff => 'Söndür';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Defolt SIM';

  @override
  String get nothingPhoneOnly => 'Heç bir şey yalnız telefon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Qlif funksiyaları heç bir şey telefon tələb etmir';

  @override
  String get custom => 'Xüsusi';

  @override
  String presetColorHex(String hex) {
    return 'Əvvəlcədən qurulmuş · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Fərdi · $hex';
  }

  @override
  String get oneContact => '1 əlaqə';

  @override
  String upToContacts(int count) {
    return '$count-a qədər kontakt';
  }

  @override
  String get answerButtonTapSubtitle => 'Cavab vermək üçün düyməyə toxunun';

  @override
  String get filterCalls => 'Zəngləri filtrləyin';

  @override
  String get filterTooltip => 'Filtr';

  @override
  String get settingsTooltip => 'Parametrlər';

  @override
  String get filterAllSubtitle => 'Bütün zəng jurnalı';

  @override
  String get filterMissedSubtitle => 'Qaçırıldı və rədd edildi';

  @override
  String get filterContactsSubtitle =>
      'Zənglər yadda saxlanmış kontakta uyğunlaşdırıldı';

  @override
  String get filterNonContactsSubtitle => 'Ünvan kitabçanızda olmayan nömrələr';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Davam edən zəng: $detail';
  }

  @override
  String get defaultSimForCalls => 'Zənglər üçün standart SIM';

  @override
  String get blinkInterval => 'Göz qırpma intervalı';

  @override
  String get close => 'Bağlayın';

  @override
  String get frequentlyContactedInfoBody =>
      'Seçdiyiniz müddət ərzində hər bir nömrə ilə nə qədər gələn, gedən, buraxılmış və ya rədd edilmiş zənglər əsasında ən çox çağırılan telefon nömrələrinizi Sonlar tabının yuxarı hissəsində göstərir.\n\nQeydlərin sayı: bunu söndürmək üçün 0-a təyin edin. Çox sayda üst kontaktı göstərmək üçün 1-20 istifadə edin.\n\nMüddət yalnız ən azı bir kontakt göstərildikdə tətbiq edilir.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count işıqlar, ${ms}ms sürət';
  }

  @override
  String get deleteContactQuestion => 'Kontakt silinsin?';

  @override
  String get deleteContactBody =>
      'Bu kontakt cihazınızdan həmişəlik silinəcək.';

  @override
  String get blockContactQuestion => 'Kontakt bloklansın?';

  @override
  String get unblockContactQuestion => 'Kontakt blokdan çıxarılsın?';

  @override
  String get blockContactBody =>
      'Siz artıq bu kontaktdan zənglər və ya mətnlər qəbul etməyəcəksiniz.';

  @override
  String get unblockContactBody =>
      'Siz bu kontaktdan zənglər və mətnlər almağa başlayacaqsınız.';

  @override
  String get contactBlocked => 'Kontakt bloklanıb';

  @override
  String get contactUnblocked => 'Kontakt blokdan çıxarıldı';

  @override
  String get noPhoneNumbersToBlock =>
      'Blok etmək üçün telefon nömrələri yoxdur';

  @override
  String get simSameAsSystem => 'Sistemlə eyni';

  @override
  String get simSameAsSystemSubtitle => 'Parametrlərdə Defolt SIM-i izləyir';

  @override
  String get simAskEveryTimeForContact =>
      'Bu kontakt üçün həmişə SIM seçicisini göstərin';

  @override
  String get ringtoneSetForContact =>
      'Zəng melodiyası bu kontakt üçün qlobal olaraq təyin edilmişdir';

  @override
  String get ringtoneClearedForContact =>
      'Əlaqə zəng melodiyasını defolt vəziyyətinə qaytarın';

  @override
  String get ringtoneSilent => 'Səssiz';

  @override
  String failedPickRingtone(String error) {
    return 'Zəng melodiyasını seçmək alınmadı: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Zəng melodiyasını təyin etmək alınmadı: $error';
  }

  @override
  String genericError(String error) {
    return 'Xəta: $error';
  }

  @override
  String get noCallHistoryFound => 'Zəng tarixçəsi tapılmadı';

  @override
  String get speedDialVoicemail => 'Sürətli yığım: Səsli poçt';

  @override
  String shareContactSubject(String name) {
    return 'Əlaqə: $name';
  }

  @override
  String get contactInfo => 'Əlaqə məlumatı';

  @override
  String get dontAskAgainSim => 'Bir daha soruşma';

  @override
  String get simDontAskAgainSubtitle =>
      'Bu SIM-i defolt olaraq istifadə edin (Parametrlərdə dəyişin)';

  @override
  String get addContact => 'Kontakt əlavə edin';

  @override
  String get createContact => 'Əlaqə yaradın';

  @override
  String get paste => 'Yapışdırın';

  @override
  String get clear => 'Təmiz';

  @override
  String get returnToCall => 'Zəngə qayıdın';

  @override
  String get numberOfRecordsTitle => 'Qeydlərin sayı';

  @override
  String get recordsPickerSubtitle =>
      'Göstəriləcək neçə tez-tez əlaqə saxlanılan giriş (0 = deaktiv)';

  @override
  String get torchInfoTitle => 'Məşəl yanıb-sönür';

  @override
  String get torchInfoBody =>
      'Gələn, gedən və ya davam edən zənglər zamanı kamera flaşını yanıb-sönür. Qlif işıqlarından asılı olmayaraq.';

  @override
  String get glyphMapTitle => 'Qlif düzümü';

  @override
  String get glyphMapBody =>
      'Heç bir şey Telefon 1 Glyph LED zonaları. Gedən və zəngdaxili animasiyalar bu kanallardan istifadə edir.';

  @override
  String get answerMethodTitle => 'Cavab üsulu';

  @override
  String get glyphOutgoingCallStyleTitle => 'Gedən zəng tərzi';

  @override
  String get glyphInCallAnimationTitle => 'Zəng animasiyasında qlif';

  @override
  String get themePickerTitle => 'Mövzu';

  @override
  String get torchIncomingTitle => 'Daxil olan zəng məşəli';

  @override
  String get torchOutgoingTitle => 'Gedən zəng məşəli';

  @override
  String get torchOngoingTitle => 'Davam edən zəng məşəli';

  @override
  String get timePeriodTitle => 'Vaxt dövrü';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Bu zəng tarixçədən silinsin?';

  @override
  String get confirmDeleteAllCalls =>
      'Bu nömrə ilə edilən bütün zənglər silinsin?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Mesaj göndərin';

  @override
  String get addToExistingContactAction => 'Kontakta əlavə edin';

  @override
  String get mobileLabel => 'Mobil';

  @override
  String get callingSimForContactTitle => 'Bu kontakt üçün SIM-ə zəng edilir';

  @override
  String get contactSettings => 'Əlaqə parametrləri';

  @override
  String get setCallingSim => 'Zəng SİM-i təyin edin';

  @override
  String get contactRingtone => 'Əlaqə melodiya';

  @override
  String get shareContact => 'Əlaqə paylaşın';

  @override
  String get blockNumbers => 'Blok nömrələri';

  @override
  String get unblockNumbers => 'Nömrələri blokdan çıxarın';

  @override
  String get connectedApps => 'Qoşulmuş proqramlar';

  @override
  String get simNotSet => 'Qurulmayıb';

  @override
  String get ringtoneDefault => 'Defolt';

  @override
  String get customRingtone => 'Xüsusi';

  @override
  String get aboutSection => 'Haqqında';

  @override
  String get aboutFeedbackSection => 'Haqqında və rəy';

  @override
  String get aboutDescription =>
      'Heç bir şey Dialer açıq mənbə deyil. Əgər siz tərtibatçısınızsa, kodu araşdırıb töhfə verə bilərsiniz.';

  @override
  String get aboutViewSource => 'GitHub-da baxın';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Linki açmaq mümkün olmadı';

  @override
  String get reviewSection => 'Baxış';

  @override
  String get reviewDescription =>
      'Nothing Dialer-dən zövq alırsınız? Google Play-də reytinqiniz başqalarına tətbiqi tapmağa kömək edir.';

  @override
  String get reviewRateOnPlay => 'Google Play-də qiymətləndirin';

  @override
  String get reviewRateOnPlaySubtitle => 'Play Store siyahısını açır';

  @override
  String get reviewCouldNotOpen => 'Google Play-i açmaq mümkün olmadı';

  @override
  String get breathSpeed => 'Nəfəs sürəti';

  @override
  String get breathSpeedBlinkHint =>
      'Aşağı = Göz qırpmaq, Yüksək = Yavaş nəfəs';

  @override
  String get speedSliderHint => 'Aşağı = Daha sürətli, Yüksək = Daha Yavaş';

  @override
  String get swatchDefault => 'Defolt';

  @override
  String get customAccentColorPicker => 'Fərdi vurğu rəngi';

  @override
  String get customLightBackgroundPicker => 'Fərdi açıq fon';

  @override
  String get customDarkBackgroundPicker => 'Fərdi qaranlıq fon';

  @override
  String get customCallBackgroundPicker => 'Fərdi zəng fonu';

  @override
  String get ongoingCallStyleTitle => 'Davam edən zəng tərzi';

  @override
  String get glyphMapUnavailable => 'Qlif xəritəsi əlçatan deyil';

  @override
  String get animationDelayRange => 'Animasiya gecikməsi (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Animasiya Gecikməsi (0,1s - 10s)';

  @override
  String get inCallMute => 'Səssiz';

  @override
  String get inCallKeypad => 'Klaviatura';

  @override
  String get inCallSpeaker => 'Natiq';

  @override
  String get inCallMore => 'Daha çox';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefon';

  @override
  String get inCallAddCall => 'Zəng əlavə edin';

  @override
  String get inCallChangeSim => 'SIM dəyişdirin';

  @override
  String get inCallDecline => 'Rədd olun';

  @override
  String get inCallAnswer => 'Cavab verin';

  @override
  String get inCallMessage => 'Mesaj';

  @override
  String get inCallCalling => 'Zəng edilir...';

  @override
  String get inCallIncoming => 'Gələn zəng';

  @override
  String get inCallSelectSim => 'SIM seçin...';

  @override
  String get inCallSwitchingSim => 'SIM dəyişdirilir...';

  @override
  String get inCallCallEnded => 'Zəng bitdi';

  @override
  String inCallCallingVia(String sim) {
    return '$sim vasitəsilə zəng';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return '<b>$sim</b> vasitəsilə zəng';
  }

  @override
  String get inCallChooseSim => 'Bu zəng üçün SIM seçin';

  @override
  String get inCallDragAnswerDecline =>
      'Cavab vermək üçün sağa sürüşdürün · Rədd etmək üçün sola çəkin';

  @override
  String inCallMobileNumber(String number) {
    return 'Mobil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Cari)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return '<b>$sim</b> vasitəsilə zəng edin';
  }

  @override
  String get inCallCallFrom => '-dan zəng edin';

  @override
  String get inCallUnknown => 'Naməlum';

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
  String get selectContactRingtone => 'Əlaqə zəng melodiyasını seçin';

  @override
  String get speakToSearchPrompt => 'Axtarmaq üçün danışın';

  @override
  String get phonePermissionRequired => 'Telefon icazəsi tələb olunur';

  @override
  String callFailed(String error) {
    return 'Zəng alınmadı: $error';
  }

  @override
  String get callPermissionDenied => 'Zəng icazəsi rədd edildi';

  @override
  String get alreadyDefaultDialer => 'Artıq defolt zəng edən kimi təyin edilib';

  @override
  String get resetCustomization => 'Fərdiləşdirməni sıfırlayın';

  @override
  String get resetCustomizationSubtitle =>
      'Seçilmiş parametrləri defoltlara bərpa edin';

  @override
  String get resetCustomizationInfoTitle => 'Nə sıfırlanır';

  @override
  String get resetCustomizationInfoBody =>
      'Bunlar defoltlarına qayıdır:\n\n• Dil (cihazın defolt)\n• Mövzu, fon, vurğu və zəng fonu rəngləri\n• Şriftlər və proqram piktoqramı\n• SİM nişanının rəngləri və üslubları\n• Cavab metodu\n• Zənglər zamanı məşəl yanıb-sönür\n• Qlifli zəng və zəngdaxili animasiyalar\ntez-tez əlaqə saxlamayıb (təmas müddəti)\n\ndəyişdirildi: defolt SIM, bloklanmış nömrələr, ən sonların axtarışı və sevimlilər.';

  @override
  String get resetCustomizationConfirmTitle => 'Fərdiləşdirmə sıfırlansın?';

  @override
  String get resetCustomizationConfirmBody =>
      'Seçilmiş parametrlər defoltlarına qayıdacaq. Defolt SIM, bloklanmış nömrələr, ən sonlar və sevimlilər olduğu kimi qalır.';

  @override
  String get resetCustomizationDone => 'Parametrlər defoltlara sıfırlanır';

  @override
  String get defaultDialerTitle => 'VARSAYILAN\nET';

  @override
  String get defaultDialerBody =>
      'Nothing Dialer istifadə etmək üçün o, varsayılan telefon tətbiqiniz kimi təyin edilməlidir. Bu, zəngləri idarə etməyə, tarixçəyə baxmağa və Glyph animasiyalarından istifadə etməyə imkan verir.';

  @override
  String get defaultDialerButton => 'VARSAYILAN ET';

  @override
  String get appIconPickerTitle => 'Tətbiq ikonu';

  @override
  String get iconUpdatedApplied =>
      'İkon yeniləndi. Ana ekranınızın yenilənməsi bir an çəkə bilər.';

  @override
  String get iconUpdatedSaved =>
      'Seçim yadda saxlanıldı. Ana ekran ikonu buraxılış versiyalarında yenilənir.';

  @override
  String get contactAvatarStyleNormal => 'Normal';

  @override
  String get contactAvatarStyleNothing => 'Nothing üslubu';

  @override
  String contactsCount(int count) {
    return '$count kontakt';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return 'Seçilmiş müddətdə $count zəng';
  }

  @override
  String get notifChannelOngoingCalls => 'Davam edən zənglər';

  @override
  String get notifChannelIncomingCalls => 'Gələn zənglər';

  @override
  String get notifChannelMissedCalls => 'Buraxılmış zənglər';

  @override
  String notifIncomingCallFrom(String number) {
    return '$number nömrəsindən gələn zəng';
  }

  @override
  String get notifTapToReturn => 'Zəngə qayıtmaq üçün toxunun';

  @override
  String get inCallUnmute => 'Səsi aç';

  @override
  String get inCallEnd => 'Bitir';

  @override
  String get missedCallSingle => 'Buraxılmış zəng';

  @override
  String missedCallCount(int count) {
    return '$count buraxılmış zəng';
  }

  @override
  String get missedCallBack => 'Geri zəng et';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Geri zəng etmək üçün telefon icazəsi verin';

  @override
  String get nativeCannotPlaceCall => 'Zəng etmək mümkün olmadı';

  @override
  String get nativeCallFailedGeneric => 'Zəng uğursuz oldu';

  @override
  String get quickReplyInClass => 'Dərsdəyəm';

  @override
  String get quickReplyCallBack => 'Sizə geri zəng edəcəyəm.';

  @override
  String get quickReplyCallLater => 'Sizə sonra zəng edəcəyəm.';

  @override
  String get quickReplyInBus => 'Avtobusdayam';

  @override
  String get quickReplyWriteOwn => 'Özünüz yazın...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Bu cihazda nitq tanıyıcı quraşdırılmayıb. Google tətbiqini quraşdırın və ya Device Speech Services-i aktiv edin.';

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
