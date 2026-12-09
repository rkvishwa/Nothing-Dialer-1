// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Nada marcador';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsSearchHint => 'Configuración de búsqueda';

  @override
  String get settingsSearchNoResults => 'No se encontraron configuraciones';

  @override
  String get general => 'General';

  @override
  String get appearanceSection => 'Apariencia';

  @override
  String get inCallScreenSection => 'Pantalla de llamada';

  @override
  String get simAndCallsSection => 'SIM y llamadas';

  @override
  String get callListsSection => 'Listas de llamadas';

  @override
  String get contactsAndRecentsSection => 'Contactos y recientes';

  @override
  String get glyphCallingSection => 'Glifo - llamando';

  @override
  String get glyphOngoingSection => 'Glifo: durante la llamada';

  @override
  String get torchIncomingGroup => 'entrante';

  @override
  String get torchOutgoingGroup => 'saliente';

  @override
  String get torchDuringCallGroup => 'durante la llamada';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Predeterminado del sistema';

  @override
  String get themeLight => 'Luz';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeFollowSystem => 'Seguir la configuración del sistema';

  @override
  String get themeAlwaysLight => 'Utilice siempre un tema claro';

  @override
  String get themeAlwaysDark => 'Utilice siempre el tema oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get languageDeviceDefault => 'Predeterminado del dispositivo';

  @override
  String get languagePickerTitle => 'Idioma';

  @override
  String get languageSearchHint => 'Buscar idiomas';

  @override
  String get font => 'Fuente';

  @override
  String get fontSystem => 'Valor predeterminado del sistema';

  @override
  String get fontNdot => 'Nada (punto)';

  @override
  String get fontSerif => 'robot serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Algunas fuentes no incluyen todos los sistemas de escritura. Descarga este paquete para que todos los idiomas se muestren correctamente.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Estas fuentes ya están descargadas en este dispositivo.';

  @override
  String get fontNotoDownload => 'Fuentes multilingües';

  @override
  String get fontNotoDownloading => 'Descargando…';

  @override
  String get fontNotoReady => 'Descargado';

  @override
  String get fontNotoDownloadFailed =>
      'Error al descargar la fuente. Comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get fontNotoUseAfterDownload =>
      'Descarga fuentes multilingües para compatibilidad total de idiomas';

  @override
  String get fontPickerTitle => 'Fuente';

  @override
  String get fontPreviewSample => 'Nada marcador';

  @override
  String get fontAppWide => 'fuente de la aplicación';

  @override
  String get fontApplyTo => 'Referirse a';

  @override
  String get fontApplyEntireApp => 'Toda la aplicación';

  @override
  String get fontApplyEntireAppSubtitle =>
      'La misma fuente en todas partes, incluso durante las llamadas';

  @override
  String get fontApplyTitlesOnly => 'Títulos y encabezados';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Sólo títulos grandes y encabezados de sección';

  @override
  String get fontApplyCustomize => 'Personalizar';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Elija fuente por pantalla y tipo de texto';

  @override
  String get fontCustomizeSection => 'Personalizar por pantalla';

  @override
  String get fontCustomizeScreenHint =>
      'Elija una fuente para cada estilo de texto. Los estilos sin cambios usan la fuente de la aplicación arriba.';

  @override
  String get fontResetScreen => 'Reiniciar';

  @override
  String get fontUsesAppDefault => 'Igual que la fuente de la aplicación';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Estilos personalizados $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'llamadas y personas';

  @override
  String get fontCustomizeGroupDialer => 'marcador';

  @override
  String get fontCustomizeGroupApp => 'Aplicación y sistema';

  @override
  String get fontCustomizeEditScreens => 'Editar fuentes por pantalla';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Toca una pantalla y luego ajusta los estilos de texto';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Pantallas $count personalizadas';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fuente para $role';
  }

  @override
  String get fontChipSystem => 'Sistema';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serifa';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Título de la página';

  @override
  String get fontRoleSectionHeader => 'Encabezado de sección';

  @override
  String get fontRolePrimary => 'texto primario';

  @override
  String get fontRoleSecondary => 'Texto secundario';

  @override
  String get fontRoleButton => 'Botones';

  @override
  String get fontRoleDialKey => 'Teclas del teclado';

  @override
  String get fontSurfaceRecents => 'Recientes';

  @override
  String get fontSurfaceContacts => 'Contactos';

  @override
  String get fontSurfaceSettings => 'Ajustes';

  @override
  String get fontSurfaceDialpad => 'Teclado';

  @override
  String get fontSurfaceShell => 'Navegación';

  @override
  String get fontSurfaceDefaultDialer => 'Mensaje de marcador predeterminado';

  @override
  String get fontSurfaceFavourites => 'Favoritos';

  @override
  String get fontSurfaceBlocked => 'Números bloqueados';

  @override
  String get fontSurfaceContactDetail => 'Detalle de contacto';

  @override
  String get fontSurfaceCallHistory => 'Historial de llamadas';

  @override
  String get fontSurfaceSheets => 'Hojas y recolectores';

  @override
  String get fontSurfaceInCall => 'Pantalla de llamada';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - aplicación completa';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - solo títulos';
  }

  @override
  String get fontSubtitleCustomize => 'Personalizado por pantalla';

  @override
  String get fontTextSizeSection => 'Tamaño del texto';

  @override
  String get fontTextSizeTitle => 'Títulos';

  @override
  String get fontTextSizeSubtitle => 'Subtítulos';

  @override
  String get fontTextSizeContent => 'Texto del cuerpo';

  @override
  String get fontTextSizeHint =>
      'El tamaño actual está en el medio. Empuje hacia abajo o hacia arriba según sea necesario.';

  @override
  String get fontTextSizeDefault => 'Predeterminado';

  @override
  String get fontTextSizeCustom => 'Tamaños personalizados';

  @override
  String get fontTextSizeReset => 'Restablecer los valores predeterminados';

  @override
  String get fontTextSizePreviewLabel => 'Vista previa';

  @override
  String get background => 'Fondo';

  @override
  String get accent => 'Acento';

  @override
  String get lightBackground => 'fondo claro';

  @override
  String get lightAccent => 'Acento ligero';

  @override
  String get darkBackground => 'fondo oscuro';

  @override
  String get darkAccent => 'acento oscuro';

  @override
  String get callBackground => 'Fondo de llamada';

  @override
  String get contactPhotos => 'Fotos de contacto';

  @override
  String get contactPhotoDisplayMode => 'Modo de visualización';

  @override
  String get contactPhotoModeOff => 'Apagado';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Mostrar solo iniciales, no fotos de contacto';

  @override
  String get contactPhotoModeAvatar => 'avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Mostrar fotos recortadas a una forma en listas y llamadas';

  @override
  String get contactPhotoModeFullscreen => 'Pantalla completa';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Utilice la foto del contacto como fondo en las pantallas de detalles y de llamadas';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Posición del fondo';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Pantalla completa';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'La foto llena toda la pantalla detrás del contenido';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Zona superior';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto en la mitad superior, menos zoom, se ve más el rostro';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Centro';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Foto centrada verticalmente en la pantalla';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Zona inferior';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto en la mitad inferior de la pantalla';

  @override
  String get contactAvatarShape => 'forma de avatar';

  @override
  String get contactAvatarShapeSubtitle =>
      'Forma utilizada para avatares en contactos, favoritos y en la pantalla de llamadas.';

  @override
  String get contactAvatarShapeCircle => 'circulo';

  @override
  String get contactAvatarShapeRoundedSquare => 'cuadrado redondeado';

  @override
  String get contactAvatarShapeSquircle => 'ardilla';

  @override
  String get contactAvatarShapeDiamond => 'diamante';

  @override
  String get contactAvatarShapeHexagon => 'Hexágono';

  @override
  String get contactAvatarShapeOctagon => 'Octágono';

  @override
  String get contactAvatarShapeStar => 'estrella';

  @override
  String get contactAvatarShapeShield => 'Escudo';

  @override
  String get contactAvatarShapePentagon => 'Pentágono';

  @override
  String get recentsContactPhotosSection => 'Recientes';

  @override
  String get recentsShowContactPhotos => 'Mostrar fotos en Recientes';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Muestra fotos de contactos en la pantalla Recientes. Desactivado de forma predeterminada.';

  @override
  String get recentsAvatarShape => 'Forma de avatar reciente';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma utilizada solo para avatares en la pantalla Recientes';

  @override
  String get contactAvatarSize => 'Tamaño del avatar de los contactos';

  @override
  String get contactAvatarSizeSubtitle =>
      'Tamaño de los avatares en los contactos, los favoritos y los detalles de los contactos';

  @override
  String get recentsAvatarSize => 'Tamaño de los avatares en «Recientes»';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Tamaño de los avatares en la lista de Recientes';

  @override
  String get openDialpadOnLaunch => 'Abrir el teclado de marcación al iniciar';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Mostrar el teclado numérico al abrir la aplicación';

  @override
  String get dialpadDeleteButton => 'Botón de borrar';

  @override
  String get dialpadDeleteColorDefault => 'Color del tema';

  @override
  String get dialpadDeleteSize => 'Tamaño';

  @override
  String get customDialpadDeletePicker => 'Color del botón de borrar';

  @override
  String get contactPhotoPreviewContacts => 'Contactos';

  @override
  String get contactPhotoPreviewRecents => 'Recientes';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotos mostradas en contactos y Recientes';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotos solo en contactos: Recientes muestra las iniciales';

  @override
  String get contactPhotoPickFromGallery => 'Elige de la galería';

  @override
  String get contactPhotoRemove => 'Quitar foto';

  @override
  String get contactPhotoUpdated => 'Foto de contacto actualizada';

  @override
  String get contactPhotoRemoved => 'Foto de contacto eliminada';

  @override
  String get contactPhotoPickError =>
      'No se pudo actualizar la foto del contacto';

  @override
  String get contactPhotoCropTitle => 'Recortar foto';

  @override
  String get contactPhotoCropDone => 'hecho';

  @override
  String get contactPhotoCropCancel => 'Cancelar';

  @override
  String get appIcon => 'icono de la aplicación';

  @override
  String get answerMethod => 'Método de respuesta';

  @override
  String get answerSlide => 'Desliza para responder';

  @override
  String get answerSlideSubtitle =>
      'Desliza el dedo hacia la izquierda o hacia la derecha en la barra, como en Google Phone';

  @override
  String get answerButton => 'Toque de botón';

  @override
  String get answerButtonSubtitle =>
      'Toque los botones de responder o rechazar';

  @override
  String get answerHuawei => 'estilo huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Arrastra el círculo hasta el teléfono verde para contestar.';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei: arrastre a verde/rojo';

  @override
  String get answerWithVolumeKey => 'Tecla para responder';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Las teclas de volumen responden una llamada entrante';

  @override
  String get endCallWithPowerKey => 'Tecla para finalizar llamada';

  @override
  String get endCallWithPowerKeySubtitle =>
      'El botón de encendido rechaza una llamada entrante o finaliza la llamada actual';

  @override
  String get calling => 'Vocación';

  @override
  String get callDisplay => 'Visualización de llamadas';

  @override
  String get callDisplaySubtitleDefault => 'Mostrar nombre y número';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nombre solo en entrante';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nombre solo en salida';

  @override
  String get callDisplaySubtitleNameOnlyInCall =>
      'Nombre solo durante la llamada';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM oculta en llamadas entrantes';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM oculta en salida';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'SIM oculta durante la llamada';

  @override
  String get incomingUi => 'Llamada entrante';

  @override
  String get incomingUiSubtitleDefault =>
      'Pantalla completa con teléfono bloqueado y desbloqueado';

  @override
  String get incomingUiSheetTitle => 'Llamada entrante';

  @override
  String get incomingUiWhenLocked => 'Cuando el teléfono está bloqueado';

  @override
  String get incomingUiWhenUnlocked =>
      'En la pantalla de inicio o en otras aplicaciones';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Mientras estés dentro de Nothing Dialer, las llamadas entrantes usan una tarjeta en la aplicación. La ventana emergente del sistema se usa en la pantalla de inicio o en otras aplicaciones.';

  @override
  String get incomingUiStyleFullscreen => 'Pantalla completa';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Responder sobre la pantalla de bloqueo o la aplicación actual';

  @override
  String get incomingUiStylePopup => 'Ventana emergente';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Tarjeta superior con responder y rechazar';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Pantalla completa en bloqueo';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android debe permitir notificaciones en pantalla completa para Nothing Dialer o las llamadas no cubrirán la pantalla de bloqueo.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Permitir en Ajustes';

  @override
  String get callDisplaySheetTitle => 'Visualización de llamadas';

  @override
  String get callDisplayHideNumberSection => 'Ocultar número';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Solo para contactos guardados. Los números desconocidos todavía muestran el número.';

  @override
  String get callDisplayHideSimSection => 'Ocultar SIM de llamadas';

  @override
  String get callDisplayHideNumberIncoming => 'llamadas entrantes';

  @override
  String get callDisplayHideNumberOutgoing => 'llamadas salientes';

  @override
  String get callDisplayHideNumberInCall => 'durante la llamada';

  @override
  String get callDisplayHideSimIncoming => 'llamadas entrantes';

  @override
  String get callDisplayHideSimOutgoing => 'llamadas salientes';

  @override
  String get callDisplayHideSimInCall => 'durante la llamada';

  @override
  String get defaultSim => 'Tarjeta SIM predeterminada';

  @override
  String get simIconColor => 'Colores del icono SIM';

  @override
  String simIconColorFor(String label) {
    return 'Color del icono $label';
  }

  @override
  String get simIconColorSubtitle => 'Insignia en el historial de llamadas';

  @override
  String get simIconColorDefault => 'Tema predeterminado';

  @override
  String get simIconStyleOutline => 'esquema';

  @override
  String get simIconStyleFill => 'Rellenar';

  @override
  String get simIconStyleSection => 'Estilo';

  @override
  String get simIconBadgeColor => 'Color';

  @override
  String get customSimIconColorPicker => 'Color del icono de SIM personalizado';

  @override
  String get askEveryTime => 'pregunta cada vez';

  @override
  String get askEveryTimeSubtitle =>
      'Mostrar el selector de SIM antes de cada llamada';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'No se encontraron tarjetas SIM';

  @override
  String couldNotLoadSims(String error) {
    return 'No se pudieron cargar las tarjetas SIM: $error';
  }

  @override
  String get allFavourites => 'Todos los favoritos';

  @override
  String get allFavouritesSubtitle =>
      'Reordenar, eliminar y agregar de contactos';

  @override
  String get blockedNumbers => 'Números bloqueados';

  @override
  String get blockedNumbersSubtitle => 'Ver y desbloquear números';

  @override
  String get soundsAndVibration => 'Sonidos y vibraciones';

  @override
  String get soundsAndVibrationSubtitle =>
      'Tono de llamada, vibración, tonos del teclado de marcación';

  @override
  String couldNotOpenSettings(String error) {
    return 'No se pudo abrir la configuración: $error';
  }

  @override
  String get frequentlyContacted => 'Contactado con frecuencia';

  @override
  String get numberOfRecords => 'Número de registros';

  @override
  String get timePeriod => 'Periodo de tiempo';

  @override
  String get periodLast24Hours => 'Últimas 24 horas';

  @override
  String get periodLast24HoursSubtitle => 'Llamadas del dia pasado';

  @override
  String get periodLast7Days => 'últimos 7 días';

  @override
  String get periodLast7DaysSubtitle => 'Llamadas de la semana pasada';

  @override
  String get periodLast30Days => 'últimos 30 días';

  @override
  String get periodLast30DaysSubtitle => 'Llamadas del mes pasado';

  @override
  String get periodLast12Months => 'últimos 12 meses';

  @override
  String get periodLast12MonthsSubtitle => 'Llamadas del año pasado';

  @override
  String get periodAllTime => 'Todo el tiempo';

  @override
  String get periodAllTimeSubtitle => 'Todo el historial de llamadas';

  @override
  String get frequentMaxOff => 'Apagado';

  @override
  String frequentMaxCount(int count) {
    return '$count contactos';
  }

  @override
  String get torchBlink => 'Parpadeo de la antorcha';

  @override
  String get torchIncomingCall => 'Antorcha de llamada entrante';

  @override
  String get torchOutgoingCall => 'Antorcha de llamada saliente';

  @override
  String get torchOngoingCall => 'Antorcha de llamada en curso';

  @override
  String get torchIncomingInterval => 'Intervalo de parpadeo entrante';

  @override
  String get torchOutgoingInterval => 'Intervalo de parpadeo saliente';

  @override
  String get torchOngoingInterval => 'Intervalo de parpadeo continuo';

  @override
  String get torchOff => 'Apagado';

  @override
  String get torchOffIncomingSubtitle => 'Sin antorcha mientras suena';

  @override
  String get torchOffOutgoingSubtitle => 'Sin antorcha mientras se marca';

  @override
  String get torchOffOngoingSubtitle =>
      'Sin antorcha durante la llamada activa';

  @override
  String get torchFixedInterval => 'Intervalo fijo';

  @override
  String get torchFixedIntervalSubtitle =>
      'Parpadea a una velocidad determinada';

  @override
  String torchIntervalSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds parpadear';
  }

  @override
  String get flashlightUnavailable =>
      'Linterna no disponible en este dispositivo';

  @override
  String get glyphLights => 'Luces de glifos';

  @override
  String get glyphCallingAnimation => 'Animación de llamada de glifos';

  @override
  String get glyphOngoingAnimation => 'Animación de llamada en curso de glifo';

  @override
  String get glyphNone => 'Ninguno';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Desactivar las luces de glifo para llamadas salientes';

  @override
  String get glyphNoneInCallSubtitle =>
      'Desactiva las luces de Glyph mientras estás de guardia activamente';

  @override
  String get glyphBreathProgress => 'Aliento y progreso';

  @override
  String get glyphBreathProgressSubtitle =>
      'Las luces respiran mientras la fila se llena a más de 65 años';

  @override
  String get glyphAccumulate => 'Acumular';

  @override
  String get glyphAccumulateSubtitle =>
      'Animación acumulada en las luces C1-C4.';

  @override
  String get glyphSingle => 'Soltero';

  @override
  String get glyphSingleSubtitle => 'Una sola luz se mueve a través de C1-C4';

  @override
  String get glyphBreath => 'Aliento';

  @override
  String get glyphBreathSubtitle => 'Elige luces y velocidad';

  @override
  String get glyphSteady => 'Estable';

  @override
  String get glyphSteadySubtitle =>
      'Las luces seleccionadas permanecen encendidas';

  @override
  String get breathSettings => 'Configuración de respiración';

  @override
  String get activeLights => 'Luces activas';

  @override
  String lightsCount(int count) {
    return '$count luces';
  }

  @override
  String get speedSettings => 'Configuración de velocidad';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms de retraso';
  }

  @override
  String get durationAndSpeed => 'Duración y velocidad';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s de duración, ${interval}ms de intervalo';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get done => 'Listo';

  @override
  String get save => 'Ahorrar';

  @override
  String get block => 'Bloquear';

  @override
  String get delete => 'Borrar';

  @override
  String get recents => 'Recientes';

  @override
  String get contacts => 'Contactos';

  @override
  String get hideFavouritesOnRecents => 'Ocultar favoritos en Recientes';

  @override
  String get showFavouritesOnRecents => 'Mostrar favoritos en Recientes';

  @override
  String get ongoingCall => 'llamada en curso';

  @override
  String get setAsDefaultTitle => 'ESTABLECER COMO\nPREDETERMINADO';

  @override
  String get setAsDefaultBody =>
      'Para utilizar Nothing Dialer, debe configurarlo como su aplicación de teléfono predeterminada. Esto le permite administrar llamadas, ver el historial y usar animaciones de Glyph.';

  @override
  String get setAsDefaultButton => 'ESTABLECER POR DEFECTO';

  @override
  String get nothingDialerBrand => 'NADA MARCADOR 1';

  @override
  String get favourites => 'Favoritos';

  @override
  String get addFavourite => 'Agregar favorito';

  @override
  String get favouritesDrawerHint =>
      'Utilice el menú para agregar contactos. Toque fuera del cajón o deslícelo para cerrarlo. Destaca un contacto a partir de sus detalles o mantén presionada una llamada en Recientes.';

  @override
  String get menu => 'Menú';

  @override
  String get noFavouritesYet =>
      'Aún no hay favoritos.\nAbra el menú para agregar uno o destacar un contacto.';

  @override
  String get contactsPermissionNeeded => 'Se necesita permiso de contactos';

  @override
  String get chooseContact => 'Elige contacto';

  @override
  String get noPhone => 'sin telefono';

  @override
  String get pickNumber => 'elegir número';

  @override
  String get contactHasNoPhone => 'Este contacto no tiene número de teléfono';

  @override
  String get blockNumber => 'Número de bloque';

  @override
  String get enterPhoneNumber => 'Introduce el número de teléfono';

  @override
  String unblockedDisplay(String display) {
    return 'Desbloqueado $display';
  }

  @override
  String get couldNotUnblockNumber => 'No se pudo desbloquear el número';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloqueado • $matched emparejado';
  }

  @override
  String get contactsPermissionMissing =>
      'Falta el permiso de contactos. Toque para arreglarlo.';

  @override
  String get noBlockedNumbers => 'Sin números bloqueados';

  @override
  String get unknownContact => 'Contacto desconocido';

  @override
  String get unblock => 'Desatascar';

  @override
  String get permissionNeeded => 'Permiso necesario';

  @override
  String get grantPhonePermission =>
      'Otorgue permiso al teléfono para ver su historial de llamadas.';

  @override
  String get grantContactsPermission =>
      'Conceda permiso a los contactos para ver su libreta de direcciones.';

  @override
  String get openSettings => 'Abrir configuración';

  @override
  String get tryAgain => 'Intentar otra vez';

  @override
  String get couldNotLoadContacts => 'No se pudieron cargar los contactos';

  @override
  String get contactsLoadError =>
      'Algo salió mal al leer tu libreta de direcciones.';

  @override
  String get noContactsFound => 'No se encontraron contactos';

  @override
  String get contactsEmptySubtitle =>
      'Los contactos de su dispositivo aparecerán aquí.';

  @override
  String get searchContacts => 'Buscar contactos…';

  @override
  String get searchRecentCalls => 'Buscar llamadas recientes';

  @override
  String get fromContacts => 'De contactos';

  @override
  String get recentsSearchSection => 'Búsqueda reciente';

  @override
  String get recentsSearchShowContacts => 'Mostrar contactos en la búsqueda';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Mientras busca Recientes, también muestre personas coincidentes de su libreta de direcciones debajo de los resultados del historial de llamadas.';

  @override
  String get showMailSyncedContacts =>
      'Mostrar contactos sincronizados con el correo';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Incluir personas añadidas desde el correo electrónico sin número de teléfono.';

  @override
  String get voiceSearch => 'Búsqueda por voz';

  @override
  String get createNewContact => 'Crear nuevo contacto';

  @override
  String callError(String error) {
    return 'Error de llamada: $error';
  }

  @override
  String get noRecentCalls => 'No hay llamadas recientes';

  @override
  String get callHistoryEmpty => 'Su historial de llamadas aparecerá aquí.';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get frequentlyContactedHeader => 'Contactado frecuentemente';

  @override
  String get recentHistory => 'Historia reciente';

  @override
  String get noFavouritesRecentsHint =>
      'Aún no hay favoritos. Destaca un contacto, mantén presionada una llamada o usa la pestaña Favoritos.';

  @override
  String get copyNumber => 'Número de copia';

  @override
  String get editNumberBeforeCall => 'Editar número antes de llamar';

  @override
  String get removeFromFavourites => 'Quitar de favoritos';

  @override
  String get addToFavourites => 'Añadir a favoritos';

  @override
  String get blockNumberQuestion => '¿Número de bloque?';

  @override
  String blockNumberConfirm(String number) {
    return 'Ya no recibirás llamadas ni mensajes de texto de $number.';
  }

  @override
  String get blocked => 'Obstruido';

  @override
  String get couldNotBlock => 'No se pudo bloquear';

  @override
  String get contactNotOnDevice => 'Contacto no guardado en este dispositivo';

  @override
  String get unblocked => 'Desbloqueado';

  @override
  String get numberCopied => 'Número copiado';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get showAllTimes => 'Mostrar todos los horarios';

  @override
  String mostRecent(String time) {
    return 'Más reciente · $time';
  }

  @override
  String get videoCall => 'Videollamada';

  @override
  String get couldNotPlaceVideoCall => 'No se pudo realizar la videollamada';

  @override
  String get message => 'Mensaje';

  @override
  String get couldNotOpenMessaging =>
      'No se pudo abrir la aplicación de mensajería';

  @override
  String get history => 'Historia';

  @override
  String get viewContact => 'Ver contacto';

  @override
  String get addToContact => 'Añadir al contacto';

  @override
  String get callTypeMissed => 'Omitido';

  @override
  String get callTypeRejected => 'Rechazado';

  @override
  String get callTypeIncoming => 'Entrante';

  @override
  String get callTypeOutgoing => 'Extrovertido';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get justNow => 'Ahora mismo';

  @override
  String minutesAgo(int count) {
    return '$count hace minutos';
  }

  @override
  String hoursAgo(int count) {
    return '$count hace horas';
  }

  @override
  String get filterAll => 'Todo';

  @override
  String get filterMissed => 'Omitido';

  @override
  String get filterContacts => 'Contactos';

  @override
  String get filterNonContacts => 'No contactos';

  @override
  String get iconUpdated =>
      'Icono actualizado. Es posible que su pantalla de inicio tarde un momento en actualizarse.';

  @override
  String get iconSavedRelease =>
      'Elección guardada. El ícono de la pantalla de inicio se actualiza en las versiones de lanzamiento.';

  @override
  String couldNotChangeIcon(String error) {
    return 'No se pudo cambiar el ícono: $error';
  }

  @override
  String get launcherClassicBlack => 'Clásico (negro)';

  @override
  String get launcherLight => 'Luz';

  @override
  String get launcherNothingRed => 'nada rojo';

  @override
  String get launcherNothingBlue => 'Nothing azul';

  @override
  String get launcherNothingGreen => 'Nothing verde';

  @override
  String get launcherSolidGreen => 'Verde sólido';

  @override
  String get launcherSolidBlue => 'Azul sólido';

  @override
  String get launcherDarkGrey => 'Gris oscuro';

  @override
  String get launcherCream => 'Crema';

  @override
  String get launcherRetroPhone => 'teléfono retro';

  @override
  String get launcherRetroPhoneLight => 'Teléfono retro (luz)';

  @override
  String get voiceSearchUnavailable =>
      'La búsqueda por voz no está disponible en este dispositivo.';

  @override
  String voiceSearchFailed(String error) {
    return 'La búsqueda por voz falló: $error';
  }

  @override
  String get customColor => 'Costumbre';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get reset => 'Reiniciar';

  @override
  String get simPickerTitle => 'Elige SIM';

  @override
  String get simChooseForCall => 'Elija SIM para esta llamada';

  @override
  String get defaultSimAsk => 'pregunta cada vez';

  @override
  String defaultSimFixed(int slot) {
    return 'Tarjeta SIM $slot';
  }

  @override
  String get contactDetails => 'Detalles de contacto';

  @override
  String get call => 'Llamar';

  @override
  String get share => 'Compartir';

  @override
  String get favourite => 'Favorito';

  @override
  String get unfavourite => 'No favorito';

  @override
  String get blockContact => 'Bloquear contacto';

  @override
  String get unblockContact => 'Desbloquear contacto';

  @override
  String get deleteContact => 'Eliminar contacto';

  @override
  String get phone => 'Teléfono';

  @override
  String get email => 'Correo electrónico';

  @override
  String get ringtone => 'Tono de llamada';

  @override
  String get defaultRingtone => 'Por defecto';

  @override
  String get simForContact => 'SIM para este contacto';

  @override
  String get callHistoryTitle => 'Historial de llamadas';

  @override
  String get noCallsWithNumber => 'No hay llamadas con este número';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animación de glifos';

  @override
  String get inCallGlyphAnimationStyle => 'Animación de glifo de llamada';

  @override
  String get recordsOff => 'Apagado';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Tarjeta SIM predeterminada';

  @override
  String get nothingPhoneOnly => 'Nada solo teléfono';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Las funciones de Glyph requieren un Nothing Phone';

  @override
  String get custom => 'Personalizado';

  @override
  String presetColorHex(String hex) {
    return 'Preestablecido · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Personalizado · $hex';
  }

  @override
  String get oneContact => '1 contacto';

  @override
  String upToContacts(int count) {
    return 'Hasta $count contactos';
  }

  @override
  String get answerButtonTapSubtitle => 'Toque el botón para responder';

  @override
  String get filterCalls => 'Filtrar llamadas';

  @override
  String get filterTooltip => 'Filtrar';

  @override
  String get settingsTooltip => 'Ajustes';

  @override
  String get filterAllSubtitle => 'Registro de llamadas completo';

  @override
  String get filterMissedSubtitle => 'Perdido y rechazado';

  @override
  String get filterContactsSubtitle =>
      'Llamadas coincidentes con un contacto guardado';

  @override
  String get filterNonContactsSubtitle =>
      'Números que no están en tu libreta de direcciones';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Llamada en curso: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM predeterminada para llamadas';

  @override
  String get blinkInterval => 'Intervalo de parpadeo';

  @override
  String get close => 'Cerca';

  @override
  String get frequentlyContactedInfoBody =>
      'Muestra los números de teléfono más llamados en la parte superior de la pestaña Recientes, según la cantidad de llamadas entrantes, salientes, perdidas o rechazadas que tuvo con cada número en el período de tiempo que elija.\n\nNúmero de registros: configúrelo en 0 para desactivarlo. Utilice del 1 al 20 para mostrar cuántos contactos principales.\n\nEl período de tiempo se aplica solo cuando se muestra al menos un contacto.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count luces, ${ms}ms de velocidad';
  }

  @override
  String get deleteContactQuestion => '¿Eliminar contacto?';

  @override
  String get deleteContactBody =>
      'Este contacto se eliminará permanentemente de su dispositivo.';

  @override
  String get blockContactQuestion => '¿Bloquear contacto?';

  @override
  String get unblockContactQuestion => '¿Desbloquear contacto?';

  @override
  String get blockContactBody =>
      'Ya no recibirás llamadas ni mensajes de texto de este contacto.';

  @override
  String get unblockContactBody =>
      'Comenzarás a recibir llamadas y mensajes de texto de este contacto.';

  @override
  String get contactBlocked => 'Contacto bloqueado';

  @override
  String get contactUnblocked => 'Contacto desbloqueado';

  @override
  String get noPhoneNumbersToBlock =>
      'No hay números de teléfono para bloquear';

  @override
  String get simSameAsSystem => 'Igual que el sistema';

  @override
  String get simSameAsSystemSubtitle =>
      'Sigue la SIM predeterminada en la configuración';

  @override
  String get simAskEveryTimeForContact =>
      'Mostrar siempre el selector de SIM para este contacto';

  @override
  String get ringtoneSetForContact =>
      'Tono de llamada configurado globalmente para este contacto';

  @override
  String get ringtoneClearedForContact =>
      'Restablecer el tono de llamada de contacto a los valores predeterminados';

  @override
  String get ringtoneSilent => 'silencioso';

  @override
  String failedPickRingtone(String error) {
    return 'No se pudo elegir el tono de llamada: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'No se pudo configurar el tono de llamada: $error';
  }

  @override
  String genericError(String error) {
    return 'Error: $error';
  }

  @override
  String get noCallHistoryFound => 'No se encontró historial de llamadas';

  @override
  String get speedDialVoicemail => 'Marcación rápida: correo de voz';

  @override
  String shareContactSubject(String name) {
    return 'Contacto: $name';
  }

  @override
  String get contactInfo => 'Información de contacto';

  @override
  String get dontAskAgainSim => 'no vuelvas a preguntar';

  @override
  String get simDontAskAgainSubtitle =>
      'Utilice esta SIM como predeterminada (cambiar en Configuración)';

  @override
  String get addContact => 'Añadir contacto';

  @override
  String get createContact => 'Crear contacto';

  @override
  String get paste => 'Pasta';

  @override
  String get clear => 'Claro';

  @override
  String get returnToCall => 'volver a llamar';

  @override
  String get numberOfRecordsTitle => 'Número de registros';

  @override
  String get recordsPickerSubtitle =>
      'Cuántas entradas contactadas con frecuencia mostrar (0 = desactivado)';

  @override
  String get torchInfoTitle => 'Parpadeo de la antorcha';

  @override
  String get torchInfoBody =>
      'Hace parpadear el flash de la cámara durante llamadas entrantes, salientes o en curso. Independiente de las luces de glifo.';

  @override
  String get glyphMapTitle => 'Diseño de glifo';

  @override
  String get glyphMapBody =>
      'Nada Teléfono 1 Zonas LED de glifo. Las animaciones de llamadas salientes y entrantes utilizan estos canales.';

  @override
  String get answerMethodTitle => 'Método de respuesta';

  @override
  String get glyphOutgoingCallStyleTitle => 'Estilo de llamada saliente';

  @override
  String get glyphInCallAnimationTitle =>
      'Animación de glifo durante la llamada';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Antorcha de llamada entrante';

  @override
  String get torchOutgoingTitle => 'Antorcha de llamada saliente';

  @override
  String get torchOngoingTitle => 'Antorcha de llamada en curso';

  @override
  String get timePeriodTitle => 'Periodo de tiempo';

  @override
  String get ok => 'DE ACUERDO';

  @override
  String get confirmDeleteCall => '¿Eliminar esta llamada del historial?';

  @override
  String get confirmDeleteAllCalls =>
      '¿Eliminar todas las llamadas con este número?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'enviar un mensaje';

  @override
  String get addToExistingContactAction => 'Agregar a un contacto';

  @override
  String get mobileLabel => 'Móvil';

  @override
  String get callingSimForContactTitle => 'Llamando a SIM para este contacto';

  @override
  String get contactSettings => 'Configuración de contacto';

  @override
  String get setCallingSim => 'Configurar SIM de llamada';

  @override
  String get contactRingtone => 'Tono de llamada de contacto';

  @override
  String get shareContact => 'Compartir contacto';

  @override
  String get blockNumbers => 'Números de bloque';

  @override
  String get unblockNumbers => 'Desbloquear números';

  @override
  String get connectedApps => 'Aplicaciones conectadas';

  @override
  String get simNotSet => 'No establecido';

  @override
  String get ringtoneDefault => 'Por defecto';

  @override
  String get customRingtone => 'Costumbre';

  @override
  String get aboutSection => 'Acerca de';

  @override
  String get aboutFeedbackSection => 'Acerca de y comentarios';

  @override
  String get aboutDescription =>
      'Nothing Dialer es código abierto. Si eres desarrollador, puedes explorar el código y contribuir.';

  @override
  String get aboutViewSource => 'Ver en GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'No se pudo abrir el enlace';

  @override
  String get reviewSection => 'Valoración';

  @override
  String get reviewDescription =>
      '¿Te gusta Nothing Dialer? Tu valoración en Google Play ayuda a otros a encontrar la app.';

  @override
  String get reviewRateOnPlay => 'Valorar en Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Abre la ficha de Google Play';

  @override
  String get reviewCouldNotOpen => 'No se pudo abrir Google Play';

  @override
  String get breathSpeed => 'Velocidad de respiración';

  @override
  String get breathSpeedBlinkHint =>
      'Inferior = Parpadeo, Superior = Respiración lenta';

  @override
  String get speedSliderHint => 'Inferior = Más rápido, Superior = Más lento';

  @override
  String get swatchDefault => 'Por defecto';

  @override
  String get customAccentColorPicker => 'Color de acento personalizado';

  @override
  String get customLightBackgroundPicker => 'Fondo claro personalizado';

  @override
  String get customDarkBackgroundPicker => 'Fondo oscuro personalizado';

  @override
  String get customCallBackgroundPicker => 'Fondo de llamada personalizado';

  @override
  String get ongoingCallStyleTitle => 'Estilo de llamada en curso';

  @override
  String get glyphMapUnavailable => 'Mapa de glifos no disponible';

  @override
  String get animationDelayRange => 'Retraso de animación (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Retraso de animación (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Silencio';

  @override
  String get inCallKeypad => 'Teclado';

  @override
  String get inCallSpeaker => 'Altavoz';

  @override
  String get inCallMore => 'Más';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Teléfono';

  @override
  String get inCallAddCall => 'Añadir llamada';

  @override
  String get inCallChangeSim => 'Cambiar SIM';

  @override
  String get inCallDecline => 'Rechazar';

  @override
  String get inCallAnswer => 'Contestar';

  @override
  String get inCallMessage => 'Mensaje';

  @override
  String get inCallCalling => 'Llamando…';

  @override
  String get inCallIncoming => 'Llamada entrante';

  @override
  String get inCallSelectSim => 'Seleccionar SIM…';

  @override
  String get inCallSwitchingSim => 'Cambiando SIM…';

  @override
  String get inCallCallEnded => 'Llamada finalizada';

  @override
  String inCallCallingVia(String sim) {
    return 'Llamando con $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Llamando con <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Elegir SIM para esta llamada';

  @override
  String get inCallDragAnswerDecline =>
      'Desliza a la derecha para contestar · a la izquierda para rechazar';

  @override
  String inCallMobileNumber(String number) {
    return 'Móvil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label  (Actual)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Llamada con <b>$sim</b> desde';
  }

  @override
  String get inCallCallFrom => 'Llamada de';

  @override
  String get inCallUnknown => 'Desconocido';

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
  String get selectContactRingtone => 'Seleccionar tono del contacto';

  @override
  String get speakToSearchPrompt => 'Habla para buscar';

  @override
  String get phonePermissionRequired => 'Se requiere permiso de teléfono';

  @override
  String callFailed(String error) {
    return 'Llamada fallida: $error';
  }

  @override
  String get callPermissionDenied => 'Permiso de llamada denegado';

  @override
  String get alreadyDefaultDialer => 'Ya es la app de teléfono predeterminada';

  @override
  String get resetCustomization => 'Restablecer personalización';

  @override
  String get resetCustomizationSubtitle =>
      'Restaurar la configuración seleccionada a los valores predeterminados';

  @override
  String get resetCustomizationInfoTitle => '¿Qué se reinicia?';

  @override
  String get resetCustomizationInfoBody =>
      'Estos regresan a sus valores predeterminados:\n\n• Idioma (predeterminado del dispositivo)\n• Tema, fondo, acento y colores de fondo de llamadas\n• Fuentes e ícono de aplicación\n• Colores y estilos de la tarjeta SIM\n• Método de respuesta\n• Parpadeo de la antorcha durante las llamadas\n• Llamadas de glifos y animaciones durante las llamadas\n• Contactos frecuentes (recuento y período de tiempo)\n\nNo ha cambiado: SIM predeterminada, números bloqueados, búsqueda reciente y favoritos.';

  @override
  String get resetCustomizationConfirmTitle => '¿Restablecer personalización?';

  @override
  String get resetCustomizationConfirmBody =>
      'Las configuraciones seleccionadas volverán a sus valores predeterminados. La SIM predeterminada, los números bloqueados, los recientes y los favoritos permanecen como están.';

  @override
  String get resetCustomizationDone =>
      'Configuración restablecida a los valores predeterminados';

  @override
  String get defaultDialerTitle => 'ESTABLECER\nPOR DEFECTO';

  @override
  String get defaultDialerBody =>
      'Para usar Nothing Dialer, debe establecerse como tu aplicación de teléfono predeterminada. Esto te permite gestionar llamadas, ver el historial y usar animaciones Glyph.';

  @override
  String get defaultDialerButton => 'ESTABLECER POR DEFECTO';

  @override
  String get appIconPickerTitle => 'Icono de la aplicación';

  @override
  String get iconUpdatedApplied =>
      'Icono actualizado. Tu pantalla de inicio puede tardar un momento en actualizarse.';

  @override
  String get iconUpdatedSaved =>
      'Selección guardada. El icono de la pantalla de inicio se actualiza en compilaciones de lanzamiento.';

  @override
  String get contactAvatarStyleNormal => 'Normal';

  @override
  String get contactAvatarStyleNothing => 'Estilo Nothing';

  @override
  String contactsCount(int count) {
    return '$count contactos';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count llamadas en el periodo seleccionado';
  }

  @override
  String get notifChannelOngoingCalls => 'Llamadas en curso';

  @override
  String get notifChannelIncomingCalls => 'Llamadas entrantes';

  @override
  String get notifChannelMissedCalls => 'Llamadas perdidas';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Llamada entrante de $number';
  }

  @override
  String get notifTapToReturn => 'Toca para volver a la llamada';

  @override
  String get inCallUnmute => 'Reactivar sonido';

  @override
  String get inCallEnd => 'Finalizar';

  @override
  String get missedCallSingle => 'Llamada perdida';

  @override
  String missedCallCount(int count) {
    return '$count llamadas perdidas';
  }

  @override
  String get missedCallBack => 'Devolver llamada';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Concede permiso de teléfono para devolver la llamada';

  @override
  String get nativeCannotPlaceCall => 'No se puede realizar la llamada';

  @override
  String get nativeCallFailedGeneric => 'Error en la llamada';

  @override
  String get quickReplyInClass => 'En clase';

  @override
  String get quickReplyCallBack => 'Te devuelvo la llamada.';

  @override
  String get quickReplyCallLater => 'Te llamo más tarde.';

  @override
  String get quickReplyInBus => 'En el autobús';

  @override
  String get quickReplyWriteOwn => 'Escribe tu mensaje...';

  @override
  String get nativeNoSpeechRecognizer =>
      'No hay ningún reconocedor de voz instalado en este dispositivo. Instala la aplicación de Google o activa Device Speech Services.';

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

