// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'Tiada apa-apa Dialer';

  @override
  String get settings => 'tetapan';

  @override
  String get settingsSearchHint => 'Tetapan carian';

  @override
  String get settingsSearchNoResults => 'Tiada tetapan ditemui';

  @override
  String get general => 'Umum';

  @override
  String get appearanceSection => 'Penampilan';

  @override
  String get inCallScreenSection => 'Skrin dalam panggilan';

  @override
  String get simAndCallsSection => 'SIM & panggilan';

  @override
  String get callListsSection => 'Senarai panggilan';

  @override
  String get contactsAndRecentsSection => 'Kenalan & terkini';

  @override
  String get glyphCallingSection => 'Glyph - memanggil';

  @override
  String get glyphOngoingSection => 'Glyph - semasa panggilan';

  @override
  String get torchIncomingGroup => 'masuk';

  @override
  String get torchOutgoingGroup => 'Keluar';

  @override
  String get torchDuringCallGroup => 'Semasa panggilan';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Lalai Sistem';

  @override
  String get themeLight => 'Cahaya';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeFollowSystem => 'Ikut tetapan sistem';

  @override
  String get themeAlwaysLight => 'Sentiasa gunakan tema ringan';

  @override
  String get themeAlwaysDark => 'Sentiasa gunakan tema gelap';

  @override
  String get language => 'Bahasa';

  @override
  String get languageDeviceDefault => 'Lalai peranti';

  @override
  String get languagePickerTitle => 'Bahasa';

  @override
  String get languageSearchHint => 'Cari bahasa';

  @override
  String get font => 'fon';

  @override
  String get fontSystem => 'Sistem lalai';

  @override
  String get fontNdot => 'Tiada apa-apa (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Sesetengah fon tidak menyertakan setiap sistem tulisan. Muat turun pek ini supaya semua bahasa dipaparkan dengan betul.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Fon ini sudah dimuat turun pada peranti ini.';

  @override
  String get fontNotoDownload => 'Fon berbilang bahasa';

  @override
  String get fontNotoDownloading => 'Memuat turun…';

  @override
  String get fontNotoReady => 'Dimuat turun';

  @override
  String get fontNotoDownloadFailed =>
      'Muat turun fon gagal. Semak sambungan anda dan cuba lagi.';

  @override
  String get fontNotoUseAfterDownload =>
      'Muat turun fon berbilang bahasa untuk sokongan bahasa penuh';

  @override
  String get fontPickerTitle => 'fon';

  @override
  String get fontPreviewSample => 'Tiada apa-apa Dialer';

  @override
  String get fontAppWide => 'Fon apl';

  @override
  String get fontApplyTo => 'Mohon kepada';

  @override
  String get fontApplyEntireApp => 'Keseluruhan apl';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Fon yang sama di mana-mana, termasuk dalam panggilan';

  @override
  String get fontApplyTitlesOnly => 'Tajuk & tajuk';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Tajuk besar dan tajuk bahagian sahaja';

  @override
  String get fontApplyCustomize => 'Sesuaikan';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Pilih fon setiap skrin dan jenis teks';

  @override
  String get fontCustomizeSection => 'Sesuaikan mengikut skrin';

  @override
  String get fontCustomizeScreenHint =>
      'Pilih fon untuk setiap gaya teks. Gaya tidak berubah menggunakan fon apl di atas.';

  @override
  String get fontResetScreen => 'Tetapkan semula';

  @override
  String get fontUsesAppDefault => 'Sama seperti fon aplikasi';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Gaya tersuai $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'Panggilan & orang';

  @override
  String get fontCustomizeGroupDialer => 'Pendail';

  @override
  String get fontCustomizeGroupApp => 'Apl & sistem';

  @override
  String get fontCustomizeEditScreens => 'Edit fon setiap skrin';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Ketik skrin, kemudian laraskan gaya teks';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Skrin $count disesuaikan';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fon untuk $role';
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
  String get fontRolePageTitle => 'Tajuk halaman';

  @override
  String get fontRoleSectionHeader => 'Pengepala bahagian';

  @override
  String get fontRolePrimary => 'Teks utama';

  @override
  String get fontRoleSecondary => 'Teks sekunder';

  @override
  String get fontRoleButton => 'Butang';

  @override
  String get fontRoleDialKey => 'Kekunci pad dail';

  @override
  String get fontSurfaceRecents => 'Terkini';

  @override
  String get fontSurfaceContacts => 'Kenalan';

  @override
  String get fontSurfaceSettings => 'tetapan';

  @override
  String get fontSurfaceDialpad => 'Pad dail';

  @override
  String get fontSurfaceShell => 'Navigasi';

  @override
  String get fontSurfaceDefaultDialer => 'Gesaan pendail lalai';

  @override
  String get fontSurfaceFavourites => 'Kegemaran';

  @override
  String get fontSurfaceBlocked => 'Nombor disekat';

  @override
  String get fontSurfaceContactDetail => 'Butiran kenalan';

  @override
  String get fontSurfaceCallHistory => 'Sejarah panggilan';

  @override
  String get fontSurfaceSheets => 'Helaian & pemetik';

  @override
  String get fontSurfaceInCall => 'Skrin dalam panggilan';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - keseluruhan apl';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - tajuk sahaja';
  }

  @override
  String get fontSubtitleCustomize => 'Tersuai setiap skrin';

  @override
  String get fontTextSizeSection => 'Saiz teks';

  @override
  String get fontTextSizeTitle => 'Tajuk';

  @override
  String get fontTextSizeSubtitle => 'Sari kata';

  @override
  String get fontTextSizeContent => 'Teks badan';

  @override
  String get fontTextSizeHint =>
      'Saiz semasa adalah di tengah. Tunduk lebih kecil atau lebih besar mengikut keperluan.';

  @override
  String get fontTextSizeDefault => 'Lalai';

  @override
  String get fontTextSizeCustom => 'Saiz tersuai';

  @override
  String get fontTextSizeReset => 'Tetapkan semula kepada lalai';

  @override
  String get fontTextSizePreviewLabel => 'Pratonton';

  @override
  String get background => 'Latar belakang';

  @override
  String get accent => 'Loghat';

  @override
  String get lightBackground => 'Latar belakang terang';

  @override
  String get lightAccent => 'Loghat ringan';

  @override
  String get darkBackground => 'Latar belakang gelap';

  @override
  String get darkAccent => 'Loghat gelap';

  @override
  String get callBackground => 'Latar belakang panggilan';

  @override
  String get contactPhotos => 'Foto kenalan';

  @override
  String get contactPhotoDisplayMode => 'Mod paparan';

  @override
  String get contactPhotoModeOff => 'Mati';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Tunjukkan inisial sahaja, tiada foto kenalan';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Tunjukkan foto yang dipotong kepada bentuk dalam senarai dan panggilan';

  @override
  String get contactPhotoModeFullscreen => 'Skrin penuh';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Gunakan foto kenalan sebagai latar belakang pada skrin perincian dan dalam panggilan';

  @override
  String get contactPhotoFullscreenPlacementSection =>
      'Kedudukan latar belakang';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Skrin penuh';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Foto memenuhi keseluruhan skrin di belakang kandungan';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Bahagian atas';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto di separuh atas, kurang zum, lebih banyak wajah kelihatan';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Tengah';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Foto dipusatkan secara menegak pada skrin';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Bahagian bawah';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto di separuh bawah skrin';

  @override
  String get contactAvatarShape => 'Bentuk avatar';

  @override
  String get contactAvatarShapeSubtitle =>
      'Bentuk yang digunakan untuk avatar dalam kenalan, kegemaran dan pada skrin panggilan';

  @override
  String get contactAvatarShapeCircle => 'Bulatan';

  @override
  String get contactAvatarShapeRoundedSquare => 'Petak bulat';

  @override
  String get contactAvatarShapeSquircle => 'Tupai';

  @override
  String get contactAvatarShapeDiamond => 'Berlian';

  @override
  String get contactAvatarShapeHexagon => 'Heksagon';

  @override
  String get contactAvatarShapeOctagon => 'Octagon';

  @override
  String get contactAvatarShapeStar => 'Bintang';

  @override
  String get contactAvatarShapeShield => 'Perisai';

  @override
  String get contactAvatarShapePentagon => 'Pentagon';

  @override
  String get recentsContactPhotosSection => 'Terkini';

  @override
  String get recentsShowContactPhotos => 'Tunjukkan foto dalam Terbaru';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Paparkan foto kenalan pada skrin Terbaharu. Mati secara lalai.';

  @override
  String get recentsAvatarShape => 'Bentuk avatar terkini';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Bentuk yang digunakan untuk avatar pada skrin Terbaharu sahaja';

  @override
  String get contactAvatarSize => 'Saiz avatar kenalan';

  @override
  String get contactAvatarSizeSubtitle =>
      'Saiz avatar dalam Kenalan, Kegemaran dan butiran kenalan';

  @override
  String get recentsAvatarSize => 'Saiz avatar Terkini';

  @override
  String get recentsAvatarSizeSubtitle => 'Saiz avatar dalam senarai Terkini';

  @override
  String get openDialpadOnLaunch => 'Buka pad dail semasa pelancaran';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Tunjukkan pad dail apabila anda membuka aplikasi';

  @override
  String get dialpadDeleteButton => 'Butang padam';

  @override
  String get dialpadDeleteColorDefault => 'Warna tema';

  @override
  String get dialpadDeleteSize => 'Saiz';

  @override
  String get customDialpadDeletePicker => 'Warna butang padam';

  @override
  String get contactPhotoPreviewContacts => 'Kenalan';

  @override
  String get contactPhotoPreviewRecents => 'Terkini';

  @override
  String get contactPhotoPreviewBothOn =>
      'Foto ditunjukkan dalam kenalan dan Terbaru';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Foto dalam kenalan sahaja - Terbaru menunjukkan parap';

  @override
  String get contactPhotoPickFromGallery => 'Pilih daripada galeri';

  @override
  String get contactPhotoRemove => 'Alih keluar foto';

  @override
  String get contactPhotoUpdated => 'Foto kenalan dikemas kini';

  @override
  String get contactPhotoRemoved => 'Foto kenalan dialih keluar';

  @override
  String get contactPhotoPickError => 'Tidak dapat mengemas kini foto kenalan';

  @override
  String get contactPhotoCropTitle => 'Pangkas foto';

  @override
  String get contactPhotoCropDone => 'Selesai';

  @override
  String get contactPhotoCropCancel => 'Batal';

  @override
  String get appIcon => 'Ikon apl';

  @override
  String get answerMethod => 'Kaedah jawapan';

  @override
  String get answerSlide => 'Slaid untuk menjawab';

  @override
  String get answerSlideSubtitle =>
      'Leret ke kiri/kanan pada bar, seperti Google Phone';

  @override
  String get answerButton => 'Ketik butang';

  @override
  String get answerButtonSubtitle => 'Ketik butang jawab atau tolak';

  @override
  String get answerHuawei => 'gaya Huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Seret bulatan ke telefon hijau untuk menjawab';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - seret ke hijau / merah';

  @override
  String get answerWithVolumeKey => 'Kekunci jawab';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Kekunci kelantangan menjawab panggilan masuk';

  @override
  String get endCallWithPowerKey => 'Kekunci tamatkan panggilan';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Butang kuasa menolak panggilan masuk atau menamatkan panggilan semasa';

  @override
  String get calling => 'Memanggil';

  @override
  String get callDisplay => 'Paparan panggilan';

  @override
  String get callDisplaySubtitleDefault => 'Tunjukkan nama dan nombor';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nama hanya pada masuk';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nama hanya pada keluar';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Nama hanya semasa panggilan';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM disembunyikan semasa masuk';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing =>
      'SIM disembunyikan semasa keluar';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'SIM disembunyikan semasa panggilan';

  @override
  String get incomingUi => 'Panggilan masuk';

  @override
  String get incomingUiSubtitleDefault =>
      'Skrin penuh semasa dikunci dan dibuka kunci';

  @override
  String get incomingUiSheetTitle => 'Panggilan masuk';

  @override
  String get incomingUiWhenLocked => 'Apabila telefon dikunci';

  @override
  String get incomingUiWhenUnlocked =>
      'Pada skrin utama atau dalam aplikasi lain';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Semasa anda berada di dalam Nothing Dialer, panggilan masuk menggunakan kad dalam aplikasi. Pop timbul sistem digunakan pada skrin utama atau dalam aplikasi lain.';

  @override
  String get incomingUiStyleFullscreen => 'Skrin penuh';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Jawab di atas skrin kunci atau aplikasi semasa';

  @override
  String get incomingUiStylePopup => 'Pop timbul';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Kad atas dengan pilihan jawab dan tolak';

  @override
  String get incomingUiFullScreenPermissionTitle => 'Skrin kunci skrin penuh';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android mesti membenarkan pemberitahuan skrin penuh untuk Nothing Dialer atau panggilan tidak akan menutup skrin kunci.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Benarkan dalam Tetapan';

  @override
  String get callDisplaySheetTitle => 'Paparan panggilan';

  @override
  String get callDisplayHideNumberSection => 'Sembunyikan nombor';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Untuk kenalan yang disimpan sahaja. Nombor yang tidak diketahui masih menunjukkan nombor tersebut.';

  @override
  String get callDisplayHideSimSection => 'Sembunyikan panggilan SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Panggilan masuk';

  @override
  String get callDisplayHideNumberOutgoing => 'Panggilan keluar';

  @override
  String get callDisplayHideNumberInCall => 'Semasa panggilan';

  @override
  String get callDisplayHideSimIncoming => 'Panggilan masuk';

  @override
  String get callDisplayHideSimOutgoing => 'Panggilan keluar';

  @override
  String get callDisplayHideSimInCall => 'Semasa panggilan';

  @override
  String get defaultSim => 'SIM lalai';

  @override
  String get simIconColor => 'Warna ikon SIM';

  @override
  String simIconColorFor(String label) {
    return 'Warna ikon $label';
  }

  @override
  String get simIconColorSubtitle => 'Lencana pada sejarah panggilan';

  @override
  String get simIconColorDefault => 'Tema lalai';

  @override
  String get simIconStyleOutline => 'Garis besar';

  @override
  String get simIconStyleFill => 'isi';

  @override
  String get simIconStyleSection => 'Gaya';

  @override
  String get simIconBadgeColor => 'warna';

  @override
  String get customSimIconColorPicker => 'Warna ikon SIM tersuai';

  @override
  String get askEveryTime => 'Tanya setiap masa';

  @override
  String get askEveryTimeSubtitle =>
      'Tunjukkan pemilih SIM sebelum setiap panggilan';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Tiada kad SIM ditemui';

  @override
  String couldNotLoadSims(String error) {
    return 'Tidak dapat memuatkan SIM: $error';
  }

  @override
  String get allFavourites => 'Semua kegemaran';

  @override
  String get allFavouritesSubtitle =>
      'Susun semula, alih keluar dan tambah daripada kenalan';

  @override
  String get blockedNumbers => 'Nombor disekat';

  @override
  String get blockedNumbersSubtitle => 'Lihat dan nyahsekat nombor';

  @override
  String get soundsAndVibration => 'Bunyi dan getaran';

  @override
  String get soundsAndVibrationSubtitle =>
      'Nada dering, getaran, nada pad dail';

  @override
  String couldNotOpenSettings(String error) {
    return 'Tidak dapat membuka tetapan: $error';
  }

  @override
  String get frequentlyContacted => 'Kerap Dihubungi';

  @override
  String get numberOfRecords => 'Bilangan rekod';

  @override
  String get timePeriod => 'Tempoh masa';

  @override
  String get periodLast24Hours => '24 jam terakhir';

  @override
  String get periodLast24HoursSubtitle => 'Panggilan dari hari lalu';

  @override
  String get periodLast7Days => '7 hari lepas';

  @override
  String get periodLast7DaysSubtitle => 'Panggilan dari minggu lalu';

  @override
  String get periodLast30Days => '30 hari lepas';

  @override
  String get periodLast30DaysSubtitle => 'Panggilan dari bulan lalu';

  @override
  String get periodLast12Months => '12 bulan lepas';

  @override
  String get periodLast12MonthsSubtitle => 'Panggilan dari tahun lalu';

  @override
  String get periodAllTime => 'Sepanjang masa';

  @override
  String get periodAllTimeSubtitle => 'Keseluruhan sejarah panggilan';

  @override
  String get frequentMaxOff => 'Mati';

  @override
  String frequentMaxCount(int count) {
    return '$count kenalan';
  }

  @override
  String get torchBlink => 'Kelip Obor';

  @override
  String get torchIncomingCall => 'Obor panggilan masuk';

  @override
  String get torchOutgoingCall => 'Obor panggilan keluar';

  @override
  String get torchOngoingCall => 'Obor panggilan berterusan';

  @override
  String get torchIncomingInterval => 'Selang kejap masuk';

  @override
  String get torchOutgoingInterval => 'Selang kejap keluar';

  @override
  String get torchOngoingInterval => 'Selang kelipan berterusan';

  @override
  String get torchOff => 'Mati';

  @override
  String get torchOffIncomingSubtitle => 'Tiada obor semasa berdering';

  @override
  String get torchOffOutgoingSubtitle => 'Tiada obor semasa mendail';

  @override
  String get torchOffOngoingSubtitle => 'Tiada obor semasa panggilan aktif';

  @override
  String get torchFixedInterval => 'Selang tetap';

  @override
  String get torchFixedIntervalSubtitle =>
      'Berkelip pada kelajuan yang ditetapkan';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds kejap';
  }

  @override
  String get flashlightUnavailable =>
      'Lampu suluh tidak tersedia pada peranti ini';

  @override
  String get glyphLights => 'Lampu Glyph';

  @override
  String get glyphCallingAnimation => 'Animasi panggilan Glyph';

  @override
  String get glyphOngoingAnimation => 'Animasi panggilan berterusan Glyph';

  @override
  String get glyphNone => 'tiada';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Lumpuhkan lampu Glyph untuk panggilan keluar';

  @override
  String get glyphNoneInCallSubtitle =>
      'Lumpuhkan lampu Glyph semasa aktif dalam panggilan';

  @override
  String get glyphBreathProgress => 'Nafas & Kemajuan';

  @override
  String get glyphBreathProgressSubtitle =>
      'Lampu bernafas semasa talian mengisi lebih 65s';

  @override
  String get glyphAccumulate => 'Terkumpul';

  @override
  String get glyphAccumulateSubtitle => 'Mengumpul animasi pada lampu C1-C4';

  @override
  String get glyphSingle => 'Bujang';

  @override
  String get glyphSingleSubtitle => 'Cahaya tunggal bergerak merentasi C1-C4';

  @override
  String get glyphBreath => 'nafas';

  @override
  String get glyphBreathSubtitle => 'Pilih lampu dan kelajuan';

  @override
  String get glyphSteady => 'mantap';

  @override
  String get glyphSteadySubtitle => 'Lampu terpilih kekal menyala';

  @override
  String get breathSettings => 'Tetapan Nafas';

  @override
  String get activeLights => 'Lampu Aktif';

  @override
  String lightsCount(int count) {
    return '$count lampu';
  }

  @override
  String get speedSettings => 'Tetapan Kelajuan';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms kelewatan';
  }

  @override
  String get durationAndSpeed => 'Tempoh & Kelajuan';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return 'Tempoh ${duration}s, selang ${interval}ms';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get done => 'Selesai';

  @override
  String get save => 'Jimat';

  @override
  String get block => 'Sekat';

  @override
  String get delete => 'Padam';

  @override
  String get recents => 'Terkini';

  @override
  String get contacts => 'Kenalan';

  @override
  String get hideFavouritesOnRecents => 'Sembunyikan kegemaran pada Terbaru';

  @override
  String get showFavouritesOnRecents => 'Tunjukkan kegemaran pada Terbaru';

  @override
  String get ongoingCall => 'Panggilan berterusan';

  @override
  String get setAsDefaultTitle => 'TETAPKAN SEBAGAI\nlalai';

  @override
  String get setAsDefaultBody =>
      'Untuk menggunakan Nothing Dialer, ia mesti ditetapkan sebagai apl telefon lalai anda. Ini membolehkan anda mengurus panggilan, melihat sejarah dan menggunakan animasi Glyph.';

  @override
  String get setAsDefaultButton => 'TETAPKAN SEBAGAI LALAI';

  @override
  String get nothingDialerBrand => 'TIADA PENDAIL 1';

  @override
  String get favourites => 'Kegemaran';

  @override
  String get addFavourite => 'Tambah kegemaran';

  @override
  String get favouritesDrawerHint =>
      'Gunakan menu untuk menambah kenalan. Ketik di luar laci atau leret hingga tertutup. Bintangkan kenalan daripada butiran mereka, atau tekan lama panggilan dalam Terbaru.';

  @override
  String get menu => 'Menu';

  @override
  String get noFavouritesYet =>
      'Tiada kegemaran lagi.\nBuka menu untuk menambah satu atau bintangkan kenalan.';

  @override
  String get contactsPermissionNeeded => 'Kebenaran kenalan diperlukan';

  @override
  String get chooseContact => 'Pilih kenalan';

  @override
  String get noPhone => 'Tiada telefon';

  @override
  String get pickNumber => 'Pilih nombor';

  @override
  String get contactHasNoPhone => 'Kenalan ini tidak mempunyai nombor telefon';

  @override
  String get blockNumber => 'Nombor blok';

  @override
  String get enterPhoneNumber => 'Masukkan nombor telefon';

  @override
  String unblockedDisplay(String display) {
    return 'Disekat $display';
  }

  @override
  String get couldNotUnblockNumber => 'Tidak dapat menyahsekat nombor';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked disekat • $matched dipadankan';
  }

  @override
  String get contactsPermissionMissing =>
      'Kebenaran kenalan tiada. Ketik untuk membetulkan.';

  @override
  String get noBlockedNumbers => 'Tiada nombor yang disekat';

  @override
  String get unknownContact => 'Kenalan tidak dikenali';

  @override
  String get unblock => 'Nyahsekat';

  @override
  String get permissionNeeded => 'Kebenaran diperlukan';

  @override
  String get grantPhonePermission =>
      'Berikan kebenaran telefon untuk melihat sejarah panggilan anda.';

  @override
  String get grantContactsPermission =>
      'Berikan kebenaran kenalan untuk melihat buku alamat anda.';

  @override
  String get openSettings => 'Buka Tetapan';

  @override
  String get tryAgain => 'Cuba lagi';

  @override
  String get couldNotLoadContacts => 'Tidak dapat memuatkan kenalan';

  @override
  String get contactsLoadError =>
      'Kesilapan telah berlaku semasa membaca buku alamat anda.';

  @override
  String get noContactsFound => 'Tiada kenalan ditemui';

  @override
  String get contactsEmptySubtitle =>
      'Kenalan daripada peranti anda akan dipaparkan di sini.';

  @override
  String get searchContacts => 'Cari kenalan…';

  @override
  String get searchRecentCalls => 'Cari panggilan terbaharu';

  @override
  String get fromContacts => 'Daripada kenalan';

  @override
  String get recentsSearchSection => 'Carian terkini';

  @override
  String get recentsSearchShowContacts => 'Tunjukkan kenalan dalam carian';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Semasa mencari Terbaharu, tunjukkan juga orang yang sepadan daripada buku alamat anda di bawah hasil sejarah panggilan.';

  @override
  String get showMailSyncedContacts => 'Tunjukkan kenalan disegerakkan mel';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Sertakan orang yang ditambahkan daripada e-mel tanpa nombor telefon.';

  @override
  String get voiceSearch => 'Carian suara';

  @override
  String get createNewContact => 'Buat kenalan baharu';

  @override
  String callError(String error) {
    return 'Ralat panggilan: $error';
  }

  @override
  String get noRecentCalls => 'Tiada panggilan terbaru';

  @override
  String get callHistoryEmpty =>
      'Sejarah panggilan anda akan dipaparkan di sini.';

  @override
  String get loadMore => 'Muatkan lagi';

  @override
  String get frequentlyContactedHeader => 'Kerap dihubungi';

  @override
  String get recentHistory => 'Sejarah terkini';

  @override
  String get noFavouritesRecentsHint =>
      'Tiada kegemaran lagi. Bintangkan kenalan, tekan lama pada panggilan atau gunakan tab Kegemaran.';

  @override
  String get copyNumber => 'Salin nombor';

  @override
  String get editNumberBeforeCall => 'Edit nombor sebelum panggilan';

  @override
  String get removeFromFavourites => 'Alih keluar daripada kegemaran';

  @override
  String get addToFavourites => 'Tambahkan pada kegemaran';

  @override
  String get blockNumberQuestion => 'Nombor blok?';

  @override
  String blockNumberConfirm(String number) {
    return 'Anda tidak akan menerima panggilan atau teks daripada $number lagi.';
  }

  @override
  String get blocked => 'Disekat';

  @override
  String get couldNotBlock => 'Tidak dapat menyekat';

  @override
  String get contactNotOnDevice => 'Kenalan tidak disimpan pada peranti ini';

  @override
  String get unblocked => 'Disekat';

  @override
  String get numberCopied => 'Nombor disalin';

  @override
  String get showLess => 'Tunjukkan lebih sedikit';

  @override
  String get showAllTimes => 'Tunjukkan sepanjang masa';

  @override
  String mostRecent(String time) {
    return 'Terkini · $time';
  }

  @override
  String get videoCall => 'Panggilan video';

  @override
  String get couldNotPlaceVideoCall => 'Tidak dapat membuat panggilan video';

  @override
  String get message => 'Mesej';

  @override
  String get couldNotOpenMessaging => 'Tidak dapat membuka apl pemesejan';

  @override
  String get history => 'Sejarah';

  @override
  String get viewContact => 'Lihat kenalan';

  @override
  String get addToContact => 'Tambahkan pada kenalan';

  @override
  String get callTypeMissed => 'terlepas';

  @override
  String get callTypeRejected => 'ditolak';

  @override
  String get callTypeIncoming => 'masuk';

  @override
  String get callTypeOutgoing => 'Keluar';

  @override
  String get today => 'Hari ini';

  @override
  String get yesterday => 'Semalam';

  @override
  String get justNow => 'tadi';

  @override
  String minutesAgo(int count) {
    return '$count min yang lalu';
  }

  @override
  String hoursAgo(int count) {
    return '$count jam yang lalu';
  }

  @override
  String get filterAll => 'Semua';

  @override
  String get filterMissed => 'terlepas';

  @override
  String get filterContacts => 'Kenalan';

  @override
  String get filterNonContacts => 'Bukan kenalan';

  @override
  String get iconUpdated =>
      'Ikon dikemas kini. Skrin utama anda mungkin mengambil sedikit masa untuk dimuat semula.';

  @override
  String get iconSavedRelease =>
      'Pilihan disimpan. Kemas kini ikon skrin utama dalam binaan keluaran.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Tidak dapat menukar ikon: $error';
  }

  @override
  String get launcherClassicBlack => 'Klasik (hitam)';

  @override
  String get launcherLight => 'Cahaya';

  @override
  String get launcherNothingRed => 'Tiada yang merah';

  @override
  String get launcherNothingBlue => 'Nothing biru';

  @override
  String get launcherNothingGreen => 'Nothing hijau';

  @override
  String get launcherSolidGreen => 'Hijau padu';

  @override
  String get launcherSolidBlue => 'Biru padu';

  @override
  String get launcherDarkGrey => 'Kelabu gelap';

  @override
  String get launcherCream => 'krim';

  @override
  String get launcherRetroPhone => 'Telefon retro';

  @override
  String get launcherRetroPhoneLight => 'Telefon retro (cahaya)';

  @override
  String get voiceSearchUnavailable =>
      'Carian suara tidak tersedia pada peranti ini.';

  @override
  String voiceSearchFailed(String error) {
    return 'Carian suara gagal: $error';
  }

  @override
  String get customColor => 'Adat';

  @override
  String get selectColor => 'Pilih warna';

  @override
  String get reset => 'Tetapkan semula';

  @override
  String get simPickerTitle => 'Pilih SIM';

  @override
  String get simChooseForCall => 'Pilih SIM untuk panggilan ini';

  @override
  String get defaultSimAsk => 'Tanya setiap masa';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Butiran hubungan';

  @override
  String get call => 'Panggil';

  @override
  String get share => 'Kongsi';

  @override
  String get favourite => 'Kegemaran';

  @override
  String get unfavourite => 'Tidak digemari';

  @override
  String get blockContact => 'Sekat kenalan';

  @override
  String get unblockContact => 'Nyahsekat kenalan';

  @override
  String get deleteContact => 'Padam kenalan';

  @override
  String get phone => 'telefon';

  @override
  String get email => 'E-mel';

  @override
  String get ringtone => 'Nada dering';

  @override
  String get defaultRingtone => 'Lalai';

  @override
  String get simForContact => 'SIM untuk kenalan ini';

  @override
  String get callHistoryTitle => 'Sejarah panggilan';

  @override
  String get noCallsWithNumber => 'Tiada panggilan dengan nombor ini';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animasi Glyph';

  @override
  String get inCallGlyphAnimationStyle => 'Animasi Glyph dalam panggilan';

  @override
  String get recordsOff => 'Mati';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'SIM lalai';

  @override
  String get nothingPhoneOnly => 'Tiada Telefon sahaja';

  @override
  String get nothingPhoneOnlySubtitle => 'Ciri Glyph memerlukan Nothing Phone';

  @override
  String get custom => 'Adat';

  @override
  String presetColorHex(String hex) {
    return 'Pratetap · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Tersuai · $hex';
  }

  @override
  String get oneContact => '1 kenalan';

  @override
  String upToContacts(int count) {
    return 'Sehingga $count kenalan';
  }

  @override
  String get answerButtonTapSubtitle => 'Ketik butang untuk menjawab';

  @override
  String get filterCalls => 'Tapis panggilan';

  @override
  String get filterTooltip => 'Penapis';

  @override
  String get settingsTooltip => 'tetapan';

  @override
  String get filterAllSubtitle => 'Keseluruhan log panggilan';

  @override
  String get filterMissedSubtitle => 'Rindu dan ditolak';

  @override
  String get filterContactsSubtitle =>
      'Panggilan dipadankan dengan kenalan yang disimpan';

  @override
  String get filterNonContactsSubtitle => 'Nombor tiada dalam buku alamat anda';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Panggilan sedang berjalan: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM lalai untuk panggilan';

  @override
  String get blinkInterval => 'Selang kejap';

  @override
  String get close => 'tutup';

  @override
  String get frequentlyContactedInfoBody =>
      'Menunjukkan nombor telefon anda yang paling kerap dipanggil di bahagian atas tab Terbaharu, berdasarkan bilangan panggilan masuk, keluar, terlepas atau ditolak yang anda ada dengan setiap nombor dalam tempoh masa yang anda pilih.\n\nBilangan rekod: tetapkan kepada 0 untuk mematikan ini. Gunakan 1–20 untuk menunjukkan bahawa ramai kenalan teratas.\n\nTempoh masa hanya digunakan apabila sekurang-kurangnya satu kenalan ditunjukkan.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count lampu, ${ms}ms kelajuan';
  }

  @override
  String get deleteContactQuestion => 'Padam kenalan?';

  @override
  String get deleteContactBody =>
      'Kenalan ini akan dipadamkan secara kekal daripada peranti anda.';

  @override
  String get blockContactQuestion => 'Sekat kenalan?';

  @override
  String get unblockContactQuestion => 'Nyahsekat kenalan?';

  @override
  String get blockContactBody =>
      'Anda tidak lagi akan menerima panggilan atau teks daripada kenalan ini.';

  @override
  String get unblockContactBody =>
      'Anda akan mula menerima panggilan dan teks daripada kenalan ini.';

  @override
  String get contactBlocked => 'Kenalan disekat';

  @override
  String get contactUnblocked => 'Kenalan dinyahsekat';

  @override
  String get noPhoneNumbersToBlock => 'Tiada nombor telefon untuk disekat';

  @override
  String get simSameAsSystem => 'Sama seperti sistem';

  @override
  String get simSameAsSystemSubtitle => 'Ikut SIM Lalai dalam Tetapan';

  @override
  String get simAskEveryTimeForContact =>
      'Sentiasa tunjukkan pemilih SIM untuk kenalan ini';

  @override
  String get ringtoneSetForContact =>
      'Nada dering ditetapkan secara global untuk kenalan ini';

  @override
  String get ringtoneClearedForContact =>
      'Hubungi tetapan semula nada dering kepada lalai';

  @override
  String get ringtoneSilent => 'senyap';

  @override
  String failedPickRingtone(String error) {
    return 'Gagal memilih nada dering: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Gagal menetapkan nada dering: $error';
  }

  @override
  String genericError(String error) {
    return 'Ralat: $error';
  }

  @override
  String get noCallHistoryFound => 'Tiada sejarah panggilan ditemui';

  @override
  String get speedDialVoicemail => 'Dail cepat: Mel suara';

  @override
  String shareContactSubject(String name) {
    return 'Hubungi: $name';
  }

  @override
  String get contactInfo => 'Maklumat hubungan';

  @override
  String get dontAskAgainSim => 'Jangan tanya lagi';

  @override
  String get simDontAskAgainSubtitle =>
      'Gunakan SIM ini sebagai lalai (tukar dalam Tetapan)';

  @override
  String get addContact => 'Tambah kenalan';

  @override
  String get createContact => 'Buat kenalan';

  @override
  String get paste => 'Tampal';

  @override
  String get clear => 'Jelas';

  @override
  String get returnToCall => 'Kembali ke panggilan';

  @override
  String get numberOfRecordsTitle => 'Bilangan rekod';

  @override
  String get recordsPickerSubtitle =>
      'Berapa banyak entri yang kerap dihubungi untuk ditunjukkan (0 = off)';

  @override
  String get torchInfoTitle => 'Obor berkelip';

  @override
  String get torchInfoBody =>
      'Berkelip denyar kamera semasa panggilan masuk, keluar atau sedang berjalan. Bebas daripada lampu Glyph.';

  @override
  String get glyphMapTitle => 'Susun atur glyph';

  @override
  String get glyphMapBody =>
      'Tiada apa-apa zon LED Glyph Telefon 1. Animasi keluar dan dalam panggilan menggunakan saluran ini.';

  @override
  String get answerMethodTitle => 'Kaedah jawapan';

  @override
  String get glyphOutgoingCallStyleTitle => 'Gaya panggilan keluar';

  @override
  String get glyphInCallAnimationTitle => 'Animasi dalam panggilan Glyph';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Obor panggilan masuk';

  @override
  String get torchOutgoingTitle => 'Obor panggilan keluar';

  @override
  String get torchOngoingTitle => 'Obor panggilan berterusan';

  @override
  String get timePeriodTitle => 'Tempoh masa';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Padamkan panggilan ini daripada sejarah?';

  @override
  String get confirmDeleteAllCalls =>
      'Padamkan semua panggilan dengan nombor ini?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Hantar mesej';

  @override
  String get addToExistingContactAction => 'Tambahkan pada kenalan';

  @override
  String get mobileLabel => 'Mudah alih';

  @override
  String get callingSimForContactTitle => 'Memanggil SIM untuk kenalan ini';

  @override
  String get contactSettings => 'Tetapan kenalan';

  @override
  String get setCallingSim => 'Tetapkan SIM panggilan';

  @override
  String get contactRingtone => 'Nada dering kenalan';

  @override
  String get shareContact => 'Kongsi kenalan';

  @override
  String get blockNumbers => 'Sekat nombor';

  @override
  String get unblockNumbers => 'Nyahsekat nombor';

  @override
  String get connectedApps => 'Apl bersambung';

  @override
  String get simNotSet => 'Tidak ditetapkan';

  @override
  String get ringtoneDefault => 'Lalai';

  @override
  String get customRingtone => 'Adat';

  @override
  String get aboutSection => 'Tentang';

  @override
  String get aboutFeedbackSection => 'Perihal & maklum balas';

  @override
  String get aboutDescription =>
      'Tiada Pendail adalah sumber terbuka. Jika anda seorang pembangun, anda dialu-alukan untuk meneroka kod dan menyumbang.';

  @override
  String get aboutViewSource => 'Lihat di GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Tidak dapat membuka pautan';

  @override
  String get reviewSection => 'Semakan';

  @override
  String get reviewDescription =>
      'Menikmati Nothing Dialer? Penilaian anda di Google Play membantu orang lain mencari apl itu.';

  @override
  String get reviewRateOnPlay => 'Nilaikan di Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Membuka penyenaraian Gedung Play';

  @override
  String get reviewCouldNotOpen => 'Tidak dapat membuka Google Play';

  @override
  String get breathSpeed => 'Kelajuan Nafas';

  @override
  String get breathSpeedBlinkHint =>
      'Bawah = Berkelip, Tinggi = Nafas Perlahan';

  @override
  String get speedSliderHint =>
      'Rendah = Lebih Cepat, Lebih Tinggi = Lebih perlahan';

  @override
  String get swatchDefault => 'Lalai';

  @override
  String get customAccentColorPicker => 'Warna loghat tersuai';

  @override
  String get customLightBackgroundPicker => 'Latar belakang cahaya tersuai';

  @override
  String get customDarkBackgroundPicker => 'Latar belakang gelap tersuai';

  @override
  String get customCallBackgroundPicker => 'Latar belakang panggilan tersuai';

  @override
  String get ongoingCallStyleTitle => 'Gaya panggilan berterusan';

  @override
  String get glyphMapUnavailable => 'Peta glif tidak tersedia';

  @override
  String get animationDelayRange => 'Kelewatan Animasi (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Kelewatan Animasi (0.1s - 10s)';

  @override
  String get inCallMute => 'bisu';

  @override
  String get inCallKeypad => 'Papan kekunci';

  @override
  String get inCallSpeaker => 'Penceramah';

  @override
  String get inCallMore => 'Lagi';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'telefon';

  @override
  String get inCallAddCall => 'Tambah panggilan';

  @override
  String get inCallChangeSim => 'Tukar SIM';

  @override
  String get inCallDecline => 'Tolak';

  @override
  String get inCallAnswer => 'Jawab';

  @override
  String get inCallMessage => 'Mesej';

  @override
  String get inCallCalling => 'Memanggil…';

  @override
  String get inCallIncoming => 'Panggilan masuk';

  @override
  String get inCallSelectSim => 'Pilih SIM…';

  @override
  String get inCallSwitchingSim => 'Menukar SIM…';

  @override
  String get inCallCallEnded => 'Panggilan ditamatkan';

  @override
  String inCallCallingVia(String sim) {
    return 'Memanggil melalui $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Memanggil melalui <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Pilih SIM untuk panggilan ini';

  @override
  String get inCallDragAnswerDecline =>
      'Seret ke kanan untuk menjawab · Seret ke kiri untuk menolak';

  @override
  String inCallMobileNumber(String number) {
    return 'Mudah Alih $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Semasa)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Hubungi melalui <b>$sim</b> dari';
  }

  @override
  String get inCallCallFrom => 'Panggilan daripada';

  @override
  String get inCallUnknown => 'Tidak diketahui';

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
  String get selectContactRingtone => 'Pilih nada dering kenalan';

  @override
  String get speakToSearchPrompt => 'Bercakap untuk mencari';

  @override
  String get phonePermissionRequired => 'Kebenaran telefon diperlukan';

  @override
  String callFailed(String error) {
    return 'Panggilan gagal: $error';
  }

  @override
  String get callPermissionDenied => 'Kebenaran panggilan ditolak';

  @override
  String get alreadyDefaultDialer => 'Sudah ditetapkan sebagai pendail lalai';

  @override
  String get resetCustomization => 'Tetapkan semula penyesuaian';

  @override
  String get resetCustomizationSubtitle =>
      'Pulihkan tetapan yang dipilih kepada lalai';

  @override
  String get resetCustomizationInfoTitle => 'Perkara yang ditetapkan semula';

  @override
  String get resetCustomizationInfoBody =>
      'Ini kembali kepada lalainya:\n\n• Bahasa (lalai peranti)\n• Tema, latar belakang, aksen dan warna latar belakang panggilan\n• Fon dan ikon apl\n• Warna dan gaya lencana SIM\n• Kaedah jawapan\n• Obor berkelip semasa panggilan\n• Panggilan Glyph dan animasi dalam panggilan\n• Tidak dikira dan lalai dalam tempoh masa\n•\ntidak dikira dan lalai. nombor disekat, carian terkini dan kegemaran.';

  @override
  String get resetCustomizationConfirmTitle => 'Tetapkan semula penyesuaian?';

  @override
  String get resetCustomizationConfirmBody =>
      'Tetapan yang dipilih akan kembali kepada lalainya. SIM lalai, nombor disekat, terbaharu dan kegemaran kekal seperti sedia ada.';

  @override
  String get resetCustomizationDone => 'Tetapan ditetapkan semula kepada lalai';

  @override
  String get defaultDialerTitle => 'TETAPKAN SEBAGAI\nLALAI';

  @override
  String get defaultDialerBody =>
      'Untuk menggunakan Nothing Dialer, ia mesti ditetapkan sebagai aplikasi telefon lalai anda. Ini membolehkan anda mengurus panggilan, melihat sejarah dan menggunakan animasi Glyph.';

  @override
  String get defaultDialerButton => 'TETAPKAN SEBAGAI LALAI';

  @override
  String get appIconPickerTitle => 'Ikon aplikasi';

  @override
  String get iconUpdatedApplied =>
      'Ikon dikemas kini. Skrin utama anda mungkin mengambil sedikit masa untuk disegarkan semula.';

  @override
  String get iconUpdatedSaved =>
      'Pilihan disimpan. Ikon skrin utama dikemas kini dalam binaan keluaran.';

  @override
  String get contactAvatarStyleNormal => 'Biasa';

  @override
  String get contactAvatarStyleNothing => 'Gaya Nothing';

  @override
  String contactsCount(int count) {
    return '$count kenalan';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count panggilan dalam tempoh dipilih';
  }

  @override
  String get notifChannelOngoingCalls => 'Panggilan sedang berlangsung';

  @override
  String get notifChannelIncomingCalls => 'Panggilan masuk';

  @override
  String get notifChannelMissedCalls => 'Panggilan terlepas';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Panggilan masuk daripada $number';
  }

  @override
  String get notifTapToReturn => 'Ketik untuk kembali ke panggilan';

  @override
  String get inCallUnmute => 'Nyahsenyap';

  @override
  String get inCallEnd => 'Tamatkan';

  @override
  String get missedCallSingle => 'Panggilan terlepas';

  @override
  String missedCallCount(int count) {
    return '$count panggilan terlepas';
  }

  @override
  String get missedCallBack => 'Panggil semula';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Berikan kebenaran telefon untuk memanggil semula';

  @override
  String get nativeCannotPlaceCall => 'Tidak dapat membuat panggilan';

  @override
  String get nativeCallFailedGeneric => 'Panggilan gagal';

  @override
  String get quickReplyInClass => 'Dalam kelas';

  @override
  String get quickReplyCallBack => 'Saya akan hubungi anda semula.';

  @override
  String get quickReplyCallLater => 'Saya akan hubungi anda nanti.';

  @override
  String get quickReplyInBus => 'Dalam bas';

  @override
  String get quickReplyWriteOwn => 'Tulis sendiri...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Tiada pengecam pertuturan dipasang pada peranti ini. Pasang aplikasi Google atau dayakan Device Speech Services.';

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
