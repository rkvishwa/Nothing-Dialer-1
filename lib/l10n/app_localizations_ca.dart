// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Marcador de res';

  @override
  String get settings => 'Configuració';

  @override
  String get settingsSearchHint => 'Configuració de cerca';

  @override
  String get settingsSearchNoResults => 'No s\'ha trobat cap configuració';

  @override
  String get general => 'General';

  @override
  String get appearanceSection => 'Aparença';

  @override
  String get inCallScreenSection => 'Pantalla de trucada';

  @override
  String get simAndCallsSection => 'SIM i trucades';

  @override
  String get callListsSection => 'Llistes de trucades';

  @override
  String get contactsAndRecentsSection => 'Contactes i recents';

  @override
  String get glyphCallingSection => 'Glif: trucada';

  @override
  String get glyphOngoingSection => 'Glif - durant la trucada';

  @override
  String get torchIncomingGroup => 'Entrant';

  @override
  String get torchOutgoingGroup => 'Sortint';

  @override
  String get torchDuringCallGroup => 'Durant la trucada';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Sistema per defecte';

  @override
  String get themeLight => 'Llum';

  @override
  String get themeDark => 'Fosc';

  @override
  String get themeFollowSystem => 'Seguiu la configuració del sistema';

  @override
  String get themeAlwaysLight => 'Feu servir sempre un tema lleuger';

  @override
  String get themeAlwaysDark => 'Feu servir sempre un tema fosc';

  @override
  String get language => 'Llengua';

  @override
  String get languageDeviceDefault => 'Dispositiu predeterminat';

  @override
  String get languagePickerTitle => 'Llengua';

  @override
  String get languageSearchHint => 'Cerca idiomes';

  @override
  String get font => 'Font';

  @override
  String get fontSystem => 'Sistema predeterminat';

  @override
  String get fontNdot => 'Res (NDot)';

  @override
  String get fontSerif => 'Robot Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Algunes tipografies no inclouen tots els sistemes d\'escriptura. Baixeu aquest paquet perquè tots els idiomes es mostrin correctament.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Aquestes tipografies ja estan baixades en aquest dispositiu.';

  @override
  String get fontNotoDownload => 'Tipografies multilingües';

  @override
  String get fontNotoDownloading => 'S\'està baixant…';

  @override
  String get fontNotoReady => 'Baixat';

  @override
  String get fontNotoDownloadFailed =>
      'La baixada de la font ha fallat. Comprova la teva connexió i torna-ho a provar.';

  @override
  String get fontNotoUseAfterDownload =>
      'Baixeu tipografies multilingües per a compatibilitat total d\'idiomes';

  @override
  String get fontPickerTitle => 'Font';

  @override
  String get fontPreviewSample => 'Marcador de res';

  @override
  String get fontAppWide => 'Tipus de lletra de l\'aplicació';

  @override
  String get fontApplyTo => 'Aplicar a';

  @override
  String get fontApplyEntireApp => 'Tota l\'aplicació';

  @override
  String get fontApplyEntireAppSubtitle =>
      'El mateix tipus de lletra a tot arreu, incloses les trucades';

  @override
  String get fontApplyTitlesOnly => 'Títols i capçaleres';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Només els títols grans i les capçaleres de seccions';

  @override
  String get fontApplyCustomize => 'Personalitza';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Trieu el tipus de lletra per pantalla i tipus de text';

  @override
  String get fontCustomizeSection => 'Personalitza per pantalla';

  @override
  String get fontCustomizeScreenHint =>
      'Trieu un tipus de lletra per a cada estil de text. Els estils sense canvis fan servir el tipus de lletra de l\'aplicació anterior.';

  @override
  String get fontResetScreen => 'Restableix';

  @override
  String get fontUsesAppDefault =>
      'Igual que el tipus de lletra de l\'aplicació';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count estils personalitzats';
  }

  @override
  String get fontCustomizeGroupCalls => 'Trucades i persones';

  @override
  String get fontCustomizeGroupDialer => 'Marcador';

  @override
  String get fontCustomizeGroupApp => 'Aplicació i sistema';

  @override
  String get fontCustomizeEditScreens => 'Editeu tipus de lletra per pantalla';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Toqueu una pantalla i, a continuació, ajusteu els estils de text';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Pantalles $count personalitzades';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Tipus de lletra per a $role';
  }

  @override
  String get fontChipSystem => 'Sistema';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Títol de la pàgina';

  @override
  String get fontRoleSectionHeader => 'Capçalera de la secció';

  @override
  String get fontRolePrimary => 'Text primari';

  @override
  String get fontRoleSecondary => 'Text secundari';

  @override
  String get fontRoleButton => 'Botons';

  @override
  String get fontRoleDialKey => 'Tecles del teclat';

  @override
  String get fontSurfaceRecents => 'Recents';

  @override
  String get fontSurfaceContacts => 'Contactes';

  @override
  String get fontSurfaceSettings => 'Configuració';

  @override
  String get fontSurfaceDialpad => 'Teclat de marcatge';

  @override
  String get fontSurfaceShell => 'Navegació';

  @override
  String get fontSurfaceDefaultDialer => 'Indicador de marcatge predeterminat';

  @override
  String get fontSurfaceFavourites => 'Preferits';

  @override
  String get fontSurfaceBlocked => 'Números bloquejats';

  @override
  String get fontSurfaceContactDetail => 'Detall de contacte';

  @override
  String get fontSurfaceCallHistory => 'Historial de trucades';

  @override
  String get fontSurfaceSheets => 'Llençols i recol·lectors';

  @override
  String get fontSurfaceInCall => 'Pantalla de trucada';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - aplicació sencera';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font: només títols';
  }

  @override
  String get fontSubtitleCustomize => 'Personalitzat per pantalla';

  @override
  String get fontTextSizeSection => 'Mida del text';

  @override
  String get fontTextSizeTitle => 'Títols';

  @override
  String get fontTextSizeSubtitle => 'Subtítols';

  @override
  String get fontTextSizeContent => 'Text corporal';

  @override
  String get fontTextSizeHint =>
      'La mida actual es troba al mig. Fes-ho més petit o més gran segons sigui necessari.';

  @override
  String get fontTextSizeDefault => 'Per defecte';

  @override
  String get fontTextSizeCustom => 'Mides personalitzades';

  @override
  String get fontTextSizeReset => 'Restableix els valors predeterminats';

  @override
  String get fontTextSizePreviewLabel => 'Vista prèvia';

  @override
  String get background => 'Fons';

  @override
  String get accent => 'Accent';

  @override
  String get lightBackground => 'Fons clar';

  @override
  String get lightAccent => 'Accent lleuger';

  @override
  String get darkBackground => 'Fons fosc';

  @override
  String get darkAccent => 'Accent fosc';

  @override
  String get callBackground => 'Fons de la trucada';

  @override
  String get contactPhotos => 'Fotos de contacte';

  @override
  String get contactPhotoDisplayMode => 'Mode de visualització';

  @override
  String get contactPhotoModeOff => 'Apagat';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Mostra només les inicials, no hi ha fotos de contacte';

  @override
  String get contactPhotoModeAvatar => 'Avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Mostra fotos retallades a una forma a llistes i trucades';

  @override
  String get contactPhotoModeFullscreen => 'Pantalla completa';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Utilitzeu la foto de contacte com a fons a les pantalles de detalls i de trucades';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Posició del fons';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Pantalla completa';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'La foto omple tota la pantalla darrere del contingut';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Zona superior';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto a la meitat superior, menys zoom, es veu més la cara';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Centre';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Foto centrada verticalment a la pantalla';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Zona inferior';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto a la meitat inferior de la pantalla';

  @override
  String get contactAvatarShape => 'Forma d\'avatar';

  @override
  String get contactAvatarShapeSubtitle =>
      'Forma que s\'utilitza per als avatars als contactes, als preferits i a la pantalla de trucades';

  @override
  String get contactAvatarShapeCircle => 'Cercle';

  @override
  String get contactAvatarShapeRoundedSquare => 'Quadrat arrodonit';

  @override
  String get contactAvatarShapeSquircle => 'Esquirol';

  @override
  String get contactAvatarShapeDiamond => 'Diamant';

  @override
  String get contactAvatarShapeHexagon => 'Hexàgon';

  @override
  String get contactAvatarShapeOctagon => 'Octògon';

  @override
  String get contactAvatarShapeStar => 'Estrella';

  @override
  String get contactAvatarShapeShield => 'Escut';

  @override
  String get contactAvatarShapePentagon => 'Pentàgon';

  @override
  String get recentsContactPhotosSection => 'Recents';

  @override
  String get recentsShowContactPhotos => 'Mostra les fotos a Recents';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Mostra les fotos dels contactes a la pantalla Recents. Desactivat per defecte.';

  @override
  String get recentsAvatarShape => 'Forma d\'avatar recents';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma utilitzada per als avatars només a la pantalla Recents';

  @override
  String get contactAvatarSize => 'Mida de l\'avatar del contacte';

  @override
  String get contactAvatarSizeSubtitle =>
      'Mida dels avatars als contactes, als favorits i a les dades dels contactes';

  @override
  String get recentsAvatarSize => 'Mida dels avatars dels elements recents';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Mida dels avatars a la llista de Recents';

  @override
  String get openDialpadOnLaunch =>
      'Obre el teclat numèric en iniciar l\'aplicació';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Mostra el teclat numèric quan obris l\'aplicació';

  @override
  String get dialpadDeleteButton => 'Botó d\'esborrar';

  @override
  String get dialpadDeleteColorDefault => 'Color del tema';

  @override
  String get dialpadDeleteSize => 'Mida';

  @override
  String get customDialpadDeletePicker => 'Color del botó d\'esborrar';

  @override
  String get contactPhotoPreviewContacts => 'Contactes';

  @override
  String get contactPhotoPreviewRecents => 'Recents';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotos mostrades a contactes i recents';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotos només als contactes - Recents mostra inicials';

  @override
  String get contactPhotoPickFromGallery => 'Trieu de la galeria';

  @override
  String get contactPhotoRemove => 'Elimina la foto';

  @override
  String get contactPhotoUpdated => 'Foto de contacte actualitzada';

  @override
  String get contactPhotoRemoved => 'S\'ha eliminat la foto del contacte';

  @override
  String get contactPhotoPickError =>
      'No s\'ha pogut actualitzar la foto de contacte';

  @override
  String get contactPhotoCropTitle => 'Retalla la foto';

  @override
  String get contactPhotoCropDone => 'Fet';

  @override
  String get contactPhotoCropCancel => 'Cancel·la';

  @override
  String get appIcon => 'Icona de l\'aplicació';

  @override
  String get answerMethod => 'Mètode de resposta';

  @override
  String get answerSlide => 'Feu lliscar per respondre';

  @override
  String get answerSlideSubtitle =>
      'Fes lliscar el dit cap a l\'esquerra/dreta a la barra, com ara Google Phone';

  @override
  String get answerButton => 'Toc de botó';

  @override
  String get answerButtonSubtitle =>
      'Toqueu els botons de resposta o de rebutjar';

  @override
  String get answerHuawei => 'Estil Huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Arrossegueu el cercle al telèfon verd per respondre';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei: arrossegueu a verd/vermell';

  @override
  String get answerWithVolumeKey => 'Tecla per respondre';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Les tecles de volum responen una trucada entrant';

  @override
  String get endCallWithPowerKey => 'Tecla per finalitzar';

  @override
  String get endCallWithPowerKeySubtitle =>
      'El botó d\'engegada rebutja una trucada entrant o finalitza la trucada actual';

  @override
  String get calling => 'Trucant';

  @override
  String get callDisplay => 'Visualització de trucades';

  @override
  String get callDisplaySubtitleDefault => 'Mostra nom i número';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nom només a l\'entrada';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nom només a la sortida';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Nom només durant la trucada';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM amagada a l\'entrada';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM amagada a la sortida';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'SIM oculta durant la trucada';

  @override
  String get incomingUi => 'Trucada entrant';

  @override
  String get incomingUiSubtitleDefault =>
      'Pantalla completa amb el telèfon bloquejat i desbloquejat';

  @override
  String get incomingUiSheetTitle => 'Trucada entrant';

  @override
  String get incomingUiWhenLocked => 'Quan el telèfon està bloquejat';

  @override
  String get incomingUiWhenUnlocked =>
      'A la pantalla d\'inici o en altres aplicacions';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Mentre sou dins de Nothing Dialer, les trucades entrants utilitzen una targeta integrada. La finestra emergent del sistema s\'utilitza a la pantalla d\'inici o en altres aplicacions.';

  @override
  String get incomingUiStyleFullscreen => 'Pantalla completa';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Respon sobre la pantalla de bloqueig o l\'aplicació actual';

  @override
  String get incomingUiStylePopup => 'Finestra emergent';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Targeta superior amb botons per respondre i rebutjar';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Pantalla completa a la pantalla de bloqueig';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android ha de permetre notificacions en pantalla completa per a Nothing Dialer o les trucades no cobriran la pantalla de bloqueig.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Permet a Configuració';

  @override
  String get callDisplaySheetTitle => 'Visualització de trucades';

  @override
  String get callDisplayHideNumberSection => 'Amaga el número';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Només per a contactes desats. Els números desconeguts encara mostren el número.';

  @override
  String get callDisplayHideSimSection => 'Amaga la SIM de trucada';

  @override
  String get callDisplayHideNumberIncoming => 'Trucades entrants';

  @override
  String get callDisplayHideNumberOutgoing => 'Trucades sortints';

  @override
  String get callDisplayHideNumberInCall => 'Durant la trucada';

  @override
  String get callDisplayHideSimIncoming => 'Trucades entrants';

  @override
  String get callDisplayHideSimOutgoing => 'Trucades sortints';

  @override
  String get callDisplayHideSimInCall => 'Durant la trucada';

  @override
  String get defaultSim => 'SIM per defecte';

  @override
  String get simIconColor => 'Colors de la icona SIM';

  @override
  String simIconColorFor(String label) {
    return 'Color de la icona $label';
  }

  @override
  String get simIconColorSubtitle => 'Insígnia a l\'historial de trucades';

  @override
  String get simIconColorDefault => 'Tema predeterminat';

  @override
  String get simIconStyleOutline => 'Esquema';

  @override
  String get simIconStyleFill => 'Omplir';

  @override
  String get simIconStyleSection => 'Estil';

  @override
  String get simIconBadgeColor => 'Color';

  @override
  String get customSimIconColorPicker => 'Color de la icona SIM personalitzada';

  @override
  String get askEveryTime => 'Preguntar cada cop';

  @override
  String get askEveryTimeSubtitle =>
      'Mostra el selector de SIM abans de cada trucada';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'No s\'han trobat targetes SIM';

  @override
  String couldNotLoadSims(String error) {
    return 'No s\'han pogut carregar les SIM: $error';
  }

  @override
  String get allFavourites => 'Tots els favorits';

  @override
  String get allFavouritesSubtitle =>
      'Reordenar, eliminar i afegir dels contactes';

  @override
  String get blockedNumbers => 'Números bloquejats';

  @override
  String get blockedNumbersSubtitle => 'Veure i desbloquejar números';

  @override
  String get soundsAndVibration => 'Sons i vibracions';

  @override
  String get soundsAndVibrationSubtitle =>
      'To de trucada, vibració, tons del teclat de marcatge';

  @override
  String couldNotOpenSettings(String error) {
    return 'No s\'ha pogut obrir la configuració: $error';
  }

  @override
  String get frequentlyContacted => 'Contactat amb freqüència';

  @override
  String get numberOfRecords => 'Nombre de registres';

  @override
  String get timePeriod => 'Període de temps';

  @override
  String get periodLast24Hours => 'Últimes 24 hores';

  @override
  String get periodLast24HoursSubtitle => 'Trucades de l\'últim dia';

  @override
  String get periodLast7Days => 'Últims 7 dies';

  @override
  String get periodLast7DaysSubtitle => 'Trucades de la setmana passada';

  @override
  String get periodLast30Days => 'Últims 30 dies';

  @override
  String get periodLast30DaysSubtitle => 'Trucades del mes passat';

  @override
  String get periodLast12Months => 'Últims 12 mesos';

  @override
  String get periodLast12MonthsSubtitle => 'Trucades de l\'any passat';

  @override
  String get periodAllTime => 'Tot el temps';

  @override
  String get periodAllTimeSubtitle => 'Historial de trucades sencer';

  @override
  String get frequentMaxOff => 'Apagat';

  @override
  String frequentMaxCount(int count) {
    return '$count contactes';
  }

  @override
  String get torchBlink => 'Parpelleig de la torxa';

  @override
  String get torchIncomingCall => 'Torxa de trucades entrants';

  @override
  String get torchOutgoingCall => 'Torxa de trucada sortint';

  @override
  String get torchOngoingCall => 'Torxa de trucada en curs';

  @override
  String get torchIncomingInterval => 'Interval de parpelleig entrant';

  @override
  String get torchOutgoingInterval => 'Interval de parpelleig de sortida';

  @override
  String get torchOngoingInterval => 'Interval de parpelleig en curs';

  @override
  String get torchOff => 'Apagat';

  @override
  String get torchOffIncomingSubtitle => 'Sense torxa mentre sona';

  @override
  String get torchOffOutgoingSubtitle => 'Sense llanterna mentre marca';

  @override
  String get torchOffOngoingSubtitle =>
      'No hi ha llanterna durant la trucada activa';

  @override
  String get torchFixedInterval => 'Interval fix';

  @override
  String get torchFixedIntervalSubtitle => 'Parpellejar a una velocitat fixada';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds parpellejar';
  }

  @override
  String get flashlightUnavailable =>
      'La llanterna no està disponible en aquest dispositiu';

  @override
  String get glyphLights => 'Llums de glifo';

  @override
  String get glyphCallingAnimation => 'Animació de trucades de glif';

  @override
  String get glyphOngoingAnimation => 'Animació de trucades en curs de glif';

  @override
  String get glyphNone => 'Cap';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Desactiveu els llums de glifo per a les trucades sortints';

  @override
  String get glyphNoneInCallSubtitle =>
      'Desactiveu les llums glifs mentre esteu activament en trucada';

  @override
  String get glyphBreathProgress => 'Respiració i progrés';

  @override
  String get glyphBreathProgressSubtitle =>
      'Les llums respiren mentre la línia s\'omple durant 65 segons';

  @override
  String get glyphAccumulate => 'Acumular';

  @override
  String get glyphAccumulateSubtitle => 'Animació acumulada en llums C1-C4';

  @override
  String get glyphSingle => 'Solter';

  @override
  String get glyphSingleSubtitle => 'Llum única que es mou per C1-C4';

  @override
  String get glyphBreath => 'Respira';

  @override
  String get glyphBreathSubtitle => 'Trieu llums i velocitat';

  @override
  String get glyphSteady => 'Estable';

  @override
  String get glyphSteadySubtitle =>
      'Els llums seleccionats es mantenen encesos';

  @override
  String get breathSettings => 'Configuració de la respiració';

  @override
  String get activeLights => 'Llums actives';

  @override
  String lightsCount(int count) {
    return '$count llums';
  }

  @override
  String get speedSettings => 'Configuració de velocitat';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms de retard';
  }

  @override
  String get durationAndSpeed => 'Durada i velocitat';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s de durada, ${interval}ms d\'interval';
  }

  @override
  String get cancel => 'Cancel·la';

  @override
  String get done => 'Fet';

  @override
  String get save => 'Desa';

  @override
  String get block => 'Bloc';

  @override
  String get delete => 'Suprimeix';

  @override
  String get recents => 'Recents';

  @override
  String get contacts => 'Contactes';

  @override
  String get hideFavouritesOnRecents => 'Amaga els preferits a Recents';

  @override
  String get showFavouritesOnRecents => 'Mostra els preferits a Recents';

  @override
  String get ongoingCall => 'Trucada en curs';

  @override
  String get setAsDefaultTitle => 'SET COM\nPER Defecte';

  @override
  String get setAsDefaultBody =>
      'Per utilitzar Nothing Dialer, s\'ha de configurar com a aplicació de telèfon predeterminada. Això us permet gestionar les trucades, veure l\'historial i utilitzar animacions de Glyph.';

  @override
  String get setAsDefaultButton => 'ESTABLEIX COM A PREDETERMINAT';

  @override
  String get nothingDialerBrand => 'MARCADOR DE RES 1';

  @override
  String get favourites => 'Preferits';

  @override
  String get addFavourite => 'Afegeix preferit';

  @override
  String get favouritesDrawerHint =>
      'Utilitzeu el menú per afegir contactes. Toqueu fora del calaix o feu-lo lliscar per tancar-lo. Destaca un contacte a partir de les seves dades o mantén premut una trucada a Recents.';

  @override
  String get menu => 'Menú';

  @override
  String get noFavouritesYet =>
      'Encara no hi ha cap favorit.\nObriu el menú per afegir-ne un o destaca un contacte.';

  @override
  String get contactsPermissionNeeded => 'Cal permís de contactes';

  @override
  String get chooseContact => 'Trieu contacte';

  @override
  String get noPhone => 'Sense telèfon';

  @override
  String get pickNumber => 'Tria el número';

  @override
  String get contactHasNoPhone => 'Aquest contacte no té número de telèfon';

  @override
  String get blockNumber => 'Número de bloc';

  @override
  String get enterPhoneNumber => 'Introduïu el número de telèfon';

  @override
  String unblockedDisplay(String display) {
    return 'Desbloquejat $display';
  }

  @override
  String get couldNotUnblockNumber => 'No s\'ha pogut desbloquejar el número';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloquejat • $matched coincideixen';
  }

  @override
  String get contactsPermissionMissing =>
      'Falta el permís de contactes. Toca per arreglar.';

  @override
  String get noBlockedNumbers => 'No hi ha números bloquejats';

  @override
  String get unknownContact => 'Contacte desconegut';

  @override
  String get unblock => 'Desbloqueja';

  @override
  String get permissionNeeded => 'Cal permís';

  @override
  String get grantPhonePermission =>
      'Doneu permís al telèfon per veure el vostre historial de trucades.';

  @override
  String get grantContactsPermission =>
      'Doneu permís als contactes per veure la vostra llibreta d\'adreces.';

  @override
  String get openSettings => 'Obriu Configuració';

  @override
  String get tryAgain => 'Torna-ho a provar';

  @override
  String get couldNotLoadContacts => 'No s\'han pogut carregar els contactes';

  @override
  String get contactsLoadError =>
      'S\'ha produït un error llegint la teva llibreta d\'adreces.';

  @override
  String get noContactsFound => 'No s\'han trobat contactes';

  @override
  String get contactsEmptySubtitle =>
      'Els contactes del vostre dispositiu apareixeran aquí.';

  @override
  String get searchContacts => 'Cerca contactes...';

  @override
  String get searchRecentCalls => 'Cerca trucades recents';

  @override
  String get fromContacts => 'De contactes';

  @override
  String get recentsSearchSection => 'Recerca recent';

  @override
  String get recentsSearchShowContacts => 'Mostra els contactes a la cerca';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Mentre cerques Recents, també mostra les persones que coincideixen de la teva llibreta d\'adreces a sota dels resultats de l\'historial de trucades.';

  @override
  String get showMailSyncedContacts =>
      'Mostra contactes sincronitzats amb el correu';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Inclou persones afegides des del correu sense número de telèfon.';

  @override
  String get voiceSearch => 'Cerca per veu';

  @override
  String get createNewContact => 'Crea un contacte nou';

  @override
  String callError(String error) {
    return 'Error de trucada: $error';
  }

  @override
  String get noRecentCalls => 'No hi ha trucades recents';

  @override
  String get callHistoryEmpty =>
      'El vostre historial de trucades apareixerà aquí.';

  @override
  String get loadMore => 'Carregueu més';

  @override
  String get frequentlyContactedHeader => 'Contacta amb freqüència';

  @override
  String get recentHistory => 'Història recent';

  @override
  String get noFavouritesRecentsHint =>
      'Encara no hi ha cap favorit. Destaca un contacte, mantén premut una trucada o utilitza la pestanya Preferits.';

  @override
  String get copyNumber => 'Número de còpia';

  @override
  String get editNumberBeforeCall => 'Edita el número abans de trucar';

  @override
  String get removeFromFavourites => 'Elimina dels preferits';

  @override
  String get addToFavourites => 'Afegeix als preferits';

  @override
  String get blockNumberQuestion => 'Número de bloc?';

  @override
  String blockNumberConfirm(String number) {
    return 'Ja no rebràs trucades ni missatges de text des de $number.';
  }

  @override
  String get blocked => 'Bloquejat';

  @override
  String get couldNotBlock => 'No s\'ha pogut bloquejar';

  @override
  String get contactNotOnDevice =>
      'El contacte no s\'ha desat en aquest dispositiu';

  @override
  String get unblocked => 'Desbloquejat';

  @override
  String get numberCopied => 'Número copiat';

  @override
  String get showLess => 'Mostra menys';

  @override
  String get showAllTimes => 'Mostra totes les hores';

  @override
  String mostRecent(String time) {
    return 'Més recent · $time';
  }

  @override
  String get videoCall => 'Videotrucada';

  @override
  String get couldNotPlaceVideoCall => 'No s\'ha pogut fer una videotrucada';

  @override
  String get message => 'Missatge';

  @override
  String get couldNotOpenMessaging =>
      'No s\'ha pogut obrir l\'aplicació de missatgeria';

  @override
  String get history => 'Història';

  @override
  String get viewContact => 'Veure contacte';

  @override
  String get addToContact => 'Afegeix al contacte';

  @override
  String get callTypeMissed => 'Faltat';

  @override
  String get callTypeRejected => 'Rebutjat';

  @override
  String get callTypeIncoming => 'Entrant';

  @override
  String get callTypeOutgoing => 'Sortint';

  @override
  String get today => 'Avui';

  @override
  String get yesterday => 'Ahir';

  @override
  String get justNow => 'Just ara';

  @override
  String minutesAgo(int count) {
    return 'fa $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'fa $count h';
  }

  @override
  String get filterAll => 'Tots';

  @override
  String get filterMissed => 'Faltat';

  @override
  String get filterContacts => 'Contactes';

  @override
  String get filterNonContacts => 'No-contactes';

  @override
  String get iconUpdated =>
      'Icona actualitzada. La pantalla d\'inici pot trigar un moment a actualitzar-se.';

  @override
  String get iconSavedRelease =>
      'Elecció guardada. La icona de la pantalla d\'inici s\'actualitza a les versions.';

  @override
  String couldNotChangeIcon(String error) {
    return 'No s\'ha pogut canviar la icona: $error';
  }

  @override
  String get launcherClassicBlack => 'Clàssic (negre)';

  @override
  String get launcherLight => 'Llum';

  @override
  String get launcherNothingRed => 'Res de vermell';

  @override
  String get launcherNothingBlue => 'Nothing blau';

  @override
  String get launcherNothingGreen => 'Nothing verd';

  @override
  String get launcherSolidGreen => 'Verd sòlid';

  @override
  String get launcherSolidBlue => 'Blau sòlid';

  @override
  String get launcherDarkGrey => 'Gris fosc';

  @override
  String get launcherCream => 'Crema';

  @override
  String get launcherRetroPhone => 'Telèfon retro';

  @override
  String get launcherRetroPhoneLight => 'Telèfon retro (llum)';

  @override
  String get voiceSearchUnavailable =>
      'La cerca per veu no està disponible en aquest dispositiu.';

  @override
  String voiceSearchFailed(String error) {
    return 'La cerca per veu ha fallat: $error';
  }

  @override
  String get customColor => 'Personalitzat';

  @override
  String get selectColor => 'Seleccioneu el color';

  @override
  String get reset => 'Restableix';

  @override
  String get simPickerTitle => 'Trieu SIM';

  @override
  String get simChooseForCall => 'Trieu SIM per a aquesta trucada';

  @override
  String get defaultSimAsk => 'Preguntar cada cop';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Dades de contacte';

  @override
  String get call => 'Truca';

  @override
  String get share => 'Comparteix';

  @override
  String get favourite => 'Favorit';

  @override
  String get unfavourite => 'Desfavorit';

  @override
  String get blockContact => 'Bloqueja el contacte';

  @override
  String get unblockContact => 'Desbloqueja el contacte';

  @override
  String get deleteContact => 'Suprimeix el contacte';

  @override
  String get phone => 'Telèfon';

  @override
  String get email => 'Correu electrònic';

  @override
  String get ringtone => 'To de trucada';

  @override
  String get defaultRingtone => 'Per defecte';

  @override
  String get simForContact => 'SIM per a aquest contacte';

  @override
  String get callHistoryTitle => 'Historial de trucades';

  @override
  String get noCallsWithNumber => 'No hi ha trucades amb aquest número';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animació de glifos';

  @override
  String get inCallGlyphAnimationStyle =>
      'Animació de glifos durant la trucada';

  @override
  String get recordsOff => 'Apagat';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'SIM per defecte';

  @override
  String get nothingPhoneOnly => 'Res Només per telèfon';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Les funcions de Glyph requereixen un telèfon Nothing';

  @override
  String get custom => 'Personalitzat';

  @override
  String presetColorHex(String hex) {
    return 'Preestablert · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Personalitzat · $hex';
  }

  @override
  String get oneContact => '1 contacte';

  @override
  String upToContacts(int count) {
    return 'Fins a $count contactes';
  }

  @override
  String get answerButtonTapSubtitle => 'Toca el botó per respondre';

  @override
  String get filterCalls => 'Filtra les trucades';

  @override
  String get filterTooltip => 'Filtre';

  @override
  String get settingsTooltip => 'Configuració';

  @override
  String get filterAllSubtitle => 'Registre de trucades sencer';

  @override
  String get filterMissedSubtitle => 'Faltat i rebutjat';

  @override
  String get filterContactsSubtitle =>
      'Les trucades coincideixen amb un contacte desat';

  @override
  String get filterNonContactsSubtitle =>
      'Números que no es troben a la vostra llibreta d\'adreces';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Trucada en curs: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM predeterminada per a trucades';

  @override
  String get blinkInterval => 'Interval de parpelleig';

  @override
  String get close => 'Tancar';

  @override
  String get frequentlyContactedInfoBody =>
      'Mostra els vostres números de telèfon més trucats a la part superior de la pestanya Recents, en funció de quantes trucades entrants, sortints, perdudes o rebutjades heu tingut amb cada número en el període de temps que trieu.\n\nNombre de registres: establiu-lo a 0 per desactivar-ho. Utilitzeu 1–20 per mostrar tants contactes principals.\n\nEl període de temps només s\'aplica quan es mostra almenys un contacte.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count llums, ${ms}ms de velocitat';
  }

  @override
  String get deleteContactQuestion => 'Vols suprimir el contacte?';

  @override
  String get deleteContactBody =>
      'Aquest contacte se suprimirà permanentment del teu dispositiu.';

  @override
  String get blockContactQuestion => 'Bloquejar el contacte?';

  @override
  String get unblockContactQuestion => 'Vols desbloquejar el contacte?';

  @override
  String get blockContactBody =>
      'Ja no rebràs trucades ni missatges de text d\'aquest contacte.';

  @override
  String get unblockContactBody =>
      'Començaràs a rebre trucades i missatges de text d\'aquest contacte.';

  @override
  String get contactBlocked => 'Contacte bloquejat';

  @override
  String get contactUnblocked => 'Contacte desbloquejat';

  @override
  String get noPhoneNumbersToBlock =>
      'No hi ha números de telèfon per bloquejar';

  @override
  String get simSameAsSystem => 'Igual que el sistema';

  @override
  String get simSameAsSystemSubtitle =>
      'Segueix la SIM predeterminada a Configuració';

  @override
  String get simAskEveryTimeForContact =>
      'Mostra sempre el selector de SIM per a aquest contacte';

  @override
  String get ringtoneSetForContact =>
      'To de trucada establert globalment per a aquest contacte';

  @override
  String get ringtoneClearedForContact =>
      'El to de trucada del contacte es restableix al valor predeterminat';

  @override
  String get ringtoneSilent => 'En silenci';

  @override
  String failedPickRingtone(String error) {
    return 'No s\'ha pogut escollir el to de trucada: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'No s\'ha pogut establir el to de trucada: $error';
  }

  @override
  String genericError(String error) {
    return 'Error: $error';
  }

  @override
  String get noCallHistoryFound => 'No s\'ha trobat cap historial de trucades';

  @override
  String get speedDialVoicemail => 'Marcatge ràpid: bústia de veu';

  @override
  String shareContactSubject(String name) {
    return 'Contacte: $name';
  }

  @override
  String get contactInfo => 'Informació de contacte';

  @override
  String get dontAskAgainSim => 'No ho tornis a preguntar';

  @override
  String get simDontAskAgainSubtitle =>
      'Utilitzeu aquesta SIM per defecte (canvi a Configuració)';

  @override
  String get addContact => 'Afegeix un contacte';

  @override
  String get createContact => 'Crear contacte';

  @override
  String get paste => 'Enganxa';

  @override
  String get clear => 'Clar';

  @override
  String get returnToCall => 'Torna a trucar';

  @override
  String get numberOfRecordsTitle => 'Nombre de registres';

  @override
  String get recordsPickerSubtitle =>
      'Quantes entrades amb contactes freqüents per mostrar (0 = desactivada)';

  @override
  String get torchInfoTitle => 'Parpelleig de la torxa';

  @override
  String get torchInfoBody =>
      'Parpelleja el flaix de la càmera durant les trucades entrants, sortints o en curs. Independent de les llums Glyph.';

  @override
  String get glyphMapTitle => 'Disseny de glifs';

  @override
  String get glyphMapBody =>
      'Nothing Phone 1 Glyph zones LED. Les animacions de sortida i de trucada utilitzen aquests canals.';

  @override
  String get answerMethodTitle => 'Mètode de resposta';

  @override
  String get glyphOutgoingCallStyleTitle => 'Estil de trucada sortint';

  @override
  String get glyphInCallAnimationTitle => 'Animació de glif durant la trucada';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Torxa de trucades entrants';

  @override
  String get torchOutgoingTitle => 'Torxa de trucada sortint';

  @override
  String get torchOngoingTitle => 'Torxa de trucada en curs';

  @override
  String get timePeriodTitle => 'Període de temps';

  @override
  String get ok => 'D\'acord';

  @override
  String get confirmDeleteCall =>
      'Vols suprimir aquesta trucada de l\'historial?';

  @override
  String get confirmDeleteAllCalls =>
      'Vols suprimir totes les trucades amb aquest número?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Envia un missatge';

  @override
  String get addToExistingContactAction => 'Afegeix a un contacte';

  @override
  String get mobileLabel => 'Mòbil';

  @override
  String get callingSimForContactTitle =>
      'S\'està trucant a la SIM per a aquest contacte';

  @override
  String get contactSettings => 'Configuració de contacte';

  @override
  String get setCallingSim => 'Estableix la SIM de trucada';

  @override
  String get contactRingtone => 'To de trucada de contacte';

  @override
  String get shareContact => 'Comparteix el contacte';

  @override
  String get blockNumbers => 'Bloc de números';

  @override
  String get unblockNumbers => 'Desbloquejar números';

  @override
  String get connectedApps => 'Aplicacions connectades';

  @override
  String get simNotSet => 'No configurat';

  @override
  String get ringtoneDefault => 'Per defecte';

  @override
  String get customRingtone => 'Personalitzat';

  @override
  String get aboutSection => 'Sobre';

  @override
  String get aboutFeedbackSection => 'Sobre i comentaris';

  @override
  String get aboutDescription =>
      'Nothing Dialer és de codi obert. Si sou desenvolupador, podeu explorar el codi i contribuir.';

  @override
  String get aboutViewSource => 'Veure a GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'No s\'ha pogut obrir l\'enllaç';

  @override
  String get reviewSection => 'Revisió';

  @override
  String get reviewDescription =>
      'Gaudeix de Nothing Dialer? La teva puntuació a Google Play ajuda els altres a trobar l\'aplicació.';

  @override
  String get reviewRateOnPlay => 'Valora a Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Obre la fitxa de Play Store';

  @override
  String get reviewCouldNotOpen => 'No s\'ha pogut obrir Google Play';

  @override
  String get breathSpeed => 'Velocitat de la respiració';

  @override
  String get breathSpeedBlinkHint =>
      'Baix = parpelleig, més alt = respiració lenta';

  @override
  String get speedSliderHint => 'Baix = més ràpid, més alt = més lent';

  @override
  String get swatchDefault => 'Per defecte';

  @override
  String get customAccentColorPicker => 'Color d\'accent personalitzat';

  @override
  String get customLightBackgroundPicker => 'Fons clar personalitzat';

  @override
  String get customDarkBackgroundPicker => 'Fons fosc personalitzat';

  @override
  String get customCallBackgroundPicker => 'Fons de trucada personalitzat';

  @override
  String get ongoingCallStyleTitle => 'Estil de trucada en curs';

  @override
  String get glyphMapUnavailable => 'El mapa de glifs no està disponible';

  @override
  String get animationDelayRange => 'Retard de l\'animació (1s - 10s)';

  @override
  String get animationDelayRangeSingle =>
      'Retard de l\'animació (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Silenciar';

  @override
  String get inCallKeypad => 'Teclat';

  @override
  String get inCallSpeaker => 'Altaveu';

  @override
  String get inCallMore => 'Més';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telèfon';

  @override
  String get inCallAddCall => 'Afegeix una trucada';

  @override
  String get inCallChangeSim => 'Canvia SIM';

  @override
  String get inCallDecline => 'Declinar';

  @override
  String get inCallAnswer => 'Respon';

  @override
  String get inCallMessage => 'Missatge';

  @override
  String get inCallCalling => 'S\'està trucant…';

  @override
  String get inCallIncoming => 'Trucada entrant';

  @override
  String get inCallSelectSim => 'Seleccioneu SIM...';

  @override
  String get inCallSwitchingSim => 'S\'està canviant la SIM...';

  @override
  String get inCallCallEnded => 'La trucada ha finalitzat';

  @override
  String inCallCallingVia(String sim) {
    return 'Trucant per $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Trucant per <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Trieu SIM per a aquesta trucada';

  @override
  String get inCallDragAnswerDecline =>
      'Arrossegueu cap a la dreta per respondre · Arrossegueu cap a l\'esquerra per rebutjar';

  @override
  String inCallMobileNumber(String number) {
    return 'Mòbil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Actual)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Truqueu a través del <b>$sim</b> des de';
  }

  @override
  String get inCallCallFrom => 'Truca des de';

  @override
  String get inCallUnknown => 'Desconegut';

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
  String get selectContactRingtone =>
      'Seleccioneu el to de trucada de contacte';

  @override
  String get speakToSearchPrompt => 'Parla per buscar';

  @override
  String get phonePermissionRequired => 'Cal permís per telèfon';

  @override
  String callFailed(String error) {
    return 'La trucada ha fallat: $error';
  }

  @override
  String get callPermissionDenied => 'S\'ha denegat el permís de trucada';

  @override
  String get alreadyDefaultDialer =>
      'Ja està configurat com a marcador predeterminat';

  @override
  String get resetCustomization => 'Restableix la personalització';

  @override
  String get resetCustomizationSubtitle =>
      'Restaura la configuració seleccionada als valors predeterminats';

  @override
  String get resetCustomizationInfoTitle => 'El que es reinicia';

  @override
  String get resetCustomizationInfoBody =>
      'Aquests tornen als seus valors predeterminats:\n\n• Idioma (predeterminat del dispositiu)\n• Tema, fons, accent i colors de fons de la trucada\n• Tipus de lletra i icona de l\'aplicació\n• Colors i estils de la insígnia SIM\n• Mètode de resposta\n• Parpelleig de la torxa durant les trucades\n• Trucades i animacions de trucades glifs\n• Període de contacte predeterminat i sense canvis freqüents SIM, números bloquejats, cerca recent i preferits.';

  @override
  String get resetCustomizationConfirmTitle => 'Restableix la personalització?';

  @override
  String get resetCustomizationConfirmBody =>
      'La configuració seleccionada tornarà als valors predeterminats. La SIM predeterminada, els números bloquejats, els recents i els preferits es mantenen com estan.';

  @override
  String get resetCustomizationDone =>
      'La configuració es restableix als valors predeterminats';

  @override
  String get defaultDialerTitle => 'DEFINEIX PER\nDEFECTE';

  @override
  String get defaultDialerBody =>
      'Per fer servir Nothing Dialer, cal definir-lo com a aplicació de telèfon per defecte. Això us permet gestionar trucades, veure l\'historial i utilitzar animacions Glyph.';

  @override
  String get defaultDialerButton => 'DEFINEIX PER DEFECTE';

  @override
  String get appIconPickerTitle => 'Icona de l\'aplicació';

  @override
  String get iconUpdatedApplied =>
      'Icona actualitzada. La pantalla d\'inici pot trigar un moment a actualitzar-se.';

  @override
  String get iconUpdatedSaved =>
      'Selecció desada. La icona de la pantalla d\'inici s\'actualitza a les compilacions finals.';

  @override
  String get contactAvatarStyleNormal => 'Normal';

  @override
  String get contactAvatarStyleNothing => 'Estil Nothing';

  @override
  String contactsCount(int count) {
    return '$count contactes';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count trucades en el període seleccionat';
  }

  @override
  String get notifChannelOngoingCalls => 'Trucades en curs';

  @override
  String get notifChannelIncomingCalls => 'Trucades entrants';

  @override
  String get notifChannelMissedCalls => 'Trucades perdudes';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Trucada entrant de $number';
  }

  @override
  String get notifTapToReturn => 'Toca per tornar a la trucada';

  @override
  String get inCallUnmute => 'Reactiva el so';

  @override
  String get inCallEnd => 'Finalitza';

  @override
  String get missedCallSingle => 'Trucada perduda';

  @override
  String missedCallCount(int count) {
    return '$count trucades perdudes';
  }

  @override
  String get missedCallBack => 'Torna la trucada';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Concediu permís de telèfon per tornar la trucada';

  @override
  String get nativeCannotPlaceCall => 'No s\'ha pogut fer la trucada';

  @override
  String get nativeCallFailedGeneric => 'Error en la trucada';

  @override
  String get quickReplyInClass => 'A classe';

  @override
  String get quickReplyCallBack => 'Et torno la trucada.';

  @override
  String get quickReplyCallLater => 'Et truco més tard.';

  @override
  String get quickReplyInBus => 'A l\'autobús';

  @override
  String get quickReplyWriteOwn => 'Escriu el teu...';

  @override
  String get nativeNoSpeechRecognizer =>
      'No hi ha cap reconeixedor de veu instal·lat en aquest dispositiu. Instal·leu l\'aplicació Google o activeu Device Speech Services.';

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