/// The translations for Spanish Castilian, as used in Latin America and the Caribbean (`es_419`).
class AppLocalizationsEs419 extends AppLocalizationsEs {
  AppLocalizationsEs419() : super('es_419');

  @override
  String get appTitle => 'Nada marcador';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsSearchHint => 'Configuración de búsqueda';

  @override
  String get settingsSearchNoResults => 'No se encontraron configuraciones';

  @override
  String get general => 'General';

  @override
  String get appearanceSection => 'Apariencia';

  @override
  String get inCallScreenSection => 'Pantalla de llamada';

  @override
  String get simAndCallsSection => 'SIM y llamadas';

  @override
  String get callListsSection => 'Listas de llamadas';

  @override
  String get contactsAndRecentsSection => 'Contactos y recientes';

  @override
  String get glyphCallingSection => 'Glifo - llamando';

  @override
  String get glyphOngoingSection => 'Glifo: durante la llamada';

  @override
  String get torchIncomingGroup => 'entrante';

  @override
  String get torchOutgoingGroup => 'saliente';

  @override
  String get torchDuringCallGroup => 'durante la llamada';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Valor predeterminado del sistema';

  @override
  String get themeLight => 'Luz';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeFollowSystem => 'Seguir la configuración del sistema';

  @override
  String get themeAlwaysLight => 'Utilice siempre un tema claro';

  @override
  String get themeAlwaysDark => 'Utilice siempre el tema oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get languageDeviceDefault => 'Dispositivo predeterminado';

  @override
  String get languagePickerTitle => 'Idioma';

  @override
  String get languageSearchHint => 'Idiomas de búsqueda';

  @override
  String get font => 'Fuente';

  @override
  String get fontSystem => 'Valor predeterminado del sistema';

  @override
  String get fontNdot => 'Nada (punto)';

  @override
  String get fontSerif => 'robot serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Algunas fuentes no incluyen todos los sistemas de escritura. Descarga este paquete para que todos los idiomas se muestren correctamente.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Estas fuentes ya están descargadas en este dispositivo.';

  @override
  String get fontNotoDownload => 'Fuentes multilingües';

  @override
  String get fontNotoDownloading => 'Descargando…';

  @override
  String get fontNotoReady => 'Descargado';

  @override
  String get fontNotoDownloadFailed =>
      'Error al descargar la fuente. Comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get fontNotoUseAfterDownload =>
      'Descarga fuentes multilingües para compatibilidad total de idiomas';

  @override
  String get fontPickerTitle => 'Fuente';

  @override
  String get fontPreviewSample => 'Nada marcador';

  @override
  String get fontAppWide => 'fuente de la aplicación';

  @override
  String get fontApplyTo => 'Referirse a';

  @override
  String get fontApplyEntireApp => 'Toda la aplicación';

  @override
  String get fontApplyEntireAppSubtitle =>
      'La misma fuente en todas partes, incluso durante las llamadas';

  @override
  String get fontApplyTitlesOnly => 'Títulos y encabezados';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Sólo títulos grandes y encabezados de sección';

  @override
  String get fontApplyCustomize => 'Personalizar';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Elija fuente por pantalla y tipo de texto';

  @override
  String get fontCustomizeSection => 'Personalizar por pantalla';

  @override
  String get fontCustomizeScreenHint =>
      'Elija una fuente para cada estilo de texto. Los estilos sin cambios usan la fuente de la aplicación arriba.';

  @override
  String get fontResetScreen => 'Reiniciar';

  @override
  String get fontUsesAppDefault => 'Igual que la fuente de la aplicación';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Estilos personalizados $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'llamadas y personas';

  @override
  String get fontCustomizeGroupDialer => 'marcador';

  @override
  String get fontCustomizeGroupApp => 'Aplicación y sistema';

  @override
  String get fontCustomizeEditScreens => 'Editar fuentes por pantalla';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Toca una pantalla y luego ajusta los estilos de texto';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Pantallas $count personalizadas';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fuente para $role';
  }

  @override
  String get fontChipSystem => 'Sistema';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serifa';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Título de la página';

  @override
  String get fontRoleSectionHeader => 'Encabezado de sección';

  @override
  String get fontRolePrimary => 'texto primario';

  @override
  String get fontRoleSecondary => 'Texto secundario';

  @override
  String get fontRoleButton => 'Botones';

  @override
  String get fontRoleDialKey => 'Teclas del teclado';

  @override
  String get fontSurfaceRecents => 'Recientes';

  @override
  String get fontSurfaceContacts => 'Contactos';

  @override
  String get fontSurfaceSettings => 'Ajustes';

  @override
  String get fontSurfaceDialpad => 'Teclado';

  @override
  String get fontSurfaceShell => 'Navegación';

  @override
  String get fontSurfaceDefaultDialer => 'Mensaje de marcador predeterminado';

  @override
  String get fontSurfaceFavourites => 'Favoritos';

  @override
  String get fontSurfaceBlocked => 'Números bloqueados';

  @override
  String get fontSurfaceContactDetail => 'Detalle de contacto';

  @override
  String get fontSurfaceCallHistory => 'Historial de llamadas';

  @override
  String get fontSurfaceSheets => 'Hojas y recolectores';

  @override
  String get fontSurfaceInCall => 'Pantalla de llamada';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - aplicación completa';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - solo títulos';
  }

  @override
  String get fontSubtitleCustomize => 'Personalizado por pantalla';

  @override
  String get fontTextSizeSection => 'Tamaño del texto';

  @override
  String get fontTextSizeTitle => 'Títulos';

  @override
  String get fontTextSizeSubtitle => 'Subtítulos';

  @override
  String get fontTextSizeContent => 'Texto del cuerpo';

  @override
  String get fontTextSizeHint =>
      'El tamaño actual está en el medio. Empuje hacia abajo o hacia arriba según sea necesario.';

  @override
  String get fontTextSizeDefault => 'Predeterminado';

  @override
  String get fontTextSizeCustom => 'Tamaños personalizados';

  @override
  String get fontTextSizeReset => 'Restablecer los valores predeterminados';

  @override
  String get fontTextSizePreviewLabel => 'Vista previa';

  @override
  String get background => 'Fondo';

  @override
  String get accent => 'Acento';

  @override
  String get lightBackground => 'fondo claro';

  @override
  String get lightAccent => 'Acento ligero';

  @override
  String get darkBackground => 'fondo oscuro';

  @override
  String get darkAccent => 'acento oscuro';

  @override
  String get callBackground => 'Fondo de llamada';

  @override
  String get contactPhotos => 'Fotos de contacto';

  @override
  String get contactPhotoDisplayMode => 'Modo de visualización';

  @override
  String get contactPhotoModeOff => 'Apagado';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Mostrar solo iniciales, no fotos de contacto';

  @override
  String get contactPhotoModeAvatar => 'avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Mostrar fotos recortadas a una forma en listas y llamadas';

  @override
  String get contactPhotoModeFullscreen => 'Pantalla completa';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Utilice la foto del contacto como fondo en las pantallas de detalles y de llamadas';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Posición del fondo';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Pantalla completa';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'La foto llena toda la pantalla detrás del contenido';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Zona superior';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto en la mitad superior, menos zoom, se ve más el rostro';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Centro';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Foto centrada verticalmente en la pantalla';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Zona inferior';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto en la mitad inferior de la pantalla';

  @override
  String get contactAvatarShape => 'forma de avatar';

  @override
  String get contactAvatarShapeSubtitle =>
      'Forma utilizada para avatares en contactos, favoritos y en la pantalla de llamadas.';

  @override
  String get contactAvatarShapeCircle => 'circulo';

  @override
  String get contactAvatarShapeRoundedSquare => 'cuadrado redondeado';

  @override
  String get contactAvatarShapeSquircle => 'ardilla';

  @override
  String get contactAvatarShapeDiamond => 'diamante';

  @override
  String get contactAvatarShapeHexagon => 'Hexágono';

  @override
  String get contactAvatarShapeOctagon => 'Octágono';

  @override
  String get contactAvatarShapeStar => 'estrella';

  @override
  String get contactAvatarShapeShield => 'Escudo';

  @override
  String get contactAvatarShapePentagon => 'Pentágono';

  @override
  String get recentsContactPhotosSection => 'Recientes';

  @override
  String get recentsShowContactPhotos => 'Mostrar fotos en Recientes';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Muestra fotos de contactos en la pantalla Recientes. Desactivado de forma predeterminada.';

  @override
  String get recentsAvatarShape => 'Forma de avatar reciente';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma utilizada solo para avatares en la pantalla Recientes';

  @override
  String get contactAvatarSize => 'Tamaño del avatar del contacto';

  @override
  String get contactAvatarSizeSubtitle =>
      'Tamaño de los avatares en los contactos, los favoritos y los detalles de los contactos';

  @override
  String get recentsAvatarSize => 'Tamaño de los avatares en Recientes';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Tamaño de los avatares en la lista de Recientes';

  @override
  String get openDialpadOnLaunch => 'Abrir el teclado de marcación al iniciar';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Mostrar el teclado numérico al abrir la aplicación';

  @override
  String get dialpadDeleteButton => 'Botón de borrar';

  @override
  String get dialpadDeleteColorDefault => 'Color del tema';

  @override
  String get dialpadDeleteSize => 'Tamaño';

  @override
  String get customDialpadDeletePicker => 'Color del botón de borrar';

  @override
  String get contactPhotoPreviewContacts => 'Contactos';

  @override
  String get contactPhotoPreviewRecents => 'Recientes';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotos mostradas en contactos y Recientes';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotos solo en contactos: Recientes muestra las iniciales';

  @override
  String get contactPhotoPickFromGallery => 'Elige de la galería';

  @override
  String get contactPhotoRemove => 'Quitar foto';

  @override
  String get contactPhotoUpdated => 'Foto de contacto actualizada';

  @override
  String get contactPhotoRemoved => 'Foto de contacto eliminada';

  @override
  String get contactPhotoPickError =>
      'No se pudo actualizar la foto del contacto';

  @override
  String get contactPhotoCropTitle => 'Recortar foto';

  @override
  String get contactPhotoCropDone => 'hecho';

  @override
  String get contactPhotoCropCancel => 'Cancelar';

  @override
  String get appIcon => 'icono de la aplicación';

  @override
  String get answerMethod => 'Método de respuesta';

  @override
  String get answerSlide => 'Desliza para responder';

  @override
  String get answerSlideSubtitle =>
      'Desliza el dedo hacia la izquierda o hacia la derecha en la barra, como en Google Phone';

  @override
  String get answerButton => 'Toque de botón';

  @override
  String get answerButtonSubtitle =>
      'Toque los botones de responder o rechazar';

  @override
  String get answerHuawei => 'estilo huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Arrastra el círculo hasta el teléfono verde para contestar.';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei: arrastre a verde/rojo';

  @override
  String get answerWithVolumeKey => 'Tecla para responder';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Las teclas de volumen responden una llamada entrante';

  @override
  String get endCallWithPowerKey => 'Tecla para finalizar llamada';

  @override
  String get endCallWithPowerKeySubtitle =>
      'El botón de encendido rechaza una llamada entrante o finaliza la llamada actual';

  @override
  String get calling => 'Vocación';

  @override
  String get callDisplay => 'Visualización de llamadas';

  @override
  String get callDisplaySubtitleDefault => 'Mostrar nombre y número';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nombre solo en entrante';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nombre solo en salida';

  @override
  String get callDisplaySubtitleNameOnlyInCall =>
      'Nombre solo durante la llamada';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM oculta en llamadas entrantes';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM oculta en salida';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'SIM oculta durante la llamada';

  @override
  String get incomingUi => 'Llamada entrante';

  @override
  String get incomingUiSubtitleDefault =>
      'Pantalla completa con teléfono bloqueado y desbloqueado';

  @override
  String get incomingUiSheetTitle => 'Llamada entrante';

  @override
  String get incomingUiWhenLocked => 'Cuando el teléfono está bloqueado';

  @override
  String get incomingUiWhenUnlocked =>
      'En la pantalla principal o en otras apps';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Mientras estés dentro de Nothing Dialer, las llamadas entrantes usan una tarjeta en la app. La ventana emergente del sistema se usa en la pantalla principal o en otras apps.';

  @override
  String get incomingUiStyleFullscreen => 'Pantalla completa';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Responder sobre la pantalla de bloqueo o la app actual';

  @override
  String get incomingUiStylePopup => 'Ventana emergente';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Tarjeta superior con responder y rechazar';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Pantalla completa en bloqueo';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android debe permitir notificaciones en pantalla completa para Nothing Dialer o las llamadas no cubrirán la pantalla de bloqueo.';

  @override
  String get incomingUiFullScreenPermissionAction =>
      'Permitir en Configuración';

  @override
  String get callDisplaySheetTitle => 'Visualización de llamadas';

  @override
  String get callDisplayHideNumberSection => 'Ocultar número';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Solo para contactos guardados. Los números desconocidos todavía muestran el número.';

  @override
  String get callDisplayHideSimSection => 'Ocultar SIM de llamadas';

  @override
  String get callDisplayHideNumberIncoming => 'llamadas entrantes';

  @override
  String get callDisplayHideNumberOutgoing => 'llamadas salientes';

  @override
  String get callDisplayHideNumberInCall => 'durante la llamada';

  @override
  String get callDisplayHideSimIncoming => 'llamadas entrantes';

  @override
  String get callDisplayHideSimOutgoing => 'llamadas salientes';

  @override
  String get callDisplayHideSimInCall => 'durante la llamada';

  @override
  String get defaultSim => 'Tarjeta SIM predeterminada';

  @override
  String get simIconColor => 'Colores del icono SIM';

  @override
  String simIconColorFor(String label) {
    return 'Color del icono $label';
  }

  @override
  String get simIconColorSubtitle => 'Insignia en el historial de llamadas';

  @override
  String get simIconColorDefault => 'Tema predeterminado';

  @override
  String get simIconStyleOutline => 'esquema';

  @override
  String get simIconStyleFill => 'Rellenar';

  @override
  String get simIconStyleSection => 'Estilo';

  @override
  String get simIconBadgeColor => 'Color';

  @override
  String get customSimIconColorPicker => 'Color del icono de SIM personalizado';

  @override
  String get askEveryTime => 'pregunta cada vez';

  @override
  String get askEveryTimeSubtitle =>
      'Mostrar el selector de SIM antes de cada llamada';

  @override
  String simSlot(int slot) {
    return 'Tarjeta SIM $slot';
  }

  @override
  String get noSimCardsFound => 'No se encontraron tarjetas SIM';

  @override
  String couldNotLoadSims(String error) {
    return 'No se pudieron cargar las tarjetas SIM: $error';
  }

  @override
  String get allFavourites => 'Todos los favoritos';

  @override
  String get allFavouritesSubtitle =>
      'Reordenar, eliminar y agregar de contactos';

  @override
  String get blockedNumbers => 'Números bloqueados';

  @override
  String get blockedNumbersSubtitle => 'Ver y desbloquear números';

  @override
  String get soundsAndVibration => 'Sonidos y vibraciones';

  @override
  String get soundsAndVibrationSubtitle =>
      'Tono de llamada, vibración, tonos del teclado de marcación';

  @override
  String couldNotOpenSettings(String error) {
    return 'No se pudo abrir la configuración: $error';
  }

  @override
  String get frequentlyContacted => 'Contactado con frecuencia';

  @override
  String get numberOfRecords => 'Número de registros';

  @override
  String get timePeriod => 'Periodo de tiempo';

  @override
  String get periodLast24Hours => 'Últimas 24 horas';

  @override
  String get periodLast24HoursSubtitle => 'Llamadas del dia pasado';

  @override
  String get periodLast7Days => 'últimos 7 días';

  @override
  String get periodLast7DaysSubtitle => 'Llamadas de la semana pasada';

  @override
  String get periodLast30Days => 'últimos 30 días';

  @override
  String get periodLast30DaysSubtitle => 'Llamadas del mes pasado';

  @override
  String get periodLast12Months => 'últimos 12 meses';

  @override
  String get periodLast12MonthsSubtitle => 'Llamadas del año pasado';

  @override
  String get periodAllTime => 'Todo el tiempo';

  @override
  String get periodAllTimeSubtitle => 'Todo el historial de llamadas';

  @override
  String get frequentMaxOff => 'Apagado';

  @override
  String frequentMaxCount(int count) {
    return '$count contactos';
  }

  @override
  String get torchBlink => 'Parpadeo de la antorcha';

  @override
  String get torchIncomingCall => 'Antorcha de llamada entrante';

  @override
  String get torchOutgoingCall => 'Antorcha de llamada saliente';

  @override
  String get torchOngoingCall => 'Antorcha de llamada en curso';

  @override
  String get torchIncomingInterval => 'Intervalo de parpadeo entrante';

  @override
  String get torchOutgoingInterval => 'Intervalo de parpadeo saliente';

  @override
  String get torchOngoingInterval => 'Intervalo de parpadeo continuo';

  @override
  String get torchOff => 'Apagado';

  @override
  String get torchOffIncomingSubtitle => 'Sin antorcha mientras suena';

  @override
  String get torchOffOutgoingSubtitle => 'Sin antorcha mientras se marca';

  @override
  String get torchOffOngoingSubtitle =>
      'Sin antorcha durante la llamada activa';

  @override
  String get torchFixedInterval => 'Intervalo fijo';

  @override
  String get torchFixedIntervalSubtitle =>
      'Parpadea a una velocidad determinada';

  @override
  String torchIntervalSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds parpadear';
  }

  @override
  String get flashlightUnavailable =>
      'Linterna no disponible en este dispositivo';

  @override
  String get glyphLights => 'Luces de glifos';

  @override
  String get glyphCallingAnimation => 'Animación de llamada de glifos';

  @override
  String get glyphOngoingAnimation => 'Animación de llamada en curso de glifo';

  @override
  String get glyphNone => 'Ninguno';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Desactivar las luces de glifo para llamadas salientes';

  @override
  String get glyphNoneInCallSubtitle =>
      'Desactiva las luces de Glyph mientras estás de guardia activamente';

  @override
  String get glyphBreathProgress => 'Aliento y progreso';

  @override
  String get glyphBreathProgressSubtitle =>
      'Las luces respiran mientras la fila se llena a más de 65 años';

  @override
  String get glyphAccumulate => 'Acumular';

  @override
  String get glyphAccumulateSubtitle =>
      'Animación acumulada en las luces C1-C4.';

  @override
  String get glyphSingle => 'Soltero';

  @override
  String get glyphSingleSubtitle => 'Una sola luz se mueve a través de C1-C4';

  @override
  String get glyphBreath => 'Aliento';

  @override
  String get glyphBreathSubtitle => 'Elige luces y velocidad';

  @override
  String get glyphSteady => 'Estable';

  @override
  String get glyphSteadySubtitle =>
      'Las luces seleccionadas permanecen encendidas';

  @override
  String get breathSettings => 'Configuración de respiración';

  @override
  String get activeLights => 'Luces activas';

  @override
  String lightsCount(int count) {
    return '$count luces';
  }

  @override
  String get speedSettings => 'Configuración de velocidad';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms de retraso';
  }

  @override
  String get durationAndSpeed => 'Duración y velocidad';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s de duración, ${interval}ms de intervalo';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get done => 'Hecho';

  @override
  String get save => 'Ahorrar';

  @override
  String get block => 'Bloquear';

  @override
  String get delete => 'Borrar';

  @override
  String get recents => 'Recientes';

  @override
  String get contacts => 'Contactos';

  @override
  String get hideFavouritesOnRecents => 'Ocultar favoritos en Recientes';

  @override
  String get showFavouritesOnRecents => 'Mostrar favoritos en Recientes';

  @override
  String get ongoingCall => 'llamada en curso';

  @override
  String get setAsDefaultTitle => 'ESTABLECER COMO\nPREDETERMINADO';

  @override
  String get setAsDefaultBody =>
      'Para utilizar Nothing Dialer, debe configurarlo como su aplicación de teléfono predeterminada. Esto le permite administrar llamadas, ver el historial y usar animaciones de Glyph.';

  @override
  String get setAsDefaultButton => 'ESTABLECER POR DEFECTO';

  @override
  String get nothingDialerBrand => 'NADA MARCADOR 1';

  @override
  String get favourites => 'Favoritos';

  @override
  String get addFavourite => 'Agregar favorito';

  @override
  String get favouritesDrawerHint =>
      'Utilice el menú para agregar contactos. Toque fuera del cajón o deslícelo para cerrarlo. Destaca un contacto a partir de sus detalles o mantén presionada una llamada en Recientes.';

  @override
  String get menu => 'Menú';

  @override
  String get noFavouritesYet =>
      'Aún no hay favoritos.\nAbra el menú para agregar uno o destacar un contacto.';

  @override
  String get contactsPermissionNeeded => 'Se necesita permiso de contactos';

  @override
  String get chooseContact => 'Elige contacto';

  @override
  String get noPhone => 'sin telefono';

  @override
  String get pickNumber => 'elegir número';

  @override
  String get contactHasNoPhone => 'Este contacto no tiene número de teléfono';

  @override
  String get blockNumber => 'Número de bloque';

  @override
  String get enterPhoneNumber => 'Introduce el número de teléfono';

  @override
  String unblockedDisplay(String display) {
    return 'Desbloqueado $display';
  }

  @override
  String get couldNotUnblockNumber => 'No se pudo desbloquear el número';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloqueado • $matched emparejado';
  }

  @override
  String get contactsPermissionMissing =>
      'Falta el permiso de contactos. Toque para arreglarlo.';

  @override
  String get noBlockedNumbers => 'Sin números bloqueados';

  @override
  String get unknownContact => 'Contacto desconocido';

  @override
  String get unblock => 'Desatascar';

  @override
  String get permissionNeeded => 'Permiso necesario';

  @override
  String get grantPhonePermission =>
      'Otorgue permiso al teléfono para ver su historial de llamadas.';

  @override
  String get grantContactsPermission =>
      'Conceda permiso a los contactos para ver su libreta de direcciones.';

  @override
  String get openSettings => 'Abrir configuración';

  @override
  String get tryAgain => 'Intentar otra vez';

  @override
  String get couldNotLoadContacts => 'No se pudieron cargar los contactos';

  @override
  String get contactsLoadError =>
      'Algo salió mal al leer tu libreta de direcciones.';

  @override
  String get noContactsFound => 'No se encontraron contactos';

  @override
  String get contactsEmptySubtitle =>
      'Los contactos de su dispositivo aparecerán aquí.';

  @override
  String get searchContacts => 'Buscar contactos…';

  @override
  String get searchRecentCalls => 'Buscar llamadas recientes';

  @override
  String get fromContacts => 'De contactos';

  @override
  String get recentsSearchSection => 'Búsqueda reciente';

  @override
  String get recentsSearchShowContacts => 'Mostrar contactos en la búsqueda';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Mientras busca Recientes, también muestre personas coincidentes de su libreta de direcciones debajo de los resultados del historial de llamadas.';

  @override
  String get showMailSyncedContacts =>
      'Mostrar contactos sincronizados con correo';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Incluir personas agregadas desde el correo electrónico sin número de teléfono.';

  @override
  String get voiceSearch => 'Búsqueda por voz';

  @override
  String get createNewContact => 'Crear nuevo contacto';

  @override
  String callError(String error) {
    return 'Error de llamada: $error';
  }

  @override
  String get noRecentCalls => 'No hay llamadas recientes';

  @override
  String get callHistoryEmpty => 'Su historial de llamadas aparecerá aquí.';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get frequentlyContactedHeader => 'Contactado frecuentemente';

  @override
  String get recentHistory => 'Historia reciente';

  @override
  String get noFavouritesRecentsHint =>
      'Aún no hay favoritos. Destaca un contacto, mantén presionada una llamada o usa la pestaña Favoritos.';

  @override
  String get copyNumber => 'Número de copia';

  @override
  String get editNumberBeforeCall => 'Editar número antes de llamar';

  @override
  String get removeFromFavourites => 'Quitar de favoritos';

  @override
  String get addToFavourites => 'Añadir a favoritos';

  @override
  String get blockNumberQuestion => '¿Número de bloque?';

  @override
  String blockNumberConfirm(String number) {
    return 'Ya no recibirás llamadas ni mensajes de texto de $number.';
  }

  @override
  String get blocked => 'Obstruido';

  @override
  String get couldNotBlock => 'No se pudo bloquear';

  @override
  String get contactNotOnDevice => 'Contacto no guardado en este dispositivo';

  @override
  String get unblocked => 'Desbloqueado';

  @override
  String get numberCopied => 'Número copiado';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get showAllTimes => 'Mostrar todos los horarios';

  @override
  String mostRecent(String time) {
    return 'Más reciente · $time';
  }

  @override
  String get videoCall => 'Videollamada';

  @override
  String get couldNotPlaceVideoCall => 'No se pudo realizar la videollamada';

  @override
  String get message => 'Mensaje';

  @override
  String get couldNotOpenMessaging =>
      'No se pudo abrir la aplicación de mensajería';

  @override
  String get history => 'Historia';

  @override
  String get viewContact => 'Ver contacto';

  @override
  String get addToContact => 'Añadir al contacto';

  @override
  String get callTypeMissed => 'Omitido';

  @override
  String get callTypeRejected => 'Rechazado';

  @override
  String get callTypeIncoming => 'Entrante';

  @override
  String get callTypeOutgoing => 'Extrovertido';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get justNow => 'En este momento';

  @override
  String minutesAgo(int count) {
    return '$count hace minutos';
  }

  @override
  String hoursAgo(int count) {
    return '$count hace horas';
  }

  @override
  String get filterAll => 'Todo';

  @override
  String get filterMissed => 'Omitido';

  @override
  String get filterContacts => 'Contactos';

  @override
  String get filterNonContacts => 'No contactos';

  @override
  String get iconUpdated =>
      'Icono actualizado. Es posible que su pantalla de inicio tarde un momento en actualizarse.';

  @override
  String get iconSavedRelease =>
      'Elección guardada. El ícono de la pantalla de inicio se actualiza en las versiones de lanzamiento.';

  @override
  String couldNotChangeIcon(String error) {
    return 'No se pudo cambiar el ícono: $error';
  }

  @override
  String get launcherClassicBlack => 'Clásico (negro)';

  @override
  String get launcherLight => 'Luz';

  @override
  String get launcherNothingRed => 'nada rojo';

  @override
  String get launcherNothingBlue => 'Nothing azul';

  @override
  String get launcherNothingGreen => 'Nothing verde';

  @override
  String get launcherSolidGreen => 'Verde sólido';

  @override
  String get launcherSolidBlue => 'Azul sólido';

  @override
  String get launcherDarkGrey => 'Gris oscuro';

  @override
  String get launcherCream => 'Crema';

  @override
  String get launcherRetroPhone => 'teléfono retro';

  @override
  String get launcherRetroPhoneLight => 'Teléfono retro (luz)';

  @override
  String get voiceSearchUnavailable =>
      'La búsqueda por voz no está disponible en este dispositivo.';

  @override
  String voiceSearchFailed(String error) {
    return 'La búsqueda por voz falló: $error';
  }

  @override
  String get customColor => 'Costumbre';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get reset => 'Reiniciar';

  @override
  String get simPickerTitle => 'Elige SIM';

  @override
  String get simChooseForCall => 'Elija SIM para esta llamada';

  @override
  String get defaultSimAsk => 'pregunta cada vez';

  @override
  String defaultSimFixed(int slot) {
    return 'Tarjeta SIM $slot';
  }

  @override
  String get contactDetails => 'Detalles de contacto';

  @override
  String get call => 'Llamar';

  @override
  String get share => 'Compartir';

  @override
  String get favourite => 'Favorito';

  @override
  String get unfavourite => 'No favorito';

  @override
  String get blockContact => 'Bloquear contacto';

  @override
  String get unblockContact => 'Desbloquear contacto';

  @override
  String get deleteContact => 'Eliminar contacto';

  @override
  String get phone => 'Teléfono';

  @override
  String get email => 'Correo electrónico';

  @override
  String get ringtone => 'Tono de llamada';

  @override
  String get defaultRingtone => 'Por defecto';

  @override
  String get simForContact => 'SIM para este contacto';

  @override
  String get callHistoryTitle => 'Historial de llamadas';

  @override
  String get noCallsWithNumber => 'No hay llamadas con este número';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animación de glifos';

  @override
  String get inCallGlyphAnimationStyle => 'Animación de glifo de llamada';

  @override
  String get recordsOff => 'Apagado';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Tarjeta SIM predeterminada';

  @override
  String get nothingPhoneOnly => 'Nada solo teléfono';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Las funciones de Glyph requieren un Nothing Phone';

  @override
  String get custom => 'Costumbre';

  @override
  String presetColorHex(String hex) {
    return 'Preestablecido · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Personalizado · $hex';
  }

  @override
  String get oneContact => '1 contacto';

  @override
  String upToContacts(int count) {
    return 'Hasta $count contactos';
  }

  @override
  String get answerButtonTapSubtitle => 'Toque el botón para responder';

  @override
  String get filterCalls => 'Filtrar llamadas';

  @override
  String get filterTooltip => 'Filtrar';

  @override
  String get settingsTooltip => 'Ajustes';

  @override
  String get filterAllSubtitle => 'Registro de llamadas completo';

  @override
  String get filterMissedSubtitle => 'Perdido y rechazado';

  @override
  String get filterContactsSubtitle =>
      'Llamadas coincidentes con un contacto guardado';

  @override
  String get filterNonContactsSubtitle =>
      'Números que no están en tu libreta de direcciones';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Llamada en curso: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM predeterminada para llamadas';

  @override
  String get blinkInterval => 'Intervalo de parpadeo';

  @override
  String get close => 'Cerca';

  @override
  String get frequentlyContactedInfoBody =>
      'Muestra los números de teléfono más llamados en la parte superior de la pestaña Recientes, según la cantidad de llamadas entrantes, salientes, perdidas o rechazadas que tuvo con cada número en el período de tiempo que elija.\n\nNúmero de registros: configúrelo en 0 para desactivarlo. Utilice del 1 al 20 para mostrar cuántos contactos principales.\n\nEl período de tiempo se aplica solo cuando se muestra al menos un contacto.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count luces, ${ms}ms de velocidad';
  }

  @override
  String get deleteContactQuestion => '¿Eliminar contacto?';

  @override
  String get deleteContactBody =>
      'Este contacto se eliminará permanentemente de su dispositivo.';

  @override
  String get blockContactQuestion => '¿Bloquear contacto?';

  @override
  String get unblockContactQuestion => '¿Desbloquear contacto?';

  @override
  String get blockContactBody =>
      'Ya no recibirás llamadas ni mensajes de texto de este contacto.';

  @override
  String get unblockContactBody =>
      'Comenzarás a recibir llamadas y mensajes de texto de este contacto.';

  @override
  String get contactBlocked => 'Contacto bloqueado';

  @override
  String get contactUnblocked => 'Contacto desbloqueado';

  @override
  String get noPhoneNumbersToBlock =>
      'No hay números de teléfono para bloquear';

  @override
  String get simSameAsSystem => 'Igual que el sistema';

  @override
  String get simSameAsSystemSubtitle =>
      'Sigue la SIM predeterminada en la configuración';

  @override
  String get simAskEveryTimeForContact =>
      'Mostrar siempre el selector de SIM para este contacto';

  @override
  String get ringtoneSetForContact =>
      'Tono de llamada configurado globalmente para este contacto';

  @override
  String get ringtoneClearedForContact =>
      'Restablecer el tono de llamada de contacto a los valores predeterminados';

  @override
  String get ringtoneSilent => 'silencioso';

  @override
  String failedPickRingtone(String error) {
    return 'No se pudo elegir el tono de llamada: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'No se pudo configurar el tono de llamada: $error';
  }

  @override
  String genericError(String error) {
    return 'Error: $error';
  }

  @override
  String get noCallHistoryFound => 'No se encontró historial de llamadas';

  @override
  String get speedDialVoicemail => 'Marcación rápida: correo de voz';

  @override
  String shareContactSubject(String name) {
    return 'Contacto: $name';
  }

  @override
  String get contactInfo => 'Información de contacto';

  @override
  String get dontAskAgainSim => 'no vuelvas a preguntar';

  @override
  String get simDontAskAgainSubtitle =>
      'Utilice esta SIM como predeterminada (cambiar en Configuración)';

  @override
  String get addContact => 'Añadir contacto';

  @override
  String get createContact => 'Crear contacto';

  @override
  String get paste => 'Pasta';

  @override
  String get clear => 'Claro';

  @override
  String get returnToCall => 'volver a llamar';

  @override
  String get numberOfRecordsTitle => 'Número de registros';

  @override
  String get recordsPickerSubtitle =>
      'Cuántas entradas contactadas con frecuencia mostrar (0 = desactivado)';

  @override
  String get torchInfoTitle => 'Parpadeo de la antorcha';

  @override
  String get torchInfoBody =>
      'Hace parpadear el flash de la cámara durante llamadas entrantes, salientes o en curso. Independiente de las luces de glifo.';

  @override
  String get glyphMapTitle => 'Diseño de glifo';

  @override
  String get glyphMapBody =>
      'Nada Teléfono 1 Zonas LED de glifo. Las animaciones de llamadas salientes y entrantes utilizan estos canales.';

  @override
  String get answerMethodTitle => 'Método de respuesta';

  @override
  String get glyphOutgoingCallStyleTitle => 'Estilo de llamada saliente';

  @override
  String get glyphInCallAnimationTitle =>
      'Animación de glifo durante la llamada';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Antorcha de llamada entrante';

  @override
  String get torchOutgoingTitle => 'Antorcha de llamada saliente';

  @override
  String get torchOngoingTitle => 'Antorcha de llamada en curso';

  @override
  String get timePeriodTitle => 'Periodo de tiempo';

  @override
  String get ok => 'DE ACUERDO';

  @override
  String get confirmDeleteCall => '¿Eliminar esta llamada del historial?';

  @override
  String get confirmDeleteAllCalls =>
      '¿Eliminar todas las llamadas con este número?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'enviar un mensaje';

  @override
  String get addToExistingContactAction => 'Agregar a un contacto';

  @override
  String get mobileLabel => 'Móvil';

  @override
  String get callingSimForContactTitle => 'Llamando a SIM para este contacto';

  @override
  String get contactSettings => 'Configuración de contacto';

  @override
  String get setCallingSim => 'Configurar SIM de llamada';

  @override
  String get contactRingtone => 'Tono de llamada de contacto';

  @override
  String get shareContact => 'Compartir contacto';

  @override
  String get blockNumbers => 'Números de bloque';

  @override
  String get unblockNumbers => 'Desbloquear números';

  @override
  String get connectedApps => 'Aplicaciones conectadas';

  @override
  String get simNotSet => 'No establecido';

  @override
  String get ringtoneDefault => 'Por defecto';

  @override
  String get customRingtone => 'Costumbre';

  @override
  String get aboutSection => 'Acerca de';

  @override
  String get aboutFeedbackSection => 'Acerca de y comentarios';

  @override
  String get aboutDescription =>
      'Nothing Dialer es de código abierto. Si es desarrollador, puede explorar el código y contribuir.';

  @override
  String get aboutViewSource => 'Ver en GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'No se pudo abrir el enlace';

  @override
  String get reviewSection => 'Revisar';

  @override
  String get reviewDescription =>
      '¿Disfrutas de Nothing Dialer? Tu calificación en Google Play ayuda a otros a encontrar la aplicación.';

  @override
  String get reviewRateOnPlay => 'Califica en Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Opens the Play Store listing';

  @override
  String get reviewCouldNotOpen => 'No se pudo abrir Google Play';

  @override
  String get breathSpeed => 'Velocidad de respiración';

  @override
  String get breathSpeedBlinkHint =>
      'Inferior = Parpadeo, Superior = Respiración lenta';

  @override
  String get speedSliderHint => 'Inferior = Más rápido, Superior = Más lento';

  @override
  String get swatchDefault => 'Por defecto';

  @override
  String get customAccentColorPicker => 'Color de acento personalizado';

  @override
  String get customLightBackgroundPicker => 'Fondo claro personalizado';

  @override
  String get customDarkBackgroundPicker => 'Fondo oscuro personalizado';

  @override
  String get customCallBackgroundPicker => 'Fondo de llamada personalizado';

  @override
  String get ongoingCallStyleTitle => 'Estilo de llamada en curso';

  @override
  String get glyphMapUnavailable => 'Mapa de glifos no disponible';

  @override
  String get animationDelayRange => 'Retraso de animación (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Retraso de animación (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Silenciar';

  @override
  String get inCallKeypad => 'Teclado';

  @override
  String get inCallSpeaker => 'Vocero';

  @override
  String get inCallMore => 'Más';

  @override
  String get inCallBluetooth => 'bluetooth';

  @override
  String get inCallPhone => 'Teléfono';

  @override
  String get inCallAddCall => 'Agregar llamada';

  @override
  String get inCallChangeSim => 'Cambiar tarjeta SIM';

  @override
  String get inCallDecline => 'Rechazar';

  @override
  String get inCallAnswer => 'Respuesta';

  @override
  String get inCallMessage => 'Mensaje';

  @override
  String get inCallCalling => 'Vocación…';

  @override
  String get inCallIncoming => 'Llamada entrante';

  @override
  String get inCallSelectSim => 'Seleccione SIM...';

  @override
  String get inCallSwitchingSim => 'Cambiando de SIM…';

  @override
  String get inCallCallEnded => 'llamada finalizada';

  @override
  String inCallCallingVia(String sim) {
    return 'Llamando a través de $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Llamando a través de <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Elija SIM para esta llamada';

  @override
  String get inCallDragAnswerDecline =>
      'Arrastra hacia la derecha para responder · Arrastra hacia la izquierda para rechazar';

  @override
  String inCallMobileNumber(String number) {
    return 'Móvil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Actual)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Llama a través de <b>$sim</b> desde';
  }

  @override
  String get inCallCallFrom => 'Llamar desde';

  @override
  String get inCallUnknown => 'Desconocido';

  @override
  String get selectContactRingtone => 'Seleccionar tono de llamada de contacto';

  @override
  String get speakToSearchPrompt => 'hablar para buscar';

  @override
  String get phonePermissionRequired => 'Se requiere permiso telefónico';

  @override
  String callFailed(String error) {
    return 'Llamada fallida: $error';
  }

  @override
  String get callPermissionDenied => 'Permiso de llamada denegado';

  @override
  String get alreadyDefaultDialer =>
      'Ya configurado como marcador predeterminado';

  @override
  String get resetCustomization => 'Restablecer personalización';

  @override
  String get resetCustomizationSubtitle =>
      'Restaurar la configuración seleccionada a los valores predeterminados';

  @override
  String get resetCustomizationInfoTitle => '¿Qué se reinicia?';

  @override
  String get resetCustomizationInfoBody =>
      'Estos regresan a sus valores predeterminados:\n\n• Idioma (predeterminado del dispositivo)\n• Tema, fondo, acento y colores de fondo de llamadas\n• Fuentes e ícono de aplicación\n• Colores y estilos de la tarjeta SIM\n• Método de respuesta\n• Parpadeo de la antorcha durante las llamadas\n• Llamadas de glifos y animaciones durante las llamadas\n• Contactos frecuentes (recuento y período de tiempo)\n\nNo ha cambiado: SIM predeterminada, números bloqueados, búsqueda reciente y favoritos.';

  @override
  String get resetCustomizationConfirmTitle => '¿Restablecer personalización?';

  @override
  String get resetCustomizationConfirmBody =>
      'Las configuraciones seleccionadas volverán a sus valores predeterminados. La SIM predeterminada, los números bloqueados, los recientes y los favoritos permanecen como están.';

  @override
  String get resetCustomizationDone =>
      'Configuración restablecida a los valores predeterminados';

  @override
  String get defaultDialerTitle => 'ESTABLECER\nCOMO PREDETERMINADA';

  @override
  String get defaultDialerBody =>
      'Para usar Nothing Dialer, debe establecerse como tu app de teléfono predeterminada. Esto te permite administrar llamadas, ver el historial y usar animaciones Glyph.';

  @override
  String get defaultDialerButton => 'ESTABLECER COMO PREDETERMINADA';

  @override
  String get appIconPickerTitle => 'Ícono de la app';

  @override
  String get iconUpdatedApplied =>
      'Ícono actualizado. Tu pantalla principal puede tardar un momento en actualizarse.';

  @override
  String get iconUpdatedSaved =>
      'Elección guardada. El ícono de la pantalla principal se actualiza en versiones de lanzamiento.';

  @override
  String get contactAvatarStyleNormal => 'Normal';

  @override
  String get contactAvatarStyleNothing => 'Estilo Nothing';

  @override
  String contactsCount(int count) {
    return '$count contactos';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count llamadas en el período seleccionado';
  }

  @override
  String get notifChannelOngoingCalls => 'Llamadas en curso';

  @override
  String get notifChannelIncomingCalls => 'Llamadas entrantes';

  @override
  String get notifChannelMissedCalls => 'Llamadas perdidas';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Llamada entrante de $number';
  }

  @override
  String get notifTapToReturn => 'Toca para volver a la llamada';

  @override
  String get inCallUnmute => 'Activar sonido';

  @override
  String get inCallEnd => 'Finalizar';

  @override
  String get missedCallSingle => 'Llamada perdida';

  @override
  String missedCallCount(int count) {
    return '$count llamadas perdidas';
  }

  @override
  String get missedCallBack => 'Devolver llamada';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Otorga permiso de teléfono para devolver la llamada';

  @override
  String get nativeCannotPlaceCall => 'No se puede realizar la llamada';

  @override
  String get nativeCallFailedGeneric => 'Error en la llamada';

  @override
  String get quickReplyInClass => 'En clase';

  @override
  String get quickReplyCallBack => 'Te devuelvo la llamada.';

  @override
  String get quickReplyCallLater => 'Te llamo más tarde.';

  @override
  String get quickReplyInBus => 'En el autobús';

  @override
  String get quickReplyWriteOwn => 'Escribe tu mensaje...';

  @override
  String get nativeNoSpeechRecognizer =>
      'No hay ningún reconocedor de voz instalado en este dispositivo. Instala la app de Google o habilita Device Speech Services.';
}

/// The translations for Spanish Castilian, as used in Mexico (`es_MX`).
class AppLocalizationsEsMx extends AppLocalizationsEs {
  AppLocalizationsEsMx() : super('es_MX');

  @override
  String get appTitle => 'Nada marcador';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsSearchHint => 'Configuración de búsqueda';

  @override
  String get settingsSearchNoResults => 'No se encontraron configuraciones';

  @override
  String get general => 'General';

  @override
  String get appearanceSection => 'Apariencia';

  @override
  String get inCallScreenSection => 'Pantalla de llamada';

  @override
  String get simAndCallsSection => 'SIM y llamadas';

  @override
  String get callListsSection => 'Listas de llamadas';

  @override
  String get contactsAndRecentsSection => 'Contactos y recientes';

  @override
  String get glyphCallingSection => 'Glifo - llamando';

  @override
  String get glyphOngoingSection => 'Glifo: durante la llamada';

  @override
  String get torchIncomingGroup => 'entrante';

  @override
  String get torchOutgoingGroup => 'saliente';

  @override
  String get torchDuringCallGroup => 'durante la llamada';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Valor predeterminado del sistema';

  @override
  String get themeLight => 'Luz';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeFollowSystem => 'Seguir la configuración del sistema';

  @override
  String get themeAlwaysLight => 'Utilice siempre un tema claro';

  @override
  String get themeAlwaysDark => 'Utilice siempre el tema oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get languageDeviceDefault => 'Dispositivo predeterminado';

  @override
  String get languagePickerTitle => 'Idioma';

  @override
  String get languageSearchHint => 'Idiomas de búsqueda';

  @override
  String get font => 'Fuente';

  @override
  String get fontSystem => 'Valor predeterminado del sistema';

  @override
  String get fontNdot => 'Nada (punto)';

  @override
  String get fontSerif => 'robot serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Algunas fuentes no incluyen todos los sistemas de escritura. Descarga este paquete para que todos los idiomas se muestren correctamente.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Estas fuentes ya están descargadas en este dispositivo.';

  @override
  String get fontNotoDownload => 'Fuentes multilingües';

  @override
  String get fontNotoDownloading => 'Descargando…';

  @override
  String get fontNotoReady => 'Descargado';

  @override
  String get fontNotoDownloadFailed =>
      'Error al descargar la fuente. Comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get fontNotoUseAfterDownload =>
      'Descarga fuentes multilingües para compatibilidad total de idiomas';

  @override
  String get fontPickerTitle => 'Fuente';

  @override
  String get fontPreviewSample => 'Nada marcador';

  @override
  String get fontAppWide => 'fuente de la aplicación';

  @override
  String get fontApplyTo => 'Referirse a';

  @override
  String get fontApplyEntireApp => 'Toda la aplicación';

  @override
  String get fontApplyEntireAppSubtitle =>
      'La misma fuente en todas partes, incluso durante las llamadas';

  @override
  String get fontApplyTitlesOnly => 'Títulos y encabezados';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Sólo títulos grandes y encabezados de sección';

  @override
  String get fontApplyCustomize => 'Personalizar';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Elija fuente por pantalla y tipo de texto';

  @override
  String get fontCustomizeSection => 'Personalizar por pantalla';

  @override
  String get fontCustomizeScreenHint =>
      'Elija una fuente para cada estilo de texto. Los estilos sin cambios usan la fuente de la aplicación arriba.';

  @override
  String get fontResetScreen => 'Reiniciar';

  @override
  String get fontUsesAppDefault => 'Igual que la fuente de la aplicación';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Estilos personalizados $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'llamadas y personas';

  @override
  String get fontCustomizeGroupDialer => 'marcador';

  @override
  String get fontCustomizeGroupApp => 'Aplicación y sistema';

  @override
  String get fontCustomizeEditScreens => 'Editar fuentes por pantalla';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Toca una pantalla y luego ajusta los estilos de texto';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Pantallas $count personalizadas';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fuente para $role';
  }

  @override
  String get fontChipSystem => 'Sistema';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serifa';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Título de la página';

  @override
  String get fontRoleSectionHeader => 'Encabezado de sección';

  @override
  String get fontRolePrimary => 'texto primario';

  @override
  String get fontRoleSecondary => 'Texto secundario';

  @override
  String get fontRoleButton => 'Botones';

  @override
  String get fontRoleDialKey => 'Teclas del teclado';

  @override
  String get fontSurfaceRecents => 'Recientes';

  @override
  String get fontSurfaceContacts => 'Contactos';

  @override
  String get fontSurfaceSettings => 'Ajustes';

  @override
  String get fontSurfaceDialpad => 'Teclado';

  @override
  String get fontSurfaceShell => 'Navegación';

  @override
  String get fontSurfaceDefaultDialer => 'Mensaje de marcador predeterminado';

  @override
  String get fontSurfaceFavourites => 'Favoritos';

  @override
  String get fontSurfaceBlocked => 'Números bloqueados';

  @override
  String get fontSurfaceContactDetail => 'Detalle de contacto';

  @override
  String get fontSurfaceCallHistory => 'Historial de llamadas';

  @override
  String get fontSurfaceSheets => 'Hojas y recolectores';

  @override
  String get fontSurfaceInCall => 'Pantalla de llamada';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - aplicación completa';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - solo títulos';
  }

  @override
  String get fontSubtitleCustomize => 'Personalizado por pantalla';

  @override
  String get fontTextSizeSection => 'Tamaño del texto';

  @override
  String get fontTextSizeTitle => 'Títulos';

  @override
  String get fontTextSizeSubtitle => 'Subtítulos';

  @override
  String get fontTextSizeContent => 'Texto del cuerpo';

  @override
  String get fontTextSizeHint =>
      'El tamaño actual está en el medio. Empuje hacia abajo o hacia arriba según sea necesario.';

  @override
  String get fontTextSizeDefault => 'Predeterminado';

  @override
  String get fontTextSizeCustom => 'Tamaños personalizados';

  @override
  String get fontTextSizeReset => 'Restablecer los valores predeterminados';

  @override
  String get fontTextSizePreviewLabel => 'Vista previa';

  @override
  String get background => 'Fondo';

  @override
  String get accent => 'Acento';

  @override
  String get lightBackground => 'fondo claro';

  @override
  String get lightAccent => 'Acento ligero';

  @override
  String get darkBackground => 'fondo oscuro';

  @override
  String get darkAccent => 'acento oscuro';

  @override
  String get callBackground => 'Fondo de llamada';

  @override
  String get contactPhotos => 'Fotos de contacto';

  @override
  String get contactPhotoDisplayMode => 'Modo de visualización';

  @override
  String get contactPhotoModeOff => 'Apagado';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Mostrar solo iniciales, no fotos de contacto';

  @override
  String get contactPhotoModeAvatar => 'avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Mostrar fotos recortadas a una forma en listas y llamadas';

  @override
  String get contactPhotoModeFullscreen => 'Pantalla completa';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Utilice la foto del contacto como fondo en las pantallas de detalles y de llamadas';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Posición del fondo';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Pantalla completa';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'La foto llena toda la pantalla detrás del contenido';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Zona superior';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto en la mitad superior, menos zoom, se ve más el rostro';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Centro';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Foto centrada verticalmente en la pantalla';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Zona inferior';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto en la mitad inferior de la pantalla';

  @override
  String get contactAvatarShape => 'forma de avatar';

  @override
  String get contactAvatarShapeSubtitle =>
      'Forma utilizada para avatares en contactos, favoritos y en la pantalla de llamadas.';

  @override
  String get contactAvatarShapeCircle => 'circulo';

  @override
  String get contactAvatarShapeRoundedSquare => 'cuadrado redondeado';

  @override
  String get contactAvatarShapeSquircle => 'ardilla';

  @override
  String get contactAvatarShapeDiamond => 'diamante';

  @override
  String get contactAvatarShapeHexagon => 'Hexágono';

  @override
  String get contactAvatarShapeOctagon => 'Octágono';

  @override
  String get contactAvatarShapeStar => 'estrella';

  @override
  String get contactAvatarShapeShield => 'Escudo';

  @override
  String get contactAvatarShapePentagon => 'Pentágono';

  @override
  String get recentsContactPhotosSection => 'Recientes';

  @override
  String get recentsShowContactPhotos => 'Mostrar fotos en Recientes';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Muestra fotos de contactos en la pantalla Recientes. Desactivado de forma predeterminada.';

  @override
  String get recentsAvatarShape => 'Forma de avatar reciente';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma utilizada solo para avatares en la pantalla Recientes';

  @override
  String get contactAvatarSize => 'Tamaño del avatar del contacto';

  @override
  String get contactAvatarSizeSubtitle =>
      'Tamaño de los avatares en los contactos, los favoritos y los detalles de los contactos';

  @override
  String get recentsAvatarSize => 'Tamaño de los avatares en Recientes';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Tamaño de los avatares en la lista de Recientes';

  @override
  String get openDialpadOnLaunch => 'Abrir el teclado de marcación al iniciar';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Mostrar el teclado numérico al abrir la aplicación';

  @override
  String get dialpadDeleteButton => 'Botón de borrar';

  @override
  String get dialpadDeleteColorDefault => 'Color del tema';

  @override
  String get dialpadDeleteSize => 'Tamaño';

  @override
  String get customDialpadDeletePicker => 'Color del botón de borrar';

  @override
  String get contactPhotoPreviewContacts => 'Contactos';

  @override
  String get contactPhotoPreviewRecents => 'Recientes';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotos mostradas en contactos y Recientes';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotos solo en contactos: Recientes muestra las iniciales';

  @override
  String get contactPhotoPickFromGallery => 'Elige de la galería';

  @override
  String get contactPhotoRemove => 'Quitar foto';

  @override
  String get contactPhotoUpdated => 'Foto de contacto actualizada';

  @override
  String get contactPhotoRemoved => 'Foto de contacto eliminada';

  @override
  String get contactPhotoPickError =>
      'No se pudo actualizar la foto del contacto';

  @override
  String get contactPhotoCropTitle => 'Recortar foto';

  @override
  String get contactPhotoCropDone => 'hecho';

  @override
  String get contactPhotoCropCancel => 'Cancelar';

  @override
  String get appIcon => 'icono de la aplicación';

  @override
  String get answerMethod => 'Método de respuesta';

  @override
  String get answerSlide => 'Desliza para responder';

  @override
  String get answerSlideSubtitle =>
      'Desliza el dedo hacia la izquierda o hacia la derecha en la barra, como en Google Phone';

  @override
  String get answerButton => 'Toque de botón';

  @override
  String get answerButtonSubtitle =>
      'Toque los botones de responder o rechazar';

  @override
  String get answerHuawei => 'estilo huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Arrastra el círculo hasta el teléfono verde para contestar.';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei: arrastre a verde/rojo';

  @override
  String get answerWithVolumeKey => 'Tecla para responder';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Las teclas de volumen responden una llamada entrante';

  @override
  String get endCallWithPowerKey => 'Tecla para finalizar llamada';

  @override
  String get endCallWithPowerKeySubtitle =>
      'El botón de encendido rechaza una llamada entrante o finaliza la llamada actual';

  @override
  String get calling => 'Vocación';

  @override
  String get callDisplay => 'Visualización de llamadas';

  @override
  String get callDisplaySubtitleDefault => 'Mostrar nombre y número';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nombre solo en entrante';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nombre solo en salida';

  @override
  String get callDisplaySubtitleNameOnlyInCall =>
      'Nombre solo durante la llamada';

  @override
  String get callDisplaySubtitleSimHiddenIncoming =>
      'SIM oculta en llamadas entrantes';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM oculta en salida';

  @override
  String get callDisplaySubtitleSimHiddenInCall =>
      'SIM oculta durante la llamada';

  @override
  String get incomingUi => 'Llamada entrante';

  @override
  String get incomingUiSubtitleDefault =>
      'Pantalla completa con teléfono bloqueado y desbloqueado';

  @override
  String get incomingUiSheetTitle => 'Llamada entrante';

  @override
  String get incomingUiWhenLocked => 'Cuando el teléfono está bloqueado';

  @override
  String get incomingUiWhenUnlocked =>
      'En la pantalla de inicio o en otras apps';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Mientras estés dentro de Nothing Dialer, las llamadas entrantes usan una tarjeta en la app. La ventana emergente del sistema se usa en la pantalla de inicio o en otras apps.';

  @override
  String get incomingUiStyleFullscreen => 'Pantalla completa';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Responder sobre la pantalla de bloqueo o la app actual';

  @override
  String get incomingUiStylePopup => 'Ventana emergente';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Tarjeta superior con responder y rechazar';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Pantalla completa en bloqueo';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android debe permitir notificaciones en pantalla completa para Nothing Dialer o las llamadas no cubrirán la pantalla de bloqueo.';

  @override
  String get incomingUiFullScreenPermissionAction =>
      'Permitir en Configuración';

  @override
  String get callDisplaySheetTitle => 'Visualización de llamadas';

  @override
  String get callDisplayHideNumberSection => 'Ocultar número';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Solo para contactos guardados. Los números desconocidos todavía muestran el número.';

  @override
  String get callDisplayHideSimSection => 'Ocultar SIM de llamadas';

  @override
  String get callDisplayHideNumberIncoming => 'llamadas entrantes';

  @override
  String get callDisplayHideNumberOutgoing => 'llamadas salientes';

  @override
  String get callDisplayHideNumberInCall => 'durante la llamada';

  @override
  String get callDisplayHideSimIncoming => 'llamadas entrantes';

  @override
  String get callDisplayHideSimOutgoing => 'llamadas salientes';

  @override
  String get callDisplayHideSimInCall => 'durante la llamada';

  @override
  String get defaultSim => 'Tarjeta SIM predeterminada';

  @override
  String get simIconColor => 'Colores del icono SIM';

  @override
  String simIconColorFor(String label) {
    return 'Color del icono $label';
  }

  @override
  String get simIconColorSubtitle => 'Insignia en el historial de llamadas';

  @override
  String get simIconColorDefault => 'Tema predeterminado';

  @override
  String get simIconStyleOutline => 'esquema';

  @override
  String get simIconStyleFill => 'Rellenar';

  @override
  String get simIconStyleSection => 'Estilo';

  @override
  String get simIconBadgeColor => 'Color';

  @override
  String get customSimIconColorPicker => 'Color del icono de SIM personalizado';

  @override
  String get askEveryTime => 'pregunta cada vez';

  @override
  String get askEveryTimeSubtitle =>
      'Mostrar el selector de SIM antes de cada llamada';

  @override
  String simSlot(int slot) {
    return 'Tarjeta SIM $slot';
  }

  @override
  String get noSimCardsFound => 'No se encontraron tarjetas SIM';

  @override
  String couldNotLoadSims(String error) {
    return 'No se pudieron cargar las tarjetas SIM: $error';
  }

  @override
  String get allFavourites => 'Todos los favoritos';

  @override
  String get allFavouritesSubtitle =>
      'Reordenar, eliminar y agregar de contactos';

  @override
  String get blockedNumbers => 'Números bloqueados';

  @override
  String get blockedNumbersSubtitle => 'Ver y desbloquear números';

  @override
  String get soundsAndVibration => 'Sonidos y vibraciones';

  @override
  String get soundsAndVibrationSubtitle =>
      'Tono de llamada, vibración, tonos del teclado de marcación';

  @override
  String couldNotOpenSettings(String error) {
    return 'No se pudo abrir la configuración: $error';
  }

  @override
  String get frequentlyContacted => 'Contactado con frecuencia';

  @override
  String get numberOfRecords => 'Número de registros';

  @override
  String get timePeriod => 'Periodo de tiempo';

  @override
  String get periodLast24Hours => 'Últimas 24 horas';

  @override
  String get periodLast24HoursSubtitle => 'Llamadas del dia pasado';

  @override
  String get periodLast7Days => 'últimos 7 días';

  @override
  String get periodLast7DaysSubtitle => 'Llamadas de la semana pasada';

  @override
  String get periodLast30Days => 'últimos 30 días';

  @override
  String get periodLast30DaysSubtitle => 'Llamadas del mes pasado';

  @override
  String get periodLast12Months => 'últimos 12 meses';

  @override
  String get periodLast12MonthsSubtitle => 'Llamadas del año pasado';

  @override
  String get periodAllTime => 'Todo el tiempo';

  @override
  String get periodAllTimeSubtitle => 'Todo el historial de llamadas';

  @override
  String get frequentMaxOff => 'Apagado';

  @override
  String frequentMaxCount(int count) {
    return '$count contactos';
  }

  @override
  String get torchBlink => 'Parpadeo de la antorcha';

  @override
  String get torchIncomingCall => 'Antorcha de llamada entrante';

  @override
  String get torchOutgoingCall => 'Antorcha de llamada saliente';

  @override
  String get torchOngoingCall => 'Antorcha de llamada en curso';

  @override
  String get torchIncomingInterval => 'Intervalo de parpadeo entrante';

  @override
  String get torchOutgoingInterval => 'Intervalo de parpadeo saliente';

  @override
  String get torchOngoingInterval => 'Intervalo de parpadeo continuo';

  @override
  String get torchOff => 'Apagado';

  @override
  String get torchOffIncomingSubtitle => 'Sin antorcha mientras suena';

  @override
  String get torchOffOutgoingSubtitle => 'Sin antorcha mientras se marca';

  @override
  String get torchOffOngoingSubtitle =>
      'Sin antorcha durante la llamada activa';

  @override
  String get torchFixedInterval => 'Intervalo fijo';

  @override
  String get torchFixedIntervalSubtitle =>
      'Parpadea a una velocidad determinada';

  @override
  String torchIntervalSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds parpadear';
  }

  @override
  String get flashlightUnavailable =>
      'Linterna no disponible en este dispositivo';

  @override
  String get glyphLights => 'Luces de glifos';

  @override
  String get glyphCallingAnimation => 'Animación de llamada de glifos';

  @override
  String get glyphOngoingAnimation => 'Animación de llamada en curso de glifo';

  @override
  String get glyphNone => 'Ninguno';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Desactivar las luces de glifo para llamadas salientes';

  @override
  String get glyphNoneInCallSubtitle =>
      'Desactiva las luces de Glyph mientras estás de guardia activamente';

  @override
  String get glyphBreathProgress => 'Aliento y progreso';

  @override
  String get glyphBreathProgressSubtitle =>
      'Las luces respiran mientras la fila se llena a más de 65 años';

  @override
  String get glyphAccumulate => 'Acumular';

  @override
  String get glyphAccumulateSubtitle =>
      'Animación acumulada en las luces C1-C4.';

  @override
  String get glyphSingle => 'Soltero';

  @override
  String get glyphSingleSubtitle => 'Una sola luz se mueve a través de C1-C4';

  @override
  String get glyphBreath => 'Aliento';

  @override
  String get glyphBreathSubtitle => 'Elige luces y velocidad';

  @override
  String get glyphSteady => 'Estable';

  @override
  String get glyphSteadySubtitle =>
      'Las luces seleccionadas permanecen encendidas';

  @override
  String get breathSettings => 'Configuración de respiración';

  @override
  String get activeLights => 'Luces activas';

  @override
  String lightsCount(int count) {
    return '$count luces';
  }

  @override
  String get speedSettings => 'Configuración de velocidad';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms de retraso';
  }

  @override
  String get durationAndSpeed => 'Duración y velocidad';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '${duration}s de duración, ${interval}ms de intervalo';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get done => 'Hecho';

  @override
  String get save => 'Ahorrar';

  @override
  String get block => 'Bloquear';

  @override
  String get delete => 'Borrar';

  @override
  String get recents => 'Recientes';

  @override
  String get contacts => 'Contactos';

  @override
  String get hideFavouritesOnRecents => 'Ocultar favoritos en Recientes';

  @override
  String get showFavouritesOnRecents => 'Mostrar favoritos en Recientes';

  @override
  String get ongoingCall => 'llamada en curso';

  @override
  String get setAsDefaultTitle => 'ESTABLECER COMO\nPREDETERMINADO';

  @override
  String get setAsDefaultBody =>
      'Para utilizar Nothing Dialer, debe configurarlo como su aplicación de teléfono predeterminada. Esto le permite administrar llamadas, ver el historial y usar animaciones de Glyph.';

  @override
  String get setAsDefaultButton => 'ESTABLECER POR DEFECTO';

  @override
  String get nothingDialerBrand => 'NADA MARCADOR 1';

  @override
  String get favourites => 'Favoritos';

  @override
  String get addFavourite => 'Agregar favorito';

  @override
  String get favouritesDrawerHint =>
      'Utilice el menú para agregar contactos. Toque fuera del cajón o deslícelo para cerrarlo. Destaca un contacto a partir de sus detalles o mantén presionada una llamada en Recientes.';

  @override
  String get menu => 'Menú';

  @override
  String get noFavouritesYet =>
      'Aún no hay favoritos.\nAbra el menú para agregar uno o destacar un contacto.';

  @override
  String get contactsPermissionNeeded => 'Se necesita permiso de contactos';

  @override
  String get chooseContact => 'Elige contacto';

  @override
  String get noPhone => 'sin telefono';

  @override
  String get pickNumber => 'elegir número';

  @override
  String get contactHasNoPhone => 'Este contacto no tiene número de teléfono';

  @override
  String get blockNumber => 'Número de bloque';

  @override
  String get enterPhoneNumber => 'Introduce el número de teléfono';

  @override
  String unblockedDisplay(String display) {
    return 'Desbloqueado $display';
  }

  @override
  String get couldNotUnblockNumber => 'No se pudo desbloquear el número';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloqueado • $matched emparejado';
  }

  @override
  String get contactsPermissionMissing =>
      'Falta el permiso de contactos. Toque para arreglarlo.';

  @override
  String get noBlockedNumbers => 'Sin números bloqueados';

  @override
  String get unknownContact => 'Contacto desconocido';

  @override
  String get unblock => 'Desatascar';

  @override
  String get permissionNeeded => 'Permiso necesario';

  @override
  String get grantPhonePermission =>
      'Otorgue permiso al teléfono para ver su historial de llamadas.';

  @override
  String get grantContactsPermission =>
      'Conceda permiso a los contactos para ver su libreta de direcciones.';

  @override
  String get openSettings => 'Abrir configuración';

  @override
  String get tryAgain => 'Intentar otra vez';

  @override
  String get couldNotLoadContacts => 'No se pudieron cargar los contactos';

  @override
  String get contactsLoadError =>
      'Algo salió mal al leer tu libreta de direcciones.';

  @override
  String get noContactsFound => 'No se encontraron contactos';

  @override
  String get contactsEmptySubtitle =>
      'Los contactos de su dispositivo aparecerán aquí.';

  @override
  String get searchContacts => 'Buscar contactos…';

  @override
  String get searchRecentCalls => 'Buscar llamadas recientes';

  @override
  String get fromContacts => 'De contactos';

  @override
  String get recentsSearchSection => 'Búsqueda reciente';

  @override
  String get recentsSearchShowContacts => 'Mostrar contactos en la búsqueda';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Mientras busca Recientes, también muestre personas coincidentes de su libreta de direcciones debajo de los resultados del historial de llamadas.';

  @override
  String get showMailSyncedContacts =>
      'Mostrar contactos sincronizados con correo';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Incluir personas agregadas desde el correo electrónico sin número de teléfono.';

  @override
  String get voiceSearch => 'Búsqueda por voz';

  @override
  String get createNewContact => 'Crear nuevo contacto';

  @override
  String callError(String error) {
    return 'Error de llamada: $error';
  }

  @override
  String get noRecentCalls => 'No hay llamadas recientes';

  @override
  String get callHistoryEmpty => 'Su historial de llamadas aparecerá aquí.';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get frequentlyContactedHeader => 'Contactado frecuentemente';

  @override
  String get recentHistory => 'Historia reciente';

  @override
  String get noFavouritesRecentsHint =>
      'Aún no hay favoritos. Destaca un contacto, mantén presionada una llamada o usa la pestaña Favoritos.';

  @override
  String get copyNumber => 'Número de copia';

  @override
  String get editNumberBeforeCall => 'Editar número antes de llamar';

  @override
  String get removeFromFavourites => 'Quitar de favoritos';

  @override
  String get addToFavourites => 'Añadir a favoritos';

  @override
  String get blockNumberQuestion => '¿Número de bloque?';

  @override
  String blockNumberConfirm(String number) {
    return 'Ya no recibirás llamadas ni mensajes de texto de $number.';
  }

  @override
  String get blocked => 'Obstruido';

  @override
  String get couldNotBlock => 'No se pudo bloquear';

  @override
  String get contactNotOnDevice => 'Contacto no guardado en este dispositivo';

  @override
  String get unblocked => 'Desbloqueado';

  @override
  String get numberCopied => 'Número copiado';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get showAllTimes => 'Mostrar todos los horarios';

  @override
  String mostRecent(String time) {
    return 'Más reciente · $time';
  }

  @override
  String get videoCall => 'Videollamada';

  @override
  String get couldNotPlaceVideoCall => 'No se pudo realizar la videollamada';

  @override
  String get message => 'Mensaje';

  @override
  String get couldNotOpenMessaging =>
      'No se pudo abrir la aplicación de mensajería';

  @override
  String get history => 'Historia';

  @override
  String get viewContact => 'Ver contacto';

  @override
  String get addToContact => 'Añadir al contacto';

  @override
  String get callTypeMissed => 'Omitido';

  @override
  String get callTypeRejected => 'Rechazado';

  @override
  String get callTypeIncoming => 'Entrante';

  @override
  String get callTypeOutgoing => 'Extrovertido';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get justNow => 'En este momento';

  @override
  String minutesAgo(int count) {
    return '$count hace minutos';
  }

  @override
  String hoursAgo(int count) {
    return '$count hace horas';
  }

  @override
  String get filterAll => 'Todo';

  @override
  String get filterMissed => 'Omitido';

  @override
  String get filterContacts => 'Contactos';

  @override
  String get filterNonContacts => 'No contactos';

  @override
  String get iconUpdated =>
      'Icono actualizado. Es posible que su pantalla de inicio tarde un momento en actualizarse.';

  @override
  String get iconSavedRelease =>
      'Elección guardada. El ícono de la pantalla de inicio se actualiza en las versiones de lanzamiento.';

  @override
  String couldNotChangeIcon(String error) {
    return 'No se pudo cambiar el ícono: $error';
  }

  @override
  String get launcherClassicBlack => 'Clásico (negro)';

  @override
  String get launcherLight => 'Luz';

  @override
  String get launcherNothingRed => 'nada rojo';

  @override
  String get launcherNothingBlue => 'Nothing azul';

  @override
  String get launcherNothingGreen => 'Nothing verde';

  @override
  String get launcherSolidGreen => 'Verde sólido';

  @override
  String get launcherSolidBlue => 'Azul sólido';

  @override
  String get launcherDarkGrey => 'Gris oscuro';

  @override
  String get launcherCream => 'Crema';

  @override
  String get launcherRetroPhone => 'teléfono retro';

  @override
  String get launcherRetroPhoneLight => 'Teléfono retro (luz)';

  @override
  String get voiceSearchUnavailable =>
      'La búsqueda por voz no está disponible en este dispositivo.';

  @override
  String voiceSearchFailed(String error) {
    return 'La búsqueda por voz falló: $error';
  }

  @override
  String get customColor => 'Costumbre';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get reset => 'Reiniciar';

  @override
  String get simPickerTitle => 'Elige SIM';

  @override
  String get simChooseForCall => 'Elija SIM para esta llamada';

  @override
  String get defaultSimAsk => 'pregunta cada vez';

  @override
  String defaultSimFixed(int slot) {
    return 'Tarjeta SIM $slot';
  }

  @override
  String get contactDetails => 'Detalles de contacto';

  @override
  String get call => 'Llamar';

  @override
  String get share => 'Compartir';

  @override
  String get favourite => 'Favorito';

  @override
  String get unfavourite => 'No favorito';

  @override
  String get blockContact => 'Bloquear contacto';

  @override
  String get unblockContact => 'Desbloquear contacto';

  @override
  String get deleteContact => 'Eliminar contacto';

  @override
  String get phone => 'Teléfono';

  @override
  String get email => 'Correo electrónico';

  @override
  String get ringtone => 'Tono de llamada';

  @override
  String get defaultRingtone => 'Por defecto';

  @override
  String get simForContact => 'SIM para este contacto';

  @override
  String get callHistoryTitle => 'Historial de llamadas';

  @override
  String get noCallsWithNumber => 'No hay llamadas con este número';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animación de glifos';

  @override
  String get inCallGlyphAnimationStyle => 'Animación de glifo de llamada';

  @override
  String get recordsOff => 'Apagado';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'Tarjeta SIM predeterminada';

  @override
  String get nothingPhoneOnly => 'Nada solo teléfono';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Las funciones de Glyph requieren un Nothing Phone';

  @override
  String get custom => 'Costumbre';

  @override
  String presetColorHex(String hex) {
    return 'Preestablecido · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Personalizado · $hex';
  }

  @override
  String get oneContact => '1 contacto';

  @override
  String upToContacts(int count) {
    return 'Hasta $count contactos';
  }

  @override
  String get answerButtonTapSubtitle => 'Toque el botón para responder';

  @override
  String get filterCalls => 'Filtrar llamadas';

  @override
  String get filterTooltip => 'Filtrar';

  @override
  String get settingsTooltip => 'Ajustes';

  @override
  String get filterAllSubtitle => 'Registro de llamadas completo';

  @override
  String get filterMissedSubtitle => 'Perdido y rechazado';

  @override
  String get filterContactsSubtitle =>
      'Llamadas coincidentes con un contacto guardado';

  @override
  String get filterNonContactsSubtitle =>
      'Números que no están en tu libreta de direcciones';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Llamada en curso: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM predeterminada para llamadas';

  @override
  String get blinkInterval => 'Intervalo de parpadeo';

  @override
  String get close => 'Cerca';

  @override
  String get frequentlyContactedInfoBody =>
      'Muestra los números de teléfono más llamados en la parte superior de la pestaña Recientes, según la cantidad de llamadas entrantes, salientes, perdidas o rechazadas que tuvo con cada número en el período de tiempo que elija.\n\nNúmero de registros: configúrelo en 0 para desactivarlo. Utilice del 1 al 20 para mostrar cuántos contactos principales.\n\nEl período de tiempo se aplica solo cuando se muestra al menos un contacto.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count luces, ${ms}ms de velocidad';
  }

  @override
  String get deleteContactQuestion => '¿Eliminar contacto?';

  @override
  String get deleteContactBody =>
      'Este contacto se eliminará permanentemente de su dispositivo.';

  @override
  String get blockContactQuestion => '¿Bloquear contacto?';

  @override
  String get unblockContactQuestion => '¿Desbloquear contacto?';

  @override
  String get blockContactBody =>
      'Ya no recibirás llamadas ni mensajes de texto de este contacto.';

  @override
  String get unblockContactBody =>
      'Comenzarás a recibir llamadas y mensajes de texto de este contacto.';

  @override
  String get contactBlocked => 'Contacto bloqueado';

  @override
  String get contactUnblocked => 'Contacto desbloqueado';

  @override
  String get noPhoneNumbersToBlock =>
      'No hay números de teléfono para bloquear';

  @override
  String get simSameAsSystem => 'Igual que el sistema';

  @override
  String get simSameAsSystemSubtitle =>
      'Sigue la SIM predeterminada en la configuración';

  @override
  String get simAskEveryTimeForContact =>
      'Mostrar siempre el selector de SIM para este contacto';

  @override
  String get ringtoneSetForContact =>
      'Tono de llamada configurado globalmente para este contacto';

  @override
  String get ringtoneClearedForContact =>
      'Restablecer el tono de llamada de contacto a los valores predeterminados';

  @override
  String get ringtoneSilent => 'silencioso';

  @override
  String failedPickRingtone(String error) {
    return 'No se pudo elegir el tono de llamada: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'No se pudo configurar el tono de llamada: $error';
  }

  @override
  String genericError(String error) {
    return 'Error: $error';
  }

  @override
  String get noCallHistoryFound => 'No se encontró historial de llamadas';

  @override
  String get speedDialVoicemail => 'Marcación rápida: correo de voz';

  @override
  String shareContactSubject(String name) {
    return 'Contacto: $name';
  }

  @override
  String get contactInfo => 'Información de contacto';

  @override
  String get dontAskAgainSim => 'no vuelvas a preguntar';

  @override
  String get simDontAskAgainSubtitle =>
      'Utilice esta SIM como predeterminada (cambiar en Configuración)';

  @override
  String get addContact => 'Añadir contacto';

  @override
  String get createContact => 'Crear contacto';

  @override
  String get paste => 'Pasta';

  @override
  String get clear => 'Claro';

  @override
  String get returnToCall => 'volver a llamar';

  @override
  String get numberOfRecordsTitle => 'Número de registros';

  @override
  String get recordsPickerSubtitle =>
      'Cuántas entradas contactadas con frecuencia mostrar (0 = desactivado)';

  @override
  String get torchInfoTitle => 'Parpadeo de la antorcha';

  @override
  String get torchInfoBody =>
      'Hace parpadear el flash de la cámara durante llamadas entrantes, salientes o en curso. Independiente de las luces de glifo.';

  @override
  String get glyphMapTitle => 'Diseño de glifo';

  @override
  String get glyphMapBody =>
      'Nada Teléfono 1 Zonas LED de glifo. Las animaciones de llamadas salientes y entrantes utilizan estos canales.';

  @override
  String get answerMethodTitle => 'Método de respuesta';

  @override
  String get glyphOutgoingCallStyleTitle => 'Estilo de llamada saliente';

  @override
  String get glyphInCallAnimationTitle =>
      'Animación de glifo durante la llamada';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Antorcha de llamada entrante';

  @override
  String get torchOutgoingTitle => 'Antorcha de llamada saliente';

  @override
  String get torchOngoingTitle => 'Antorcha de llamada en curso';

  @override
  String get timePeriodTitle => 'Periodo de tiempo';

  @override
  String get ok => 'DE ACUERDO';

  @override
  String get confirmDeleteCall => '¿Eliminar esta llamada del historial?';

  @override
  String get confirmDeleteAllCalls =>
      '¿Eliminar todas las llamadas con este número?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'enviar un mensaje';

  @override
  String get addToExistingContactAction => 'Agregar a un contacto';

  @override
  String get mobileLabel => 'Móvil';

  @override
  String get callingSimForContactTitle => 'Llamando a SIM para este contacto';

  @override
  String get contactSettings => 'Configuración de contacto';

  @override
  String get setCallingSim => 'Configurar SIM de llamada';

  @override
  String get contactRingtone => 'Tono de llamada de contacto';

  @override
  String get shareContact => 'Compartir contacto';

  @override
  String get blockNumbers => 'Números de bloque';

  @override
  String get unblockNumbers => 'Desbloquear números';

  @override
  String get connectedApps => 'Aplicaciones conectadas';

  @override
  String get simNotSet => 'No establecido';

  @override
  String get ringtoneDefault => 'Por defecto';

  @override
  String get customRingtone => 'Costumbre';

  @override
  String get aboutSection => 'Acerca de';

  @override
  String get aboutFeedbackSection => 'Acerca de y comentarios';

  @override
  String get aboutDescription =>
      'Nothing Dialer es de código abierto. Si es desarrollador, puede explorar el código y contribuir.';

  @override
  String get aboutViewSource => 'Ver en GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'No se pudo abrir el enlace';

  @override
  String get reviewSection => 'Revisar';

  @override
  String get reviewDescription =>
      '¿Disfrutas de Nothing Dialer? Tu calificación en Google Play ayuda a otros a encontrar la aplicación.';

  @override
  String get reviewRateOnPlay => 'Califica en Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Opens the Play Store listing';

  @override
  String get reviewCouldNotOpen => 'No se pudo abrir Google Play';

  @override
  String get breathSpeed => 'Velocidad de respiración';

  @override
  String get breathSpeedBlinkHint =>
      'Inferior = Parpadeo, Superior = Respiración lenta';

  @override
  String get speedSliderHint => 'Inferior = Más rápido, Superior = Más lento';

  @override
  String get swatchDefault => 'Por defecto';

  @override
  String get customAccentColorPicker => 'Color de acento personalizado';

  @override
  String get customLightBackgroundPicker => 'Fondo claro personalizado';

  @override
  String get customDarkBackgroundPicker => 'Fondo oscuro personalizado';

  @override
  String get customCallBackgroundPicker => 'Fondo de llamada personalizado';

  @override
  String get ongoingCallStyleTitle => 'Estilo de llamada en curso';

  @override
  String get glyphMapUnavailable => 'Mapa de glifos no disponible';

  @override
  String get animationDelayRange => 'Retraso de animación (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Retraso de animación (0,1 s - 10 s)';

  @override
  String get inCallMute => 'Silenciar';

  @override
  String get inCallKeypad => 'Teclado';

  @override
  String get inCallSpeaker => 'Vocero';

  @override
  String get inCallMore => 'Más';

  @override
  String get inCallBluetooth => 'bluetooth';

  @override
  String get inCallPhone => 'Teléfono';

  @override
  String get inCallAddCall => 'Agregar llamada';

  @override
  String get inCallChangeSim => 'Cambiar tarjeta SIM';

  @override
  String get inCallDecline => 'Rechazar';

  @override
  String get inCallAnswer => 'Respuesta';

  @override
  String get inCallMessage => 'Mensaje';

  @override
  String get inCallCalling => 'Vocación…';

  @override
  String get inCallIncoming => 'Llamada entrante';

  @override
  String get inCallSelectSim => 'Seleccione SIM...';

  @override
  String get inCallSwitchingSim => 'Cambiando de SIM…';

  @override
  String get inCallCallEnded => 'llamada finalizada';

  @override
  String inCallCallingVia(String sim) {
    return 'Llamando a través de $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Llamando a través de <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Elija SIM para esta llamada';

  @override
  String get inCallDragAnswerDecline =>
      'Arrastra hacia la derecha para responder · Arrastra hacia la izquierda para rechazar';

  @override
  String inCallMobileNumber(String number) {
    return 'Móvil $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Actual)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Llama a través de <b>$sim</b> desde';
  }

  @override
  String get inCallCallFrom => 'Llamar desde';

  @override
  String get inCallUnknown => 'Desconocido';

  @override
  String get selectContactRingtone => 'Seleccionar tono de llamada de contacto';

  @override
  String get speakToSearchPrompt => 'hablar para buscar';

  @override
  String get phonePermissionRequired => 'Se requiere permiso telefónico';

  @override
  String callFailed(String error) {
    return 'Llamada fallida: $error';
  }

  @override
  String get callPermissionDenied => 'Permiso de llamada denegado';

  @override
  String get alreadyDefaultDialer =>
      'Ya configurado como marcador predeterminado';

  @override
  String get resetCustomization => 'Restablecer personalización';

  @override
  String get resetCustomizationSubtitle =>
      'Restaurar la configuración seleccionada a los valores predeterminados';

  @override
  String get resetCustomizationInfoTitle => '¿Qué se reinicia?';

  @override
  String get resetCustomizationInfoBody =>
      'Estos regresan a sus valores predeterminados:\n\n• Idioma (predeterminado del dispositivo)\n• Tema, fondo, acento y colores de fondo de llamadas\n• Fuentes e ícono de aplicación\n• Colores y estilos de la tarjeta SIM\n• Método de respuesta\n• Parpadeo de la antorcha durante las llamadas\n• Llamadas de glifos y animaciones durante las llamadas\n• Contactos frecuentes (recuento y período de tiempo)\n\nNo ha cambiado: SIM predeterminada, números bloqueados, búsqueda reciente y favoritos.';

  @override
  String get resetCustomizationConfirmTitle => '¿Restablecer personalización?';

  @override
  String get resetCustomizationConfirmBody =>
      'Las configuraciones seleccionadas volverán a sus valores predeterminados. La SIM predeterminada, los números bloqueados, los recientes y los favoritos permanecen como están.';

  @override
  String get resetCustomizationDone =>
      'Configuración restablecida a los valores predeterminados';

  @override
  String get defaultDialerTitle => 'ESTABLECER\nCOMO PREDETERMINADA';

  @override
  String get defaultDialerBody =>
      'Para usar Nothing Dialer, debe establecerse como tu app de teléfono predeterminada. Esto te permite administrar llamadas, ver el historial y usar animaciones Glyph.';

  @override
  String get defaultDialerButton => 'ESTABLECER COMO PREDETERMINADA';

  @override
  String get appIconPickerTitle => 'Ícono de la app';

  @override
  String get iconUpdatedApplied =>
      'Ícono actualizado. Tu pantalla de inicio puede tardar un momento en actualizarse.';

  @override
  String get iconUpdatedSaved =>
      'Elección guardada. El ícono de la pantalla de inicio se actualiza en versiones de lanzamiento.';

  @override
  String get contactAvatarStyleNormal => 'Normal';

  @override
  String get contactAvatarStyleNothing => 'Estilo Nothing';

  @override
  String contactsCount(int count) {
    return '$count contactos';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count llamadas en el periodo seleccionado';
  }

  @override
  String get notifChannelOngoingCalls => 'Llamadas en curso';

  @override
  String get notifChannelIncomingCalls => 'Llamadas entrantes';

  @override
  String get notifChannelMissedCalls => 'Llamadas perdidas';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Llamada entrante de $number';
  }

  @override
  String get notifTapToReturn => 'Toca para volver a la llamada';

  @override
  String get inCallUnmute => 'Activar sonido';

  @override
  String get inCallEnd => 'Finalizar';

  @override
  String get missedCallSingle => 'Llamada perdida';

  @override
  String missedCallCount(int count) {
    return '$count llamadas perdidas';
  }

  @override
  String get missedCallBack => 'Devolver llamada';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Otorga permiso de teléfono para devolver la llamada';

  @override
  String get nativeCannotPlaceCall => 'No se puede realizar la llamada';

  @override
  String get nativeCallFailedGeneric => 'Error en la llamada';

  @override
  String get quickReplyInClass => 'En clase';

  @override
  String get quickReplyCallBack => 'Te devuelvo la llamada.';

  @override
  String get quickReplyCallLater => 'Te llamo más tarde.';

  @override
  String get quickReplyInBus => 'En el autobús';

  @override
  String get quickReplyWriteOwn => 'Escribe tu mensaje...';

  @override
  String get nativeNoSpeechRecognizer =>
      'No hay ningún reconocedor de voz instalado en este dispositivo. Instala la app de Google o habilita Device Speech Services.';
}
