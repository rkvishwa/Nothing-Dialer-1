// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Nada discador';

  @override
  String get settings => 'Configurações';

  @override
  String get settingsSearchHint => 'Configurações de pesquisa';

  @override
  String get settingsSearchNoResults => 'Nenhuma configuração encontrada';

  @override
  String get general => 'Em geral';

  @override
  String get appearanceSection => 'Aparência';

  @override
  String get inCallScreenSection => 'Tela de chamada';

  @override
  String get simAndCallsSection => 'SIM e chamadas';

  @override
  String get callListsSection => 'Listas de chamadas';

  @override
  String get contactsAndRecentsSection => 'Contatos e recentes';

  @override
  String get glyphCallingSection => 'Glifo – chamando';

  @override
  String get glyphOngoingSection => 'Glifo – durante a chamada';

  @override
  String get torchIncomingGroup => 'Entrada';

  @override
  String get torchOutgoingGroup => 'Saída';

  @override
  String get torchDuringCallGroup => 'Durante a chamada';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Padrão do sistema';

  @override
  String get themeLight => 'Luz';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeFollowSystem => 'Siga as configurações do sistema';

  @override
  String get themeAlwaysLight => 'Sempre use tema claro';

  @override
  String get themeAlwaysDark => 'Sempre use tema escuro';

  @override
  String get language => 'Linguagem';

  @override
  String get languageDeviceDefault => 'Padrão do dispositivo';

  @override
  String get languagePickerTitle => 'Linguagem';

  @override
  String get languageSearchHint => 'Idiomas de pesquisa';

  @override
  String get font => 'Fonte';

  @override
  String get fontSystem => 'Padrão do sistema';

  @override
  String get fontNdot => 'Nada (NDot)';

  @override
  String get fontSerif => 'Robô Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Alguns tipos de letra não incluem todos os sistemas de escrita. Transfira este pacote para que todos os idiomas sejam apresentados corretamente.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Estes tipos de letra já foram transferidos neste dispositivo.';

  @override
  String get fontNotoDownload => 'Tipos de letra multilingues';

  @override
  String get fontNotoDownloading => 'A transferir…';

  @override
  String get fontNotoReady => 'Transferido';

  @override
  String get fontNotoDownloadFailed =>
      'Falha no download da fonte. Verifique sua conexão e tente novamente.';

  @override
  String get fontNotoUseAfterDownload =>
      'Transfira tipos de letra multilingues para suporte total de idiomas';

  @override
  String get fontPickerTitle => 'Fonte';

  @override
  String get fontPreviewSample => 'Nada discador';

  @override
  String get fontAppWide => 'Fonte do aplicativo';

  @override
  String get fontApplyTo => 'Candidatar-se a';

  @override
  String get fontApplyEntireApp => 'Aplicativo inteiro';

  @override
  String get fontApplyEntireAppSubtitle =>
      'A mesma fonte em todos os lugares, inclusive na chamada';

  @override
  String get fontApplyTitlesOnly => 'Títulos e cabeçalhos';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Somente títulos grandes e cabeçalhos de seção';

  @override
  String get fontApplyCustomize => 'Personalizar';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Escolha a fonte por tela e tipo de texto';

  @override
  String get fontCustomizeSection => 'Personalizar por tela';

  @override
  String get fontCustomizeScreenHint =>
      'Escolha uma fonte para cada estilo de texto. Os estilos inalterados usam a fonte do aplicativo acima.';

  @override
  String get fontResetScreen => 'Redefinir';

  @override
  String get fontUsesAppDefault => 'Igual à fonte do aplicativo';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Estilos personalizados $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'Chamadas e pessoas';

  @override
  String get fontCustomizeGroupDialer => 'Discador';

  @override
  String get fontCustomizeGroupApp => 'Aplicativo e sistema';

  @override
  String get fontCustomizeEditScreens => 'Editar fontes por tela';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Toque em uma tela e ajuste os estilos de texto';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Telas $count personalizadas';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fonte para $role';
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
  String get fontRolePageTitle => 'Título da página';

  @override
  String get fontRoleSectionHeader => 'Cabeçalho da seção';

  @override
  String get fontRolePrimary => 'Texto principal';

  @override
  String get fontRoleSecondary => 'Texto secundário';

  @override
  String get fontRoleButton => 'Botões';

  @override
  String get fontRoleDialKey => 'Teclas do teclado';

  @override
  String get fontSurfaceRecents => 'Recentes';

  @override
  String get fontSurfaceContacts => 'Contatos';

  @override
  String get fontSurfaceSettings => 'Configurações';

  @override
  String get fontSurfaceDialpad => 'Teclado de discagem';

  @override
  String get fontSurfaceShell => 'Navegação';

  @override
  String get fontSurfaceDefaultDialer => 'Prompt de discador padrão';

  @override
  String get fontSurfaceFavourites => 'Favoritos';

  @override
  String get fontSurfaceBlocked => 'Números bloqueados';

  @override
  String get fontSurfaceContactDetail => 'Detalhes de contato';

  @override
  String get fontSurfaceCallHistory => 'Histórico de chamadas';

  @override
  String get fontSurfaceSheets => 'Planilhas e seletores';

  @override
  String get fontSurfaceInCall => 'Tela de chamada';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - aplicativo inteiro';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - apenas títulos';
  }

  @override
  String get fontSubtitleCustomize => 'Personalizado por tela';

  @override
  String get fontTextSizeSection => 'Tamanho do texto';

  @override
  String get fontTextSizeTitle => 'Títulos';

  @override
  String get fontTextSizeSubtitle => 'Legendas';

  @override
  String get fontTextSizeContent => 'Corpo do texto';

  @override
  String get fontTextSizeHint =>
      'O tamanho atual está no meio. Ajuste para menor ou maior conforme necessário.';

  @override
  String get fontTextSizeDefault => 'Padrão';

  @override
  String get fontTextSizeCustom => 'Tamanhos personalizados';

  @override
  String get fontTextSizeReset => 'Redefinir para o padrão';

  @override
  String get fontTextSizePreviewLabel => 'Visualização';

  @override
  String get background => 'Fundo';

  @override
  String get accent => 'Sotaque';

  @override
  String get lightBackground => 'Fundo claro';

  @override
  String get lightAccent => 'Sotaque leve';

  @override
  String get darkBackground => 'Fundo escuro';

  @override
  String get darkAccent => 'Sotaque escuro';

  @override
  String get callBackground => 'Plano de fundo da chamada';

  @override
  String get contactPhotos => 'Fotos de contato';

  @override
  String get contactPhotoDisplayMode => 'Modo de exibição';

  @override
  String get contactPhotoModeOff => 'Desligado';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Mostrar apenas as iniciais, sem fotos de contato';

  @override
  String get contactPhotoModeAvatar => 'avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Mostrar fotos cortadas em uma forma em listas e chamadas';

  @override
  String get contactPhotoModeFullscreen => 'Tela inteira';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Use a foto do contato como plano de fundo nas telas de detalhes e de chamada';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Posição do fundo';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Ecrã inteiro';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'A fotografia preenche todo o ecrã atrás do conteúdo';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Área superior';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Fotografia na metade superior, menos zoom, mais rosto visível';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Centro';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Fotografia centrada verticalmente no ecrã';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Área inferior';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Fotografia na metade inferior do ecrã';

  @override
  String get contactAvatarShape => 'Forma de avatar';

  @override
  String get contactAvatarShapeSubtitle =>
      'Forma usada para avatares em contatos, favoritos e na tela de chamada';

  @override
  String get contactAvatarShapeCircle => 'Círculo';

  @override
  String get contactAvatarShapeRoundedSquare => 'Quadrado arredondado';

  @override
  String get contactAvatarShapeSquircle => 'Esquilo';

  @override
  String get contactAvatarShapeDiamond => 'Diamante';

  @override
  String get contactAvatarShapeHexagon => 'Hexágono';

  @override
  String get contactAvatarShapeOctagon => 'Octógono';

  @override
  String get contactAvatarShapeStar => 'Estrela';

  @override
  String get contactAvatarShapeShield => 'Escudo';

  @override
  String get contactAvatarShapePentagon => 'Pentágono';

  @override
  String get recentsContactPhotosSection => 'Recentes';

  @override
  String get recentsShowContactPhotos => 'Mostrar fotos em Recentes';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Exiba fotos de contato na tela Recentes. Desativado por padrão.';

  @override
  String get recentsAvatarShape => 'Formato de avatar recente';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma usada apenas para avatares na tela Recentes';

  @override
  String get contactAvatarSize => 'Tamanho do avatar do contacto';

  @override
  String get contactAvatarSizeSubtitle =>
      'Tamanho dos avatares em Contactos, Favoritos e detalhes do contacto';

  @override
  String get recentsAvatarSize => 'Tamanho do avatar em Recentes';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Tamanho dos avatares na lista Recentes';

  @override
  String get openDialpadOnLaunch => 'Abrir teclado ao iniciar';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Mostrar o teclado ao abrir a aplicação';

  @override
  String get dialpadDeleteButton => 'Botão eliminar';

  @override
  String get dialpadDeleteColorDefault => 'Cor do tema';

  @override
  String get dialpadDeleteSize => 'Tamanho';

  @override
  String get customDialpadDeletePicker => 'Cor do botão eliminar';

  @override
  String get contactPhotoPreviewContacts => 'Contatos';

  @override
  String get contactPhotoPreviewRecents => 'Recentes';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotos mostradas em contatos e recentes';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotos apenas em contatos – Recentes mostra as iniciais';

  @override
  String get contactPhotoPickFromGallery => 'Escolha na galeria';

  @override
  String get contactPhotoRemove => 'Remover foto';

  @override
  String get contactPhotoUpdated => 'Foto do contato atualizada';

  @override
  String get contactPhotoRemoved => 'Foto do contato removida';

  @override
  String get contactPhotoPickError =>
      'Não foi possível atualizar a foto do contato';

  @override
  String get contactPhotoCropTitle => 'Cortar foto';

  @override
  String get contactPhotoCropDone => 'Concluído';

  @override
  String get contactPhotoCropCancel => 'Cancelar';

  @override
  String get appIcon => 'Ícone do aplicativo';

  @override
  String get answerMethod => 'Método de resposta';

  @override
  String get answerSlide => 'Deslize para responder';

  @override
  String get answerSlideSubtitle =>
      'Deslize para a esquerda/direita na barra, como o Google Phone';

  @override
  String get answerButton => 'Toque no botão';

  @override
  String get answerButtonSubtitle => 'Toque nos botões atender ou recusar';

  @override
  String get answerHuawei => 'Estilo Huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Arraste o círculo até o telefone verde para atender';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei – arraste para verde/vermelho';

  @override
  String get answerWithVolumeKey => 'Tecla de atendimento';

  @override
  String get answerWithVolumeKeySubtitle =>
      'As teclas de volume atendem uma chamada recebida';

  @override
  String get endCallWithPowerKey => 'Tecla para terminar chamada';

  @override
  String get endCallWithPowerKeySubtitle =>
      'O botão ligar/desligar rejeita uma chamada recebida ou termina a chamada atual';

  @override
  String get calling => 'Chamando';

  @override
  String get callDisplay => 'Exibição de chamada';

  @override
  String get callDisplaySubtitleDefault => 'Mostrar nome e número';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nome apenas na entrada';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nome apenas na saída';

  @override
  String get callDisplaySubtitleNameOnlyInCall =>
      'Nome apenas durante a chamada';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM oculto na entrada';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM oculto na saída';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM oculto durante chamada';

  @override
  String get incomingUi => 'Chamada recebida';

  @override
  String get incomingUiSubtitleDefault =>
      'Ecrã inteiro quando bloqueado e desbloqueado';

  @override
  String get incomingUiSheetTitle => 'Chamada recebida';

  @override
  String get incomingUiWhenLocked => 'Quando o telefone está bloqueado';

  @override
  String get incomingUiWhenUnlocked => 'No ecrã inicial ou noutras aplicações';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Enquanto estiver no Nothing Dialer, as chamadas recebidas usam um cartão na aplicação. O pop-up do sistema é usado no ecrã inicial ou noutras aplicações.';

  @override
  String get incomingUiStyleFullscreen => 'Ecrã inteiro';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Responder sobre o ecrã de bloqueio ou aplicação atual';

  @override
  String get incomingUiStylePopup => 'Pop-up';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Cartão superior com atender e recusar';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Ecrã inteiro no ecrã de bloqueio';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'O Android tem de permitir notificações em ecrã inteiro para o Nothing Dialer, caso contrário as chamadas não cobrirão o ecrã de bloqueio.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Permitir nas Definições';

  @override
  String get callDisplaySheetTitle => 'Exibição de chamada';

  @override
  String get callDisplayHideNumberSection => 'Ocultar número';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Apenas para contatos salvos. Números desconhecidos ainda mostram o número.';

  @override
  String get callDisplayHideSimSection => 'Ocultar chamada do SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Chamadas recebidas';

  @override
  String get callDisplayHideNumberOutgoing => 'Chamadas efetuadas';

  @override
  String get callDisplayHideNumberInCall => 'Durante a chamada';

  @override
  String get callDisplayHideSimIncoming => 'Chamadas recebidas';

  @override
  String get callDisplayHideSimOutgoing => 'Chamadas efetuadas';

  @override
  String get callDisplayHideSimInCall => 'Durante a chamada';

  @override
  String get defaultSim => 'SIM padrão';

  @override
  String get simIconColor => 'Cores dos ícones do SIM';

  @override
  String simIconColorFor(String label) {
    return 'Cor do ícone $label';
  }

  @override
  String get simIconColorSubtitle => 'Selo no histórico de chamadas';

  @override
  String get simIconColorDefault => 'Padrão do tema';

  @override
  String get simIconStyleOutline => 'Esboço';

  @override
  String get simIconStyleFill => 'Preencher';

  @override
  String get simIconStyleSection => 'Estilo';

  @override
  String get simIconBadgeColor => 'Cor';

  @override
  String get customSimIconColorPicker => 'Cor personalizada do ícone do SIM';

  @override
  String get askEveryTime => 'Pergunte sempre';

  @override
  String get askEveryTimeSubtitle =>
      'Mostrar seletor de SIM antes de cada chamada';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Nenhum cartão SIM encontrado';

  @override
  String couldNotLoadSims(String error) {
    return 'Não foi possível carregar os SIMs: $error';
  }

  @override
  String get allFavourites => 'Todos os favoritos';

  @override
  String get allFavouritesSubtitle => 'Reordenar, remover e adicionar contatos';

  @override
  String get blockedNumbers => 'Números bloqueados';

  @override
  String get blockedNumbersSubtitle => 'Ver e desbloquear números';

  @override
  String get soundsAndVibration => 'Sons e vibração';

  @override
  String get soundsAndVibrationSubtitle =>
      'Toque, vibração, tons do teclado de discagem';

  @override
  String couldNotOpenSettings(String error) {
    return 'Não foi possível abrir as configurações: $error';
  }

  @override
  String get frequentlyContacted => 'Contactado com frequência';

  @override
  String get numberOfRecords => 'Número de registros';

  @override
  String get timePeriod => 'Período de tempo';

  @override
  String get periodLast24Hours => 'Últimas 24 horas';

  @override
  String get periodLast24HoursSubtitle => 'Chamadas do dia anterior';

  @override
  String get periodLast7Days => 'Últimos 7 dias';

  @override
  String get periodLast7DaysSubtitle => 'Chamadas da semana passada';

  @override
  String get periodLast30Days => 'Últimos 30 dias';

  @override
  String get periodLast30DaysSubtitle => 'Chamadas do mês passado';

  @override
  String get periodLast12Months => 'Últimos 12 meses';

  @override
  String get periodLast12MonthsSubtitle => 'Chamadas do ano passado';

  @override
  String get periodAllTime => 'Todo o tempo';

  @override
  String get periodAllTimeSubtitle => 'Todo o histórico de chamadas';

  @override
  String get frequentMaxOff => 'Desligado';

  @override
  String frequentMaxCount(int count) {
    return '$count contatos';
  }

  @override
  String get torchBlink => 'Piscar da tocha';

  @override
  String get torchIncomingCall => 'Lanterna de chamada recebida';

  @override
  String get torchOutgoingCall => 'Tocha de chamada de saída';

  @override
  String get torchOngoingCall => 'Tocha de chamada em andamento';

  @override
  String get torchIncomingInterval => 'Intervalo de intermitência de entrada';

  @override
  String get torchOutgoingInterval => 'Intervalo de intermitência de saída';

  @override
  String get torchOngoingInterval => 'Intervalo de intermitência contínuo';

  @override
  String get torchOff => 'Desligado';

  @override
  String get torchOffIncomingSubtitle => 'Nenhuma tocha enquanto toca';

  @override
  String get torchOffOutgoingSubtitle => 'Sem tocha durante a discagem';

  @override
  String get torchOffOngoingSubtitle => 'Nenhuma tocha durante a chamada ativa';

  @override
  String get torchFixedInterval => 'Intervalo fixo';

  @override
  String get torchFixedIntervalSubtitle => 'Pisque a uma velocidade definida';

  @override
  String torchIntervalSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds pisca';
  }

  @override
  String get flashlightUnavailable =>
      'Lanterna não disponível neste dispositivo';

  @override
  String get glyphLights => 'Luzes de glifo';

  @override
  String get glyphCallingAnimation => 'Animação de chamada de glifo';

  @override
  String get glyphOngoingAnimation => 'Animação de chamada contínua de glifo';

  @override
  String get glyphNone => 'Nenhum';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Desative as luzes Glyph para chamadas efetuadas';

  @override
  String get glyphNoneInCallSubtitle =>
      'Desative as luzes Glyph enquanto estiver de plantão';

  @override
  String get glyphBreathProgress => 'Respiração e Progresso';

  @override
  String get glyphBreathProgressSubtitle =>
      'As luzes respiram enquanto a linha enche ao longo dos 65s';

  @override
  String get glyphAccumulate => 'Acumular';

  @override
  String get glyphAccumulateSubtitle => 'Acumulando animação nas luzes C1-C4';

  @override
  String get glyphSingle => 'Solteiro';

  @override
  String get glyphSingleSubtitle => 'Luz única movendo-se através de C1-C4';

  @override
  String get glyphBreath => 'Respiração';

  @override
  String get glyphBreathSubtitle => 'Escolha luzes e velocidade';

  @override
  String get glyphSteady => 'Estável';

  @override
  String get glyphSteadySubtitle => 'As luzes selecionadas permanecem acesas';

  @override
  String get breathSettings => 'Configurações de respiração';

  @override
  String get activeLights => 'Luzes ativas';

  @override
  String lightsCount(int count) {
    return '$count luzes';
  }

  @override
  String get speedSettings => 'Configurações de velocidade';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms de atraso';
  }

  @override
  String get durationAndSpeed => 'Duração e velocidade';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return 'Duração de ${duration}s, intervalo de ${interval}ms';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get done => 'Feito';

  @override
  String get save => 'Salvar';

  @override
  String get block => 'Bloquear';

  @override
  String get delete => 'Excluir';

  @override
  String get recents => 'Recentes';

  @override
  String get contacts => 'Contatos';

  @override
  String get hideFavouritesOnRecents => 'Ocultar favoritos em Recentes';

  @override
  String get showFavouritesOnRecents => 'Mostrar favoritos em Recentes';

  @override
  String get ongoingCall => 'Chamada em andamento';

  @override
  String get setAsDefaultTitle => 'DEFINIR COMO\nPADRÃO';

  @override
  String get setAsDefaultBody =>
      'Para usar o Nothing Dialer, ele deve ser definido como seu aplicativo de telefone padrão. Isso permite que você gerencie chamadas, visualize o histórico e use animações Glyph.';

  @override
  String get setAsDefaultButton => 'DEFINIR COMO PADRÃO';

  @override
  String get nothingDialerBrand => 'NADA DISCADOR 1';

  @override
  String get favourites => 'Favoritos';

  @override
  String get addFavourite => 'Adicionar favorito';

  @override
  String get favouritesDrawerHint =>
      'Use o menu para adicionar contatos. Toque fora da gaveta ou deslize-a para fechá-la. Marque um contato a partir de seus detalhes ou mantenha uma chamada pressionada em Recentes.';

  @override
  String get menu => 'Menu';

  @override
  String get noFavouritesYet =>
      'Ainda não há favoritos.\nAbra o menu para adicionar um ou marcar um contato com estrela.';

  @override
  String get contactsPermissionNeeded => 'Permissão de contatos necessária';

  @override
  String get chooseContact => 'Escolha o contato';

  @override
  String get noPhone => 'Sem telefone';

  @override
  String get pickNumber => 'Escolha o número';

  @override
  String get contactHasNoPhone => 'Este contato não tem número de telefone';

  @override
  String get blockNumber => 'Número do bloco';

  @override
  String get enterPhoneNumber => 'Digite o número de telefone';

  @override
  String unblockedDisplay(String display) {
    return 'Desbloqueado $display';
  }

  @override
  String get couldNotUnblockNumber => 'Não foi possível desbloquear o número';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloqueado • $matched correspondido';
  }

  @override
  String get contactsPermissionMissing =>
      'Permissão de contatos ausente. Toque para corrigir.';

  @override
  String get noBlockedNumbers => 'Nenhum número bloqueado';

  @override
  String get unknownContact => 'Contato desconhecido';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get permissionNeeded => 'Permissão necessária';

  @override
  String get grantPhonePermission =>
      'Conceda permissão ao telefone para ver seu histórico de chamadas.';

  @override
  String get grantContactsPermission =>
      'Conceda permissão aos contatos para ver seu catálogo de endereços.';

  @override
  String get openSettings => 'Abra Configurações';

  @override
  String get tryAgain => 'Tente novamente';

  @override
  String get couldNotLoadContacts => 'Não foi possível carregar os contatos';

  @override
  String get contactsLoadError => 'Algo deu errado ao ler sua agenda.';

  @override
  String get noContactsFound => 'Nenhum contato encontrado';

  @override
  String get contactsEmptySubtitle =>
      'Os contatos do seu dispositivo aparecerão aqui.';

  @override
  String get searchContacts => 'Pesquisar contatos…';

  @override
  String get searchRecentCalls => 'Pesquisar chamadas recentes';

  @override
  String get fromContacts => 'Dos contatos';

  @override
  String get recentsSearchSection => 'Pesquisa recente';

  @override
  String get recentsSearchShowContacts => 'Mostrar contatos na pesquisa';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Ao pesquisar Recentes, mostre também as pessoas correspondentes do seu catálogo de endereços abaixo dos resultados do histórico de chamadas.';

  @override
  String get showMailSyncedContacts =>
      'Mostrar contactos sincronizados com o correio';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Incluir pessoas adicionadas a partir do e-mail sem número de telefone.';

  @override
  String get voiceSearch => 'Pesquisa por voz';

  @override
  String get createNewContact => 'Criar novo contato';

  @override
  String callError(String error) {
    return 'Erro de chamada: $error';
  }

  @override
  String get noRecentCalls => 'Nenhuma chamada recente';

  @override
  String get callHistoryEmpty => 'Seu histórico de chamadas aparecerá aqui.';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String get frequentlyContactedHeader => 'Contactado com frequência';

  @override
  String get recentHistory => 'História recente';

  @override
  String get noFavouritesRecentsHint =>
      'Ainda não há favoritos. Marque um contato com estrela, mantenha uma chamada pressionada ou use a guia Favoritos.';

  @override
  String get copyNumber => 'Copiar número';

  @override
  String get editNumberBeforeCall => 'Editar número antes de ligar';

  @override
  String get removeFromFavourites => 'Remover dos favoritos';

  @override
  String get addToFavourites => 'Adicionar aos favoritos';

  @override
  String get blockNumberQuestion => 'Número do bloco?';

  @override
  String blockNumberConfirm(String number) {
    return 'Você não receberá mais chamadas ou mensagens de texto de $number.';
  }

  @override
  String get blocked => 'Bloqueado';

  @override
  String get couldNotBlock => 'Não foi possível bloquear';

  @override
  String get contactNotOnDevice => 'Contato não salvo neste dispositivo';

  @override
  String get unblocked => 'Desbloqueado';

  @override
  String get numberCopied => 'Número copiado';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get showAllTimes => 'Mostrar todos os horários';

  @override
  String mostRecent(String time) {
    return 'Mais recentes · $time';
  }

  @override
  String get videoCall => 'Videochamada';

  @override
  String get couldNotPlaceVideoCall => 'Não foi possível fazer videochamada';

  @override
  String get message => 'Mensagem';

  @override
  String get couldNotOpenMessaging =>
      'Não foi possível abrir o aplicativo de mensagens';

  @override
  String get history => 'História';

  @override
  String get viewContact => 'Ver contato';

  @override
  String get addToContact => 'Adicionar ao contato';

  @override
  String get callTypeMissed => 'Perdido';

  @override
  String get callTypeRejected => 'Rejeitado';

  @override
  String get callTypeIncoming => 'Entrada';

  @override
  String get callTypeOutgoing => 'Extrovertido';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get justNow => 'Agora mesmo';

  @override
  String minutesAgo(int count) {
    return '$count minutos atrás';
  }

  @override
  String hoursAgo(int count) {
    return '$count horas atrás';
  }

  @override
  String get filterAll => 'Todos';

  @override
  String get filterMissed => 'Perdido';

  @override
  String get filterContacts => 'Contatos';

  @override
  String get filterNonContacts => 'Não-contatos';

  @override
  String get iconUpdated =>
      'Ícone atualizado. Sua tela inicial pode demorar um pouco para atualizar.';

  @override
  String get iconSavedRelease =>
      'Escolha salva. O ícone da tela inicial é atualizado nas versões de lançamento.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Não foi possível alterar o ícone: $error';
  }

  @override
  String get launcherClassicBlack => 'Clássico (preto)';

  @override
  String get launcherLight => 'Luz';

  @override
  String get launcherNothingRed => 'Nada vermelho';

  @override
  String get launcherNothingBlue => 'Nothing azul';

  @override
  String get launcherNothingGreen => 'Nothing verde';

  @override
  String get launcherSolidGreen => 'Verde sólido';

  @override
  String get launcherSolidBlue => 'Azul sólido';

  @override
  String get launcherDarkGrey => 'Cinza escuro';

  @override
  String get launcherCream => 'Creme';

  @override
  String get launcherRetroPhone => 'Telefone retrô';

  @override
  String get launcherRetroPhoneLight => 'Telefone retrô (leve)';

  @override
  String get voiceSearchUnavailable =>
      'A pesquisa por voz não está disponível neste dispositivo.';

  @override
  String voiceSearchFailed(String error) {
    return 'Falha na pesquisa por voz: $error';
  }

  @override
  String get customColor => 'Personalizado';

  @override
  String get selectColor => 'Selecione a cor';

  @override
  String get reset => 'Reiniciar';

  @override
  String get simPickerTitle => 'Escolha o SIM';

  @override
  String get simChooseForCall => 'Escolha SIM para esta chamada';

  @override
  String get defaultSimAsk => 'Pergunte sempre';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Detalhes de contato';

  @override
  String get call => 'Chamar';

  @override
  String get share => 'Compartilhar';

  @override
  String get favourite => 'Favorito';

  @override
  String get unfavourite => 'Não favorito';

  @override
  String get blockContact => 'Bloquear contato';

  @override
  String get unblockContact => 'Desbloquear contato';

  @override
  String get deleteContact => 'Excluir contato';

  @override
  String get phone => 'Telefone';

  @override
  String get email => 'E-mail';

  @override
  String get ringtone => 'Toque';

  @override
  String get defaultRingtone => 'Padrão';

  @override
  String get simForContact => 'SIM para este contato';

  @override
  String get callHistoryTitle => 'Histórico de chamadas';

  @override
  String get noCallsWithNumber => 'Não há chamadas com este número';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animação de glifo';

  @override
  String get inCallGlyphAnimationStyle => 'Animação de glifo na chamada';

  @override
  String get recordsOff => 'Desligado';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'SIM padrão';

  @override
  String get nothingPhoneOnly => 'Nada Somente telefone';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Os recursos do Glyph requerem um Nothing Phone';

  @override
  String get custom => 'Personalizado';

  @override
  String presetColorHex(String hex) {
    return 'Predefinido · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Personalizado · $hex';
  }

  @override
  String get oneContact => '1 contato';

  @override
  String upToContacts(int count) {
    return 'Até $count contatos';
  }

  @override
  String get answerButtonTapSubtitle => 'Toque no botão para responder';

  @override
  String get filterCalls => 'Filtrar chamadas';

  @override
  String get filterTooltip => 'Filtro';

  @override
  String get settingsTooltip => 'Configurações';

  @override
  String get filterAllSubtitle => 'Registro de chamadas inteiro';

  @override
  String get filterMissedSubtitle => 'Perdido e rejeitado';

  @override
  String get filterContactsSubtitle =>
      'Chamadas correspondentes a um contato salvo';

  @override
  String get filterNonContactsSubtitle => 'Números que não estão na sua agenda';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Chamada em andamento: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM padrão para chamadas';

  @override
  String get blinkInterval => 'Intervalo de piscada';

  @override
  String get close => 'Fechar';

  @override
  String get frequentlyContactedInfoBody =>
      'Mostra os números de telefone mais chamados na parte superior da guia Recentes, com base em quantas chamadas recebidas, efetuadas, perdidas ou rejeitadas você recebeu com cada número no período escolhido.\n\nNúmero de registros: defina como 0 para desligar. Use de 1 a 20 para mostrar esse número de contatos principais.\n\nO período de tempo se aplica somente quando pelo menos um contato é mostrado.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count luzes, ${ms}ms velocidade';
  }

  @override
  String get deleteContactQuestion => 'Excluir contato?';

  @override
  String get deleteContactBody =>
      'Este contato será excluído permanentemente do seu dispositivo.';

  @override
  String get blockContactQuestion => 'Bloquear contato?';

  @override
  String get unblockContactQuestion => 'Desbloquear contato?';

  @override
  String get blockContactBody =>
      'Você não receberá mais chamadas ou mensagens de texto deste contato.';

  @override
  String get unblockContactBody =>
      'Você começará a receber ligações e mensagens de texto deste contato.';

  @override
  String get contactBlocked => 'Contato bloqueado';

  @override
  String get contactUnblocked => 'Contato desbloqueado';

  @override
  String get noPhoneNumbersToBlock => 'Nenhum número de telefone para bloquear';

  @override
  String get simSameAsSystem => 'Igual ao sistema';

  @override
  String get simSameAsSystemSubtitle => 'Segue SIM padrão nas configurações';

  @override
  String get simAskEveryTimeForContact =>
      'Sempre mostrar o seletor de SIM para este contato';

  @override
  String get ringtoneSetForContact =>
      'Toque definido globalmente para este contato';

  @override
  String get ringtoneClearedForContact =>
      'Toque de contato redefinido para o padrão';

  @override
  String get ringtoneSilent => 'Silencioso';

  @override
  String failedPickRingtone(String error) {
    return 'Falha ao escolher o toque: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Falha ao definir o toque: $error';
  }

  @override
  String genericError(String error) {
    return 'Erro: $error';
  }

  @override
  String get noCallHistoryFound => 'Nenhum histórico de chamadas encontrado';

  @override
  String get speedDialVoicemail => 'Discagem rápida: correio de voz';

  @override
  String shareContactSubject(String name) {
    return 'Contato: $name';
  }

  @override
  String get contactInfo => 'Informações de contato';

  @override
  String get dontAskAgainSim => 'Não pergunte novamente';

  @override
  String get simDontAskAgainSubtitle =>
      'Use este SIM como padrão (alteração nas configurações)';

  @override
  String get addContact => 'Adicionar contato';

  @override
  String get createContact => 'Criar contato';

  @override
  String get paste => 'Colar';

  @override
  String get clear => 'Claro';

  @override
  String get returnToCall => 'Voltar para ligar';

  @override
  String get numberOfRecordsTitle => 'Número de registros';

  @override
  String get recordsPickerSubtitle =>
      'Quantas entradas de contato frequente mostrar (0 = desativado)';

  @override
  String get torchInfoTitle => 'Tocha piscando';

  @override
  String get torchInfoBody =>
      'Pisca o flash da câmera durante chamadas recebidas, efetuadas ou em andamento. Independente de luzes Glyph.';

  @override
  String get glyphMapTitle => 'Layout de glifo';

  @override
  String get glyphMapBody =>
      'Nada de zonas de LED Glyph do Phone 1. As animações de saída e de chamada usam esses canais.';

  @override
  String get answerMethodTitle => 'Método de resposta';

  @override
  String get glyphOutgoingCallStyleTitle => 'Estilo de chamada de saída';

  @override
  String get glyphInCallAnimationTitle => 'Animação de glifo na chamada';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Lanterna de chamada recebida';

  @override
  String get torchOutgoingTitle => 'Tocha de chamada de saída';

  @override
  String get torchOngoingTitle => 'Tocha de chamada em andamento';

  @override
  String get timePeriodTitle => 'Período de tempo';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Excluir esta chamada do histórico?';

  @override
  String get confirmDeleteAllCalls =>
      'Excluir todas as chamadas com este número?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Envie uma mensagem';

  @override
  String get addToExistingContactAction => 'Adicionar a um contato';

  @override
  String get mobileLabel => 'Móvel';

  @override
  String get callingSimForContactTitle => 'Chamando SIM para este contato';

  @override
  String get contactSettings => 'Configurações de contato';

  @override
  String get setCallingSim => 'Definir chamada do SIM';

  @override
  String get contactRingtone => 'Toque de contato';

  @override
  String get shareContact => 'Compartilhar contato';

  @override
  String get blockNumbers => 'Bloquear números';

  @override
  String get unblockNumbers => 'Desbloquear números';

  @override
  String get connectedApps => 'Aplicativos conectados';

  @override
  String get simNotSet => 'Não definido';

  @override
  String get ringtoneDefault => 'Padrão';

  @override
  String get customRingtone => 'Personalizado';

  @override
  String get aboutSection => 'Sobre';

  @override
  String get aboutFeedbackSection => 'Sobre e comentários';

  @override
  String get aboutDescription =>
      'Nada Dialer é de código aberto. Se você é um desenvolvedor, pode explorar o código e contribuir.';

  @override
  String get aboutViewSource => 'Ver no GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Não foi possível abrir o link';

  @override
  String get reviewSection => 'Análise';

  @override
  String get reviewDescription =>
      'Gostando do Nada Dialer? Sua classificação no Google Play ajuda outras pessoas a encontrar o aplicativo.';

  @override
  String get reviewRateOnPlay => 'Avalie no Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Abre a listagem da Play Store';

  @override
  String get reviewCouldNotOpen => 'Não foi possível abrir o Google Play';

  @override
  String get breathSpeed => 'Velocidade da respiração';

  @override
  String get breathSpeedBlinkHint =>
      'Inferior = Piscar, Superior = Respiração Lenta';

  @override
  String get speedSliderHint => 'Inferior = mais rápido, superior = mais lento';

  @override
  String get swatchDefault => 'Padrão';

  @override
  String get customAccentColorPicker => 'Cor de destaque personalizada';

  @override
  String get customLightBackgroundPicker => 'Fundo claro personalizado';

  @override
  String get customDarkBackgroundPicker => 'Fundo escuro personalizado';

  @override
  String get customCallBackgroundPicker =>
      'Plano de fundo de chamada personalizado';

  @override
  String get ongoingCallStyleTitle => 'Estilo de chamada contínua';

  @override
  String get glyphMapUnavailable => 'Mapa de glifos indisponível';

  @override
  String get animationDelayRange => 'Atraso de animação (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Atraso de animação (0,1s - 10s)';

  @override
  String get inCallMute => 'Mudo';

  @override
  String get inCallKeypad => 'Teclado';

  @override
  String get inCallSpeaker => 'Palestrante';

  @override
  String get inCallMore => 'Mais';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefone';

  @override
  String get inCallAddCall => 'Adicionar chamada';

  @override
  String get inCallChangeSim => 'Alterar cartão SIM';

  @override
  String get inCallDecline => 'Declínio';

  @override
  String get inCallAnswer => 'Responder';

  @override
  String get inCallMessage => 'Mensagem';

  @override
  String get inCallCalling => 'Chamando…';

  @override
  String get inCallIncoming => 'Chamada recebida';

  @override
  String get inCallSelectSim => 'Selecione SIM…';

  @override
  String get inCallSwitchingSim => 'Trocando SIM…';

  @override
  String get inCallCallEnded => 'Chamada encerrada';

  @override
  String inCallCallingVia(String sim) {
    return 'Ligando via $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Ligando via <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Escolha SIM para esta chamada';

  @override
  String get inCallDragAnswerDecline =>
      'Arraste para a direita para responder · Arraste para a esquerda para recusar';

  @override
  String inCallMobileNumber(String number) {
    return 'Celular $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (atual)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Ligue via <b>$sim</b> de';
  }

  @override
  String get inCallCallFrom => 'Ligar de';

  @override
  String get inCallUnknown => 'Desconhecido';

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
  String get selectContactRingtone => 'Selecione o toque do contato';

  @override
  String get speakToSearchPrompt => 'Fale para pesquisar';

  @override
  String get phonePermissionRequired => 'É necessária permissão de telefone';

  @override
  String callFailed(String error) {
    return 'Falha na chamada: $error';
  }

  @override
  String get callPermissionDenied => 'Permissão de chamada negada';

  @override
  String get alreadyDefaultDialer => 'Já definido como discador padrão';

  @override
  String get resetCustomization => 'Redefinir personalização';

  @override
  String get resetCustomizationSubtitle =>
      'Restaurar as configurações selecionadas para os padrões';

  @override
  String get resetCustomizationInfoTitle => 'O que é redefinido';

  @override
  String get resetCustomizationInfoBody =>
      'Eles retornam aos seus padrões:\n\n• Idioma (padrão do dispositivo)\n• Cores de tema, plano de fundo, destaque e plano de fundo da chamada\n• Fontes e ícone do aplicativo\n• Cores e estilos do emblema do SIM\n• Método de resposta\n• Tocha piscando durante chamadas\n• Chamadas de glifo e animações de chamada\n• Contatos frequentes (contagem e período de tempo)\n\nNão alterado: SIM padrão, números bloqueados, pesquisa recente e favoritos.';

  @override
  String get resetCustomizationConfirmTitle => 'Redefinir personalização?';

  @override
  String get resetCustomizationConfirmBody =>
      'As configurações selecionadas retornarão aos seus padrões. SIM padrão, números bloqueados, recentes e favoritos permanecem como estão.';

  @override
  String get resetCustomizationDone =>
      'Configurações redefinidas para os padrões';

  @override
  String get defaultDialerTitle => 'DEFINIR COMO\nPREDEFINIDA';

  @override
  String get defaultDialerBody =>
      'Para utilizar o Nothing Dialer, tem de o definir como aplicação de telefone predefinida. Isto permite gerir chamadas, ver o histórico e usar animações Glyph.';

  @override
  String get defaultDialerButton => 'DEFINIR COMO PREDEFINIDA';

  @override
  String get appIconPickerTitle => 'Ícone da aplicação';

  @override
  String get iconUpdatedApplied =>
      'Ícone atualizado. O ecrã inicial pode demorar um momento a atualizar.';

  @override
  String get iconUpdatedSaved =>
      'Escolha guardada. O ícone do ecrã inicial é atualizado nas compilações de lançamento.';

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
    return '$count chamadas no período selecionado';
  }

  @override
  String get notifChannelOngoingCalls => 'Chamadas em curso';

  @override
  String get notifChannelIncomingCalls => 'Chamadas recebidas';

  @override
  String get notifChannelMissedCalls => 'Chamadas não atendidas';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Chamada recebida de $number';
  }

  @override
  String get notifTapToReturn => 'Toque para regressar à chamada';

  @override
  String get inCallUnmute => 'Ativar som';

  @override
  String get inCallEnd => 'Terminar';

  @override
  String get missedCallSingle => 'Chamada não atendida';

  @override
  String missedCallCount(int count) {
    return '$count chamadas não atendidas';
  }

  @override
  String get missedCallBack => 'Devolver chamada';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Conceda permissão de telefone para devolver a chamada';

  @override
  String get nativeCannotPlaceCall => 'Não é possível efetuar a chamada';

  @override
  String get nativeCallFailedGeneric => 'A chamada falhou';

  @override
  String get quickReplyInClass => 'Na aula';

  @override
  String get quickReplyCallBack => 'Ligo de volta.';

  @override
  String get quickReplyCallLater => 'Ligo mais tarde.';

  @override
  String get quickReplyInBus => 'No autocarro';

  @override
  String get quickReplyWriteOwn => 'Escrever a sua...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Não existe nenhum reconhecedor de voz instalado neste dispositivo. Instale a aplicação Google ou ative o Device Speech Services.';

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

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'Nada discador';

  @override
  String get settings => 'Configurações';

  @override
  String get settingsSearchHint => 'Configurações de pesquisa';

  @override
  String get settingsSearchNoResults => 'Nenhuma configuração encontrada';

  @override
  String get general => 'Geral';

  @override
  String get appearanceSection => 'Aparência';

  @override
  String get inCallScreenSection => 'Tela de chamada';

  @override
  String get simAndCallsSection => 'SIM e chamadas';

  @override
  String get callListsSection => 'Listas de chamadas';

  @override
  String get contactsAndRecentsSection => 'Contatos e recentes';

  @override
  String get glyphCallingSection => 'Glifo – chamando';

  @override
  String get glyphOngoingSection => 'Glifo – durante a chamada';

  @override
  String get torchIncomingGroup => 'Entrada';

  @override
  String get torchOutgoingGroup => 'Saída';

  @override
  String get torchDuringCallGroup => 'Durante a chamada';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Padrão do sistema';

  @override
  String get themeLight => 'Luz';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeFollowSystem => 'Siga as configurações do sistema';

  @override
  String get themeAlwaysLight => 'Sempre use tema claro';

  @override
  String get themeAlwaysDark => 'Sempre use tema escuro';

  @override
  String get language => 'Idioma';

  @override
  String get languageDeviceDefault => 'Padrão do dispositivo';

  @override
  String get languagePickerTitle => 'Linguagem';

  @override
  String get languageSearchHint => 'Idiomas de pesquisa';

  @override
  String get font => 'Fonte';

  @override
  String get fontSystem => 'Padrão do sistema';

  @override
  String get fontNdot => 'Nada (NDot)';

  @override
  String get fontSerif => 'Robô Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Algumas fontes não incluem todos os sistemas de escrita. Baixe este pacote para que todos os idiomas sejam exibidos corretamente.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Estas fontes já foram baixadas neste dispositivo.';

  @override
  String get fontNotoDownload => 'Fontes multilíngues';

  @override
  String get fontNotoDownloading => 'Baixando…';

  @override
  String get fontNotoReady => 'Baixado';

  @override
  String get fontNotoDownloadFailed =>
      'Falha no download da fonte. Verifique sua conexão e tente novamente.';

  @override
  String get fontNotoUseAfterDownload =>
      'Baixe fontes multilíngues para suporte completo a idiomas';

  @override
  String get fontPickerTitle => 'Fonte';

  @override
  String get fontPreviewSample => 'Nada discador';

  @override
  String get fontAppWide => 'Fonte do aplicativo';

  @override
  String get fontApplyTo => 'Candidatar-se a';

  @override
  String get fontApplyEntireApp => 'Aplicativo inteiro';

  @override
  String get fontApplyEntireAppSubtitle =>
      'A mesma fonte em todos os lugares, inclusive na chamada';

  @override
  String get fontApplyTitlesOnly => 'Títulos e cabeçalhos';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Somente títulos grandes e cabeçalhos de seção';

  @override
  String get fontApplyCustomize => 'Personalizar';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Escolha a fonte por tela e tipo de texto';

  @override
  String get fontCustomizeSection => 'Personalizar por tela';

  @override
  String get fontCustomizeScreenHint =>
      'Escolha uma fonte para cada estilo de texto. Os estilos inalterados usam a fonte do aplicativo acima.';

  @override
  String get fontResetScreen => 'Redefinir';

  @override
  String get fontUsesAppDefault => 'Igual à fonte do aplicativo';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Estilos personalizados $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'Chamadas e pessoas';

  @override
  String get fontCustomizeGroupDialer => 'Discador';

  @override
  String get fontCustomizeGroupApp => 'Aplicativo e sistema';

  @override
  String get fontCustomizeEditScreens => 'Editar fontes por tela';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Toque em uma tela e ajuste os estilos de texto';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Telas $count personalizadas';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fonte para $role';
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
  String get fontRolePageTitle => 'Título da página';

  @override
  String get fontRoleSectionHeader => 'Cabeçalho da seção';

  @override
  String get fontRolePrimary => 'Texto principal';

  @override
  String get fontRoleSecondary => 'Texto secundário';

  @override
  String get fontRoleButton => 'Botões';

  @override
  String get fontRoleDialKey => 'Teclas do teclado';

  @override
  String get fontSurfaceRecents => 'Recentes';

  @override
  String get fontSurfaceContacts => 'Contatos';

  @override
  String get fontSurfaceSettings => 'Configurações';

  @override
  String get fontSurfaceDialpad => 'Teclado de discagem';

  @override
  String get fontSurfaceShell => 'Navegação';

  @override
  String get fontSurfaceDefaultDialer => 'Prompt de discador padrão';

  @override
  String get fontSurfaceFavourites => 'Favoritos';

  @override
  String get fontSurfaceBlocked => 'Números bloqueados';

  @override
  String get fontSurfaceContactDetail => 'Detalhes de contato';

  @override
  String get fontSurfaceCallHistory => 'Histórico de chamadas';

  @override
  String get fontSurfaceSheets => 'Planilhas e seletores';

  @override
  String get fontSurfaceInCall => 'Tela de chamada';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - aplicativo inteiro';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - apenas títulos';
  }

  @override
  String get fontSubtitleCustomize => 'Personalizado por tela';

  @override
  String get fontTextSizeSection => 'Tamanho do texto';

  @override
  String get fontTextSizeTitle => 'Títulos';

  @override
  String get fontTextSizeSubtitle => 'Legendas';

  @override
  String get fontTextSizeContent => 'Corpo do texto';

  @override
  String get fontTextSizeHint =>
      'O tamanho atual está no meio. Ajuste para menor ou maior conforme necessário.';

  @override
  String get fontTextSizeDefault => 'Padrão';

  @override
  String get fontTextSizeCustom => 'Tamanhos personalizados';

  @override
  String get fontTextSizeReset => 'Redefinir para o padrão';

  @override
  String get fontTextSizePreviewLabel => 'Visualização';

  @override
  String get background => 'Fundo';

  @override
  String get accent => 'Sotaque';

  @override
  String get lightBackground => 'Fundo claro';

  @override
  String get lightAccent => 'Sotaque leve';

  @override
  String get darkBackground => 'Fundo escuro';

  @override
  String get darkAccent => 'Sotaque escuro';

  @override
  String get callBackground => 'Plano de fundo da chamada';

  @override
  String get contactPhotos => 'Fotos de contato';

  @override
  String get contactPhotoDisplayMode => 'Modo de exibição';

  @override
  String get contactPhotoModeOff => 'Desligado';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Mostrar apenas as iniciais, sem fotos de contato';

  @override
  String get contactPhotoModeAvatar => 'avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Mostrar fotos cortadas em uma forma em listas e chamadas';

  @override
  String get contactPhotoModeFullscreen => 'Tela inteira';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Use a foto do contato como plano de fundo nas telas de detalhes e de chamada';

  @override
  String get contactPhotoFullscreenPlacementSection =>
      'Posição do plano de fundo';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Tela cheia';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'A foto preenche toda a tela atrás do conteúdo';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Área superior';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Foto na metade superior, menos zoom, rosto mais visível';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Centro';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Foto centralizada verticalmente na tela';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Área inferior';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Foto na metade inferior da tela';

  @override
  String get contactAvatarShape => 'Forma de avatar';

  @override
  String get contactAvatarShapeSubtitle =>
      'Forma usada para avatares em contatos, favoritos e na tela de chamada';

  @override
  String get contactAvatarShapeCircle => 'Círculo';

  @override
  String get contactAvatarShapeRoundedSquare => 'Quadrado arredondado';

  @override
  String get contactAvatarShapeSquircle => 'Esquilo';

  @override
  String get contactAvatarShapeDiamond => 'Diamante';

  @override
  String get contactAvatarShapeHexagon => 'Hexágono';

  @override
  String get contactAvatarShapeOctagon => 'Octógono';

  @override
  String get contactAvatarShapeStar => 'Estrela';

  @override
  String get contactAvatarShapeShield => 'Escudo';

  @override
  String get contactAvatarShapePentagon => 'Pentágono';

  @override
  String get recentsContactPhotosSection => 'Recentes';

  @override
  String get recentsShowContactPhotos => 'Mostrar fotos em Recentes';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Exiba fotos de contato na tela Recentes. Desativado por padrão.';

  @override
  String get recentsAvatarShape => 'Formato de avatar recente';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma usada apenas para avatares na tela Recentes';

  @override
  String get contactAvatarSize => 'Tamanho do avatar do contato';

  @override
  String get contactAvatarSizeSubtitle =>
      'Tamanho dos avatares em Contatos, Favoritos e detalhes do contato';

  @override
  String get recentsAvatarSize => 'Tamanho do avatar em Recentes';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Tamanho dos avatares na lista Recentes';

  @override
  String get openDialpadOnLaunch => 'Abrir discador ao iniciar';

  @override
  String get openDialpadOnLaunchSubtitle => 'Mostrar o discador ao abrir o app';

  @override
  String get dialpadDeleteButton => 'Botão apagar';

  @override
  String get dialpadDeleteColorDefault => 'Cor do tema';

  @override
  String get dialpadDeleteSize => 'Tamanho';

  @override
  String get customDialpadDeletePicker => 'Cor do botão apagar';

  @override
  String get contactPhotoPreviewContacts => 'Contatos';

  @override
  String get contactPhotoPreviewRecents => 'Recentes';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotos mostradas em contatos e recentes';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotos apenas em contatos – Recentes mostra as iniciais';

  @override
  String get contactPhotoPickFromGallery => 'Escolha na galeria';

  @override
  String get contactPhotoRemove => 'Remover foto';

  @override
  String get contactPhotoUpdated => 'Foto do contato atualizada';

  @override
  String get contactPhotoRemoved => 'Foto do contato removida';

  @override
  String get contactPhotoPickError =>
      'Não foi possível atualizar a foto do contato';

  @override
  String get contactPhotoCropTitle => 'Cortar foto';

  @override
  String get contactPhotoCropDone => 'Concluído';

  @override
  String get contactPhotoCropCancel => 'Cancelar';

  @override
  String get appIcon => 'Ícone do aplicativo';

  @override
  String get answerMethod => 'Método de resposta';

  @override
  String get answerSlide => 'Deslize para responder';

  @override
  String get answerSlideSubtitle =>
      'Deslize para a esquerda/direita na barra, como o Google Phone';

  @override
  String get answerButton => 'Toque de botão';

  @override
  String get answerButtonSubtitle => 'Toque nos botões atender ou recusar';

  @override
  String get answerHuawei => 'Estilo Huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Arraste o círculo até o telefone verde para atender';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei – arraste para verde/vermelho';

  @override
  String get answerWithVolumeKey => 'Tecla de atendimento';

  @override
  String get answerWithVolumeKeySubtitle =>
      'As teclas de volume atendem uma chamada recebida';

  @override
  String get endCallWithPowerKey => 'Tecla para encerrar chamada';

  @override
  String get endCallWithPowerKeySubtitle =>
      'O botão liga/desliga recusa uma chamada recebida ou encerra a chamada atual';

  @override
  String get calling => 'Chamando';

  @override
  String get callDisplay => 'Exibição de chamada';

  @override
  String get callDisplaySubtitleDefault => 'Mostrar nome e número';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nome apenas na entrada';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nome apenas na saída';

  @override
  String get callDisplaySubtitleNameOnlyInCall =>
      'Nome apenas durante a chamada';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM oculto na entrada';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM oculto na saída';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM oculto durante chamada';

  @override
  String get incomingUi => 'Chamada recebida';

  @override
  String get incomingUiSubtitleDefault =>
      'Tela cheia quando bloqueado e desbloqueado';

  @override
  String get incomingUiSheetTitle => 'Chamada recebida';

  @override
  String get incomingUiWhenLocked => 'Quando o telefone está bloqueado';

  @override
  String get incomingUiWhenUnlocked => 'Na tela inicial ou em outros apps';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Enquanto você está no Nothing Dialer, as chamadas recebidas usam um cartão no app. O pop-up do sistema é usado na tela inicial ou em outros apps.';

  @override
  String get incomingUiStyleFullscreen => 'Tela cheia';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Responder sobre a tela de bloqueio ou o app atual';

  @override
  String get incomingUiStylePopup => 'Pop-up';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Cartão superior com atender e recusar';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Tela cheia na tela de bloqueio';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'O Android precisa permitir notificações em tela cheia para o Nothing Dialer, caso contrário as chamadas não cobrirão a tela de bloqueio.';

  @override
  String get incomingUiFullScreenPermissionAction =>
      'Permitir nas Configurações';

  @override
  String get callDisplaySheetTitle => 'Exibição de chamada';

  @override
  String get callDisplayHideNumberSection => 'Ocultar número';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Apenas para contatos salvos. Números desconhecidos ainda mostram o número.';

  @override
  String get callDisplayHideSimSection => 'Ocultar chamada do SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Chamadas recebidas';

  @override
  String get callDisplayHideNumberOutgoing => 'Chamadas efetuadas';

  @override
  String get callDisplayHideNumberInCall => 'Durante a chamada';

  @override
  String get callDisplayHideSimIncoming => 'Chamadas recebidas';

  @override
  String get callDisplayHideSimOutgoing => 'Chamadas efetuadas';

  @override
  String get callDisplayHideSimInCall => 'Durante a chamada';

  @override
  String get defaultSim => 'SIM padrão';

  @override
  String get simIconColor => 'Cores dos ícones do SIM';

  @override
  String simIconColorFor(String label) {
    return 'Cor do ícone $label';
  }

  @override
  String get simIconColorSubtitle => 'Selo no histórico de chamadas';

  @override
  String get simIconColorDefault => 'Padrão do tema';

  @override
  String get simIconStyleOutline => 'Esboço';

  @override
  String get simIconStyleFill => 'Preencher';

  @override
  String get simIconStyleSection => 'Estilo';

  @override
  String get simIconBadgeColor => 'Cor';

  @override
  String get customSimIconColorPicker => 'Cor personalizada do ícone do SIM';

  @override
  String get askEveryTime => 'Pergunte sempre';

  @override
  String get askEveryTimeSubtitle =>
      'Mostrar seletor de SIM antes de cada chamada';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Nenhum cartão SIM encontrado';

  @override
  String couldNotLoadSims(String error) {
    return 'Não foi possível carregar os SIMs: $error';
  }

  @override
  String get allFavourites => 'Todos os favoritos';

  @override
  String get allFavouritesSubtitle => 'Reordenar, remover e adicionar contatos';

  @override
  String get blockedNumbers => 'Números bloqueados';

  @override
  String get blockedNumbersSubtitle => 'Ver e desbloquear números';

  @override
  String get soundsAndVibration => 'Sons e vibração';

  @override
  String get soundsAndVibrationSubtitle =>
      'Toque, vibração, tons do teclado de discagem';

  @override
  String couldNotOpenSettings(String error) {
    return 'Não foi possível abrir as configurações: $error';
  }

  @override
  String get frequentlyContacted => 'Contactado com frequência';

  @override
  String get numberOfRecords => 'Número de registros';

  @override
  String get timePeriod => 'Período de tempo';

  @override
  String get periodLast24Hours => 'Últimas 24 horas';

  @override
  String get periodLast24HoursSubtitle => 'Chamadas do dia anterior';

  @override
  String get periodLast7Days => 'Últimos 7 dias';

  @override
  String get periodLast7DaysSubtitle => 'Chamadas da semana passada';

  @override
  String get periodLast30Days => 'Últimos 30 dias';

  @override
  String get periodLast30DaysSubtitle => 'Chamadas do mês passado';

  @override
  String get periodLast12Months => 'Últimos 12 meses';

  @override
  String get periodLast12MonthsSubtitle => 'Chamadas do ano passado';

  @override
  String get periodAllTime => 'Todo o tempo';

  @override
  String get periodAllTimeSubtitle => 'Todo o histórico de chamadas';

  @override
  String get frequentMaxOff => 'Desligado';

  @override
  String frequentMaxCount(int count) {
    return '$count contatos';
  }

  @override
  String get torchBlink => 'Piscar da tocha';

  @override
  String get torchIncomingCall => 'Lanterna de chamada recebida';

  @override
  String get torchOutgoingCall => 'Tocha de chamada de saída';

  @override
  String get torchOngoingCall => 'Tocha de chamada em andamento';

  @override
  String get torchIncomingInterval => 'Intervalo de intermitência de entrada';

  @override
  String get torchOutgoingInterval => 'Intervalo de intermitência de saída';

  @override
  String get torchOngoingInterval => 'Intervalo de intermitência contínuo';

  @override
  String get torchOff => 'Desligado';

  @override
  String get torchOffIncomingSubtitle => 'Nenhuma tocha enquanto toca';

  @override
  String get torchOffOutgoingSubtitle => 'Sem tocha durante a discagem';

  @override
  String get torchOffOngoingSubtitle => 'Nenhuma tocha durante a chamada ativa';

  @override
  String get torchFixedInterval => 'Intervalo fixo';

  @override
  String get torchFixedIntervalSubtitle => 'Pisque a uma velocidade definida';

  @override
  String torchIntervalSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds pisca';
  }

  @override
  String get flashlightUnavailable =>
      'Lanterna não disponível neste dispositivo';

  @override
  String get glyphLights => 'Luzes de glifo';

  @override
  String get glyphCallingAnimation => 'Animação de chamada de glifo';

  @override
  String get glyphOngoingAnimation => 'Animação de chamada contínua de glifo';

  @override
  String get glyphNone => 'Nenhum';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Desative as luzes Glyph para chamadas efetuadas';

  @override
  String get glyphNoneInCallSubtitle =>
      'Desative as luzes Glyph enquanto estiver de plantão';

  @override
  String get glyphBreathProgress => 'Respiração e Progresso';

  @override
  String get glyphBreathProgressSubtitle =>
      'As luzes respiram enquanto a linha enche ao longo dos 65s';

  @override
  String get glyphAccumulate => 'Acumular';

  @override
  String get glyphAccumulateSubtitle => 'Acumulando animação nas luzes C1-C4';

  @override
  String get glyphSingle => 'Solteiro';

  @override
  String get glyphSingleSubtitle => 'Luz única movendo-se através de C1-C4';

  @override
  String get glyphBreath => 'Respiração';

  @override
  String get glyphBreathSubtitle => 'Escolha luzes e velocidade';

  @override
  String get glyphSteady => 'Estável';

  @override
  String get glyphSteadySubtitle => 'As luzes selecionadas permanecem acesas';

  @override
  String get breathSettings => 'Configurações de respiração';

  @override
  String get activeLights => 'Luzes ativas';

  @override
  String lightsCount(int count) {
    return '$count luzes';
  }

  @override
  String get speedSettings => 'Configurações de velocidade';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms de atraso';
  }

  @override
  String get durationAndSpeed => 'Duração e velocidade';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return 'Duração de ${duration}s, intervalo de ${interval}ms';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get done => 'Feito';

  @override
  String get save => 'Salvar';

  @override
  String get block => 'Bloquear';

  @override
  String get delete => 'Excluir';

  @override
  String get recents => 'Recentes';

  @override
  String get contacts => 'Contatos';

  @override
  String get hideFavouritesOnRecents => 'Ocultar favoritos em Recentes';

  @override
  String get showFavouritesOnRecents => 'Mostrar favoritos em Recentes';

  @override
  String get ongoingCall => 'Chamada em andamento';

  @override
  String get setAsDefaultTitle => 'DEFINIR COMO\nPADRÃO';

  @override
  String get setAsDefaultBody =>
      'Para usar o Nothing Dialer, ele deve ser definido como seu aplicativo de telefone padrão. Isso permite que você gerencie chamadas, visualize o histórico e use animações Glyph.';

  @override
  String get setAsDefaultButton => 'DEFINIR COMO PADRÃO';

  @override
  String get nothingDialerBrand => 'NADA DISCADOR 1';

  @override
  String get favourites => 'Favoritos';

  @override
  String get addFavourite => 'Adicionar favorito';

  @override
  String get favouritesDrawerHint =>
      'Use o menu para adicionar contatos. Toque fora da gaveta ou deslize-a para fechá-la. Marque um contato a partir de seus detalhes ou mantenha uma chamada pressionada em Recentes.';

  @override
  String get menu => 'Menu';

  @override
  String get noFavouritesYet =>
      'Ainda não há favoritos.\nAbra o menu para adicionar um ou marcar um contato com estrela.';

  @override
  String get contactsPermissionNeeded => 'Permissão de contatos necessária';

  @override
  String get chooseContact => 'Escolha o contato';

  @override
  String get noPhone => 'Sem telefone';

  @override
  String get pickNumber => 'Escolha o número';

  @override
  String get contactHasNoPhone => 'Este contato não tem número de telefone';

  @override
  String get blockNumber => 'Número do bloco';

  @override
  String get enterPhoneNumber => 'Digite o número de telefone';

  @override
  String unblockedDisplay(String display) {
    return 'Desbloqueado $display';
  }

  @override
  String get couldNotUnblockNumber => 'Não foi possível desbloquear o número';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloqueado • $matched correspondido';
  }

  @override
  String get contactsPermissionMissing =>
      'Permissão de contatos ausente. Toque para corrigir.';

  @override
  String get noBlockedNumbers => 'Nenhum número bloqueado';

  @override
  String get unknownContact => 'Contato desconhecido';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get permissionNeeded => 'Permissão necessária';

  @override
  String get grantPhonePermission =>
      'Conceda permissão ao telefone para ver seu histórico de chamadas.';

  @override
  String get grantContactsPermission =>
      'Conceda permissão aos contatos para ver seu catálogo de endereços.';

  @override
  String get openSettings => 'Abra Configurações';

  @override
  String get tryAgain => 'Tente novamente';

  @override
  String get couldNotLoadContacts => 'Não foi possível carregar os contatos';

  @override
  String get contactsLoadError => 'Algo deu errado ao ler sua agenda.';

  @override
  String get noContactsFound => 'Nenhum contato encontrado';

  @override
  String get contactsEmptySubtitle =>
      'Os contatos do seu dispositivo aparecerão aqui.';

  @override
  String get searchContacts => 'Pesquisar contatos…';

  @override
  String get searchRecentCalls => 'Pesquisar chamadas recentes';

  @override
  String get fromContacts => 'Dos contatos';

  @override
  String get recentsSearchSection => 'Pesquisa recente';

  @override
  String get recentsSearchShowContacts => 'Mostrar contatos na pesquisa';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Ao pesquisar Recentes, mostre também as pessoas correspondentes do seu catálogo de endereços abaixo dos resultados do histórico de chamadas.';

  @override
  String get showMailSyncedContacts =>
      'Mostrar contatos sincronizados com o e-mail';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Incluir pessoas adicionadas do e-mail sem número de telefone.';

  @override
  String get voiceSearch => 'Pesquisa por voz';

  @override
  String get createNewContact => 'Criar novo contato';

  @override
  String callError(String error) {
    return 'Erro de chamada: $error';
  }

  @override
  String get noRecentCalls => 'Nenhuma chamada recente';

  @override
  String get callHistoryEmpty => 'Seu histórico de chamadas aparecerá aqui.';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String get frequentlyContactedHeader => 'Contactado com frequência';

  @override
  String get recentHistory => 'História recente';

  @override
  String get noFavouritesRecentsHint =>
      'Ainda não há favoritos. Marque um contato com estrela, mantenha uma chamada pressionada ou use a guia Favoritos.';

  @override
  String get copyNumber => 'Copiar número';

  @override
  String get editNumberBeforeCall => 'Editar número antes de ligar';

  @override
  String get removeFromFavourites => 'Remover dos favoritos';

  @override
  String get addToFavourites => 'Adicionar aos favoritos';

  @override
  String get blockNumberQuestion => 'Número do bloco?';

  @override
  String blockNumberConfirm(String number) {
    return 'Você não receberá mais chamadas ou mensagens de texto de $number.';
  }

  @override
  String get blocked => 'Bloqueado';

  @override
  String get couldNotBlock => 'Não foi possível bloquear';

  @override
  String get contactNotOnDevice => 'Contato não salvo neste dispositivo';

  @override
  String get unblocked => 'Desbloqueado';

  @override
  String get numberCopied => 'Número copiado';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get showAllTimes => 'Mostrar todos os horários';

  @override
  String mostRecent(String time) {
    return 'Mais recentes · $time';
  }

  @override
  String get videoCall => 'Videochamada';

  @override
  String get couldNotPlaceVideoCall => 'Não foi possível fazer videochamada';

  @override
  String get message => 'Mensagem';

  @override
  String get couldNotOpenMessaging =>
      'Não foi possível abrir o aplicativo de mensagens';

  @override
  String get history => 'História';

  @override
  String get viewContact => 'Ver contato';

  @override
  String get addToContact => 'Adicionar ao contato';

  @override
  String get callTypeMissed => 'Perdido';

  @override
  String get callTypeRejected => 'Rejeitado';

  @override
  String get callTypeIncoming => 'Entrada';

  @override
  String get callTypeOutgoing => 'Extrovertido';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get justNow => 'Agora mesmo';

  @override
  String minutesAgo(int count) {
    return '$count minutos atrás';
  }

  @override
  String hoursAgo(int count) {
    return '$count horas atrás';
  }

  @override
  String get filterAll => 'Todos';

  @override
  String get filterMissed => 'Perdido';

  @override
  String get filterContacts => 'Contatos';

  @override
  String get filterNonContacts => 'Não-contatos';

  @override
  String get iconUpdated =>
      'Ícone atualizado. Sua tela inicial pode demorar um pouco para atualizar.';

  @override
  String get iconSavedRelease =>
      'Escolha salva. O ícone da tela inicial é atualizado nas versões de lançamento.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Não foi possível alterar o ícone: $error';
  }

  @override
  String get launcherClassicBlack => 'Clássico (preto)';

  @override
  String get launcherLight => 'Luz';

  @override
  String get launcherNothingRed => 'Nada vermelho';

  @override
  String get launcherNothingBlue => 'Nothing azul';

  @override
  String get launcherNothingGreen => 'Nothing verde';

  @override
  String get launcherSolidGreen => 'Verde sólido';

  @override
  String get launcherSolidBlue => 'Azul sólido';

  @override
  String get launcherDarkGrey => 'Cinza escuro';

  @override
  String get launcherCream => 'Creme';

  @override
  String get launcherRetroPhone => 'Telefone retrô';

  @override
  String get launcherRetroPhoneLight => 'Telefone retrô (leve)';

  @override
  String get voiceSearchUnavailable =>
      'A pesquisa por voz não está disponível neste dispositivo.';

  @override
  String voiceSearchFailed(String error) {
    return 'Falha na pesquisa por voz: $error';
  }

  @override
  String get customColor => 'Personalizado';

  @override
  String get selectColor => 'Selecione a cor';

  @override
  String get reset => 'Reiniciar';

  @override
  String get simPickerTitle => 'Escolha o SIM';

  @override
  String get simChooseForCall => 'Escolha SIM para esta chamada';

  @override
  String get defaultSimAsk => 'Pergunte sempre';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Detalhes de contato';

  @override
  String get call => 'Chamar';

  @override
  String get share => 'Compartilhar';

  @override
  String get favourite => 'Favorito';

  @override
  String get unfavourite => 'Não favorito';

  @override
  String get blockContact => 'Bloquear contato';

  @override
  String get unblockContact => 'Desbloquear contato';

  @override
  String get deleteContact => 'Excluir contato';

  @override
  String get phone => 'Telefone';

  @override
  String get email => 'E-mail';

  @override
  String get ringtone => 'Toque';

  @override
  String get defaultRingtone => 'Padrão';

  @override
  String get simForContact => 'SIM para este contato';

  @override
  String get callHistoryTitle => 'Histórico de chamadas';

  @override
  String get noCallsWithNumber => 'Não há chamadas com este número';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animação de glifo';

  @override
  String get inCallGlyphAnimationStyle => 'Animação de glifo na chamada';

  @override
  String get recordsOff => 'Desligado';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'SIM padrão';

  @override
  String get nothingPhoneOnly => 'Nada Somente telefone';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Os recursos do Glyph requerem um Nothing Phone';

  @override
  String get custom => 'Personalizado';

  @override
  String presetColorHex(String hex) {
    return 'Predefinido · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Personalizado · $hex';
  }

  @override
  String get oneContact => '1 contato';

  @override
  String upToContacts(int count) {
    return 'Até $count contatos';
  }

  @override
  String get answerButtonTapSubtitle => 'Toque no botão para responder';

  @override
  String get filterCalls => 'Filtrar chamadas';

  @override
  String get filterTooltip => 'Filtro';

  @override
  String get settingsTooltip => 'Configurações';

  @override
  String get filterAllSubtitle => 'Registro de chamadas inteiro';

  @override
  String get filterMissedSubtitle => 'Perdido e rejeitado';

  @override
  String get filterContactsSubtitle =>
      'Chamadas correspondentes a um contato salvo';

  @override
  String get filterNonContactsSubtitle => 'Números que não estão na sua agenda';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Chamada em andamento: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM padrão para chamadas';

  @override
  String get blinkInterval => 'Intervalo de piscada';

  @override
  String get close => 'Fechar';

  @override
  String get frequentlyContactedInfoBody =>
      'Mostra os números de telefone mais chamados na parte superior da guia Recentes, com base em quantas chamadas recebidas, efetuadas, perdidas ou rejeitadas você recebeu com cada número no período escolhido.\n\nNúmero de registros: defina como 0 para desligar. Use de 1 a 20 para mostrar esse número de contatos principais.\n\nO período de tempo se aplica somente quando pelo menos um contato é mostrado.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count luzes, ${ms}ms velocidade';
  }

  @override
  String get deleteContactQuestion => 'Excluir contato?';

  @override
  String get deleteContactBody =>
      'Este contato será excluído permanentemente do seu dispositivo.';

  @override
  String get blockContactQuestion => 'Bloquear contato?';

  @override
  String get unblockContactQuestion => 'Desbloquear contato?';

  @override
  String get blockContactBody =>
      'Você não receberá mais chamadas ou mensagens de texto deste contato.';

  @override
  String get unblockContactBody =>
      'Você começará a receber ligações e mensagens de texto deste contato.';

  @override
  String get contactBlocked => 'Contato bloqueado';

  @override
  String get contactUnblocked => 'Contato desbloqueado';

  @override
  String get noPhoneNumbersToBlock => 'Nenhum número de telefone para bloquear';

  @override
  String get simSameAsSystem => 'Igual ao sistema';

  @override
  String get simSameAsSystemSubtitle => 'Segue SIM padrão nas configurações';

  @override
  String get simAskEveryTimeForContact =>
      'Sempre mostrar o seletor de SIM para este contato';

  @override
  String get ringtoneSetForContact =>
      'Toque definido globalmente para este contato';

  @override
  String get ringtoneClearedForContact =>
      'Toque de contato redefinido para o padrão';

  @override
  String get ringtoneSilent => 'Silencioso';

  @override
  String failedPickRingtone(String error) {
    return 'Falha ao escolher o toque: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Falha ao definir o toque: $error';
  }

  @override
  String genericError(String error) {
    return 'Erro: $error';
  }

  @override
  String get noCallHistoryFound => 'Nenhum histórico de chamadas encontrado';

  @override
  String get speedDialVoicemail => 'Discagem rápida: correio de voz';

  @override
  String shareContactSubject(String name) {
    return 'Contato: $name';
  }

  @override
  String get contactInfo => 'Informações de contato';

  @override
  String get dontAskAgainSim => 'Não pergunte novamente';

  @override
  String get simDontAskAgainSubtitle =>
      'Use este SIM como padrão (alteração nas configurações)';

  @override
  String get addContact => 'Adicionar contato';

  @override
  String get createContact => 'Criar contato';

  @override
  String get paste => 'Colar';

  @override
  String get clear => 'Claro';

  @override
  String get returnToCall => 'Voltar para ligar';

  @override
  String get numberOfRecordsTitle => 'Número de registros';

  @override
  String get recordsPickerSubtitle =>
      'Quantas entradas de contato frequente mostrar (0 = desativado)';

  @override
  String get torchInfoTitle => 'Tocha piscando';

  @override
  String get torchInfoBody =>
      'Pisca o flash da câmera durante chamadas recebidas, efetuadas ou em andamento. Independente de luzes Glyph.';

  @override
  String get glyphMapTitle => 'Layout de glifo';

  @override
  String get glyphMapBody =>
      'Nada de zonas de LED Glyph do Phone 1. As animações de saída e de chamada usam esses canais.';

  @override
  String get answerMethodTitle => 'Método de resposta';

  @override
  String get glyphOutgoingCallStyleTitle => 'Estilo de chamada de saída';

  @override
  String get glyphInCallAnimationTitle => 'Animação de glifo na chamada';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Lanterna de chamada recebida';

  @override
  String get torchOutgoingTitle => 'Tocha de chamada de saída';

  @override
  String get torchOngoingTitle => 'Tocha de chamada em andamento';

  @override
  String get timePeriodTitle => 'Período de tempo';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Excluir esta chamada do histórico?';

  @override
  String get confirmDeleteAllCalls =>
      'Excluir todas as chamadas com este número?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Envie uma mensagem';

  @override
  String get addToExistingContactAction => 'Adicionar a um contato';

  @override
  String get mobileLabel => 'Móvel';

  @override
  String get callingSimForContactTitle => 'Chamando SIM para este contato';

  @override
  String get contactSettings => 'Configurações de contato';

  @override
  String get setCallingSim => 'Definir chamada do SIM';

  @override
  String get contactRingtone => 'Toque de contato';

  @override
  String get shareContact => 'Compartilhar contato';

  @override
  String get blockNumbers => 'Bloquear números';

  @override
  String get unblockNumbers => 'Desbloquear números';

  @override
  String get connectedApps => 'Aplicativos conectados';

  @override
  String get simNotSet => 'Não definido';

  @override
  String get ringtoneDefault => 'Padrão';

  @override
  String get customRingtone => 'Personalizado';

  @override
  String get aboutSection => 'Sobre';

  @override
  String get aboutFeedbackSection => 'Sobre e comentários';

  @override
  String get aboutDescription =>
      'Nothing Dialer é código aberto. Se você é desenvolvedor, explore o código e contribua.';

  @override
  String get aboutViewSource => 'Ver no GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Não foi possível abrir o link';

  @override
  String get reviewSection => 'Avaliação';

  @override
  String get reviewDescription =>
      'Gostando do Nothing Dialer? Sua avaliação no Google Play ajuda outras pessoas a encontrar o app.';

  @override
  String get reviewRateOnPlay => 'Avaliar no Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Abre a página do app na Google Play';

  @override
  String get reviewCouldNotOpen => 'Não foi possível abrir o Google Play';

  @override
  String get breathSpeed => 'Velocidade da respiração';

  @override
  String get breathSpeedBlinkHint =>
      'Inferior = Piscar, Superior = Respiração Lenta';

  @override
  String get speedSliderHint => 'Inferior = mais rápido, superior = mais lento';

  @override
  String get swatchDefault => 'Padrão';

  @override
  String get customAccentColorPicker => 'Cor de destaque personalizada';

  @override
  String get customLightBackgroundPicker => 'Fundo claro personalizado';

  @override
  String get customDarkBackgroundPicker => 'Fundo escuro personalizado';

  @override
  String get customCallBackgroundPicker =>
      'Plano de fundo de chamada personalizado';

  @override
  String get ongoingCallStyleTitle => 'Estilo de chamada contínua';

  @override
  String get glyphMapUnavailable => 'Mapa de glifos indisponível';

  @override
  String get animationDelayRange => 'Atraso de animação (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Atraso de animação (0,1s - 10s)';

  @override
  String get inCallMute => 'Mudo';

  @override
  String get inCallKeypad => 'Teclado';

  @override
  String get inCallSpeaker => 'Alto-falante';

  @override
  String get inCallMore => 'Mais';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefone';

  @override
  String get inCallAddCall => 'Adicionar chamada';

  @override
  String get inCallChangeSim => 'Trocar SIM';

  @override
  String get inCallDecline => 'Recusar';

  @override
  String get inCallAnswer => 'Atender';

  @override
  String get inCallMessage => 'Mensagem';

  @override
  String get inCallCalling => 'Chamando…';

  @override
  String get inCallIncoming => 'Chamada recebida';

  @override
  String get inCallSelectSim => 'Selecionar SIM…';

  @override
  String get inCallSwitchingSim => 'Trocando SIM…';

  @override
  String get inCallCallEnded => 'Chamada encerrada';

  @override
  String inCallCallingVia(String sim) {
    return 'Chamando via $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Chamando via <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Escolher SIM para esta chamada';

  @override
  String get inCallDragAnswerDecline =>
      'Deslize para a direita para atender · esquerda para recusar';

  @override
  String inCallMobileNumber(String number) {
    return 'Celular $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label  (Atual)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Chamada via <b>$sim</b> de';
  }

  @override
  String get inCallCallFrom => 'Chamada de';

  @override
  String get inCallUnknown => 'Desconhecido';

  @override
  String get selectContactRingtone => 'Selecionar toque do contato';

  @override
  String get speakToSearchPrompt => 'Fale para pesquisar';

  @override
  String get phonePermissionRequired => 'Permissão de telefone necessária';

  @override
  String callFailed(String error) {
    return 'Falha na chamada: $error';
  }

  @override
  String get callPermissionDenied => 'Permissão de chamada negada';

  @override
  String get alreadyDefaultDialer => 'Já é o discador padrão';

  @override
  String get resetCustomization => 'Redefinir personalização';

  @override
  String get resetCustomizationSubtitle =>
      'Restaurar as configurações selecionadas para os padrões';

  @override
  String get resetCustomizationInfoTitle => 'O que é redefinido';

  @override
  String get resetCustomizationInfoBody =>
      'Eles retornam aos seus padrões:\n\n• Idioma (padrão do dispositivo)\n• Cores de tema, plano de fundo, destaque e plano de fundo da chamada\n• Fontes e ícone do aplicativo\n• Cores e estilos do emblema do SIM\n• Método de resposta\n• Tocha piscando durante chamadas\n• Chamadas de glifo e animações de chamada\n• Contatos frequentes (contagem e período de tempo)\n\nNão alterado: SIM padrão, números bloqueados, pesquisa recente e favoritos.';

  @override
  String get resetCustomizationConfirmTitle => 'Redefinir personalização?';

  @override
  String get resetCustomizationConfirmBody =>
      'As configurações selecionadas retornarão aos seus padrões. SIM padrão, números bloqueados, recentes e favoritos permanecem como estão.';

  @override
  String get resetCustomizationDone =>
      'Configurações redefinidas para os padrões';

  @override
  String get defaultDialerTitle => 'DEFINIR COMO\nPADRÃO';

  @override
  String get defaultDialerBody =>
      'Para usar o Nothing Dialer, ele precisa ser definido como seu app de telefone padrão. Isso permite gerenciar chamadas, ver o histórico e usar animações Glyph.';

  @override
  String get defaultDialerButton => 'DEFINIR COMO PADRÃO';

  @override
  String get appIconPickerTitle => 'Ícone do app';

  @override
  String get iconUpdatedApplied =>
      'Ícone atualizado. A tela inicial pode levar um momento para atualizar.';

  @override
  String get iconUpdatedSaved =>
      'Escolha salva. O ícone da tela inicial é atualizado nas versões de lançamento.';

  @override
  String get contactAvatarStyleNormal => 'Normal';

  @override
  String get contactAvatarStyleNothing => 'Estilo Nothing';

  @override
  String contactsCount(int count) {
    return '$count contatos';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count chamadas no período selecionado';
  }

  @override
  String get notifChannelOngoingCalls => 'Chamadas em andamento';

  @override
  String get notifChannelIncomingCalls => 'Chamadas recebidas';

  @override
  String get notifChannelMissedCalls => 'Chamadas perdidas';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Chamada recebida de $number';
  }

  @override
  String get notifTapToReturn => 'Toque para voltar à chamada';

  @override
  String get inCallUnmute => 'Ativar som';

  @override
  String get inCallEnd => 'Encerrar';

  @override
  String get missedCallSingle => 'Chamada perdida';

  @override
  String missedCallCount(int count) {
    return '$count chamadas perdidas';
  }

  @override
  String get missedCallBack => 'Ligar de volta';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Conceda permissão de telefone para ligar de volta';

  @override
  String get nativeCannotPlaceCall => 'Não foi possível fazer a chamada';

  @override
  String get nativeCallFailedGeneric => 'A chamada falhou';

  @override
  String get quickReplyInClass => 'Em aula';

  @override
  String get quickReplyCallBack => 'Eu ligo de volta.';

  @override
  String get quickReplyCallLater => 'Eu ligo mais tarde.';

  @override
  String get quickReplyInBus => 'No ônibus';

  @override
  String get quickReplyWriteOwn => 'Escrever sua própria...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Nenhum reconhecedor de voz instalado neste dispositivo. Instale o app Google ou ative o Device Speech Services.';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get appTitle => 'Nada discador';

  @override
  String get settings => 'Configurações';

  @override
  String get settingsSearchHint => 'Configurações de pesquisa';

  @override
  String get settingsSearchNoResults => 'Nenhuma configuração encontrada';

  @override
  String get general => 'Em geral';

  @override
  String get appearanceSection => 'Aparência';

  @override
  String get inCallScreenSection => 'Tela de chamada';

  @override
  String get simAndCallsSection => 'SIM e chamadas';

  @override
  String get callListsSection => 'Listas de chamadas';

  @override
  String get contactsAndRecentsSection => 'Contatos e recentes';

  @override
  String get glyphCallingSection => 'Glifo – chamando';

  @override
  String get glyphOngoingSection => 'Glifo – durante a chamada';

  @override
  String get torchIncomingGroup => 'Entrada';

  @override
  String get torchOutgoingGroup => 'Saída';

  @override
  String get torchDuringCallGroup => 'Durante a chamada';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystemDefault => 'Padrão do sistema';

  @override
  String get themeLight => 'Luz';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeFollowSystem => 'Siga as configurações do sistema';

  @override
  String get themeAlwaysLight => 'Sempre use tema claro';

  @override
  String get themeAlwaysDark => 'Sempre use tema escuro';

  @override
  String get language => 'Linguagem';

  @override
  String get languageDeviceDefault => 'Padrão do dispositivo';

  @override
  String get languagePickerTitle => 'Linguagem';

  @override
  String get languageSearchHint => 'Idiomas de pesquisa';

  @override
  String get font => 'Fonte';

  @override
  String get fontSystem => 'Padrão do sistema';

  @override
  String get fontNdot => 'Nada (NDot)';

  @override
  String get fontSerif => 'Robô Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Alguns tipos de letra não incluem todos os sistemas de escrita. Transfira este pacote para que todos os idiomas sejam apresentados corretamente.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Estes tipos de letra já foram transferidos neste dispositivo.';

  @override
  String get fontNotoDownload => 'Tipos de letra multilingues';

  @override
  String get fontNotoDownloading => 'A transferir…';

  @override
  String get fontNotoReady => 'Transferido';

  @override
  String get fontNotoDownloadFailed =>
      'Falha no download da fonte. Verifique sua conexão e tente novamente.';

  @override
  String get fontNotoUseAfterDownload =>
      'Transfira tipos de letra multilingues para suporte total de idiomas';

  @override
  String get fontPickerTitle => 'Fonte';

  @override
  String get fontPreviewSample => 'Nada discador';

  @override
  String get fontAppWide => 'Fonte do aplicativo';

  @override
  String get fontApplyTo => 'Candidatar-se a';

  @override
  String get fontApplyEntireApp => 'Aplicativo inteiro';

  @override
  String get fontApplyEntireAppSubtitle =>
      'A mesma fonte em todos os lugares, inclusive na chamada';

  @override
  String get fontApplyTitlesOnly => 'Títulos e cabeçalhos';

  @override
  String get fontApplyTitlesOnlySubtitle =>
      'Somente títulos grandes e cabeçalhos de seção';

  @override
  String get fontApplyCustomize => 'Personalizar';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Escolha a fonte por tela e tipo de texto';

  @override
  String get fontCustomizeSection => 'Personalizar por tela';

  @override
  String get fontCustomizeScreenHint =>
      'Escolha uma fonte para cada estilo de texto. Os estilos inalterados usam a fonte do aplicativo acima.';

  @override
  String get fontResetScreen => 'Redefinir';

  @override
  String get fontUsesAppDefault => 'Igual à fonte do aplicativo';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Estilos personalizados $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'Chamadas e pessoas';

  @override
  String get fontCustomizeGroupDialer => 'Discador';

  @override
  String get fontCustomizeGroupApp => 'Aplicativo e sistema';

  @override
  String get fontCustomizeEditScreens => 'Editar fontes por tela';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Toque em uma tela e ajuste os estilos de texto';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Telas $count personalizadas';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Fonte para $role';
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
  String get fontRolePageTitle => 'Título da página';

  @override
  String get fontRoleSectionHeader => 'Cabeçalho da seção';

  @override
  String get fontRolePrimary => 'Texto principal';

  @override
  String get fontRoleSecondary => 'Texto secundário';

  @override
  String get fontRoleButton => 'Botões';

  @override
  String get fontRoleDialKey => 'Teclas do teclado';

  @override
  String get fontSurfaceRecents => 'Recentes';

  @override
  String get fontSurfaceContacts => 'Contatos';

  @override
  String get fontSurfaceSettings => 'Configurações';

  @override
  String get fontSurfaceDialpad => 'Teclado de discagem';

  @override
  String get fontSurfaceShell => 'Navegação';

  @override
  String get fontSurfaceDefaultDialer => 'Prompt de discador padrão';

  @override
  String get fontSurfaceFavourites => 'Favoritos';

  @override
  String get fontSurfaceBlocked => 'Números bloqueados';

  @override
  String get fontSurfaceContactDetail => 'Detalhes de contato';

  @override
  String get fontSurfaceCallHistory => 'Histórico de chamadas';

  @override
  String get fontSurfaceSheets => 'Planilhas e seletores';

  @override
  String get fontSurfaceInCall => 'Tela de chamada';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - aplicativo inteiro';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - apenas títulos';
  }

  @override
  String get fontSubtitleCustomize => 'Personalizado por tela';

  @override
  String get fontTextSizeSection => 'Tamanho do texto';

  @override
  String get fontTextSizeTitle => 'Títulos';

  @override
  String get fontTextSizeSubtitle => 'Legendas';

  @override
  String get fontTextSizeContent => 'Corpo do texto';

  @override
  String get fontTextSizeHint =>
      'O tamanho atual está no meio. Ajuste para menor ou maior conforme necessário.';

  @override
  String get fontTextSizeDefault => 'Padrão';

  @override
  String get fontTextSizeCustom => 'Tamanhos personalizados';

  @override
  String get fontTextSizeReset => 'Redefinir para o padrão';

  @override
  String get fontTextSizePreviewLabel => 'Visualização';

  @override
  String get background => 'Fundo';

  @override
  String get accent => 'Sotaque';

  @override
  String get lightBackground => 'Fundo claro';

  @override
  String get lightAccent => 'Sotaque leve';

  @override
  String get darkBackground => 'Fundo escuro';

  @override
  String get darkAccent => 'Sotaque escuro';

  @override
  String get callBackground => 'Plano de fundo da chamada';

  @override
  String get contactPhotos => 'Fotos de contato';

  @override
  String get contactPhotoDisplayMode => 'Modo de exibição';

  @override
  String get contactPhotoModeOff => 'Desligado';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Mostrar apenas as iniciais, sem fotos de contato';

  @override
  String get contactPhotoModeAvatar => 'avatar';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Mostrar fotos cortadas em uma forma em listas e chamadas';

  @override
  String get contactPhotoModeFullscreen => 'Tela inteira';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Use a foto do contato como plano de fundo nas telas de detalhes e de chamada';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Posição do fundo';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Ecrã inteiro';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'A fotografia preenche todo o ecrã atrás do conteúdo';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Área superior';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Fotografia na metade superior, menos zoom, mais rosto visível';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Centro';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Fotografia centrada verticalmente no ecrã';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Área inferior';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Fotografia na metade inferior do ecrã';

  @override
  String get contactAvatarShape => 'Forma de avatar';

  @override
  String get contactAvatarShapeSubtitle =>
      'Forma usada para avatares em contatos, favoritos e na tela de chamada';

  @override
  String get contactAvatarShapeCircle => 'Círculo';

  @override
  String get contactAvatarShapeRoundedSquare => 'Quadrado arredondado';

  @override
  String get contactAvatarShapeSquircle => 'Esquilo';

  @override
  String get contactAvatarShapeDiamond => 'Diamante';

  @override
  String get contactAvatarShapeHexagon => 'Hexágono';

  @override
  String get contactAvatarShapeOctagon => 'Octógono';

  @override
  String get contactAvatarShapeStar => 'Estrela';

  @override
  String get contactAvatarShapeShield => 'Escudo';

  @override
  String get contactAvatarShapePentagon => 'Pentágono';

  @override
  String get recentsContactPhotosSection => 'Recentes';

  @override
  String get recentsShowContactPhotos => 'Mostrar fotos em Recentes';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Exiba fotos de contato na tela Recentes. Desativado por padrão.';

  @override
  String get recentsAvatarShape => 'Formato de avatar recente';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Forma usada apenas para avatares na tela Recentes';

  @override
  String get contactAvatarSize => 'Tamanho do avatar do contacto';

  @override
  String get contactAvatarSizeSubtitle =>
      'Tamanho dos avatares em Contactos, Favoritos e detalhes do contacto';

  @override
  String get recentsAvatarSize => 'Tamanho do avatar em Recentes';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Tamanho dos avatares na lista Recentes';

  @override
  String get openDialpadOnLaunch => 'Abrir teclado ao iniciar';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Mostrar o teclado ao abrir a aplicação';

  @override
  String get dialpadDeleteButton => 'Botão eliminar';

  @override
  String get dialpadDeleteColorDefault => 'Cor do tema';

  @override
  String get dialpadDeleteSize => 'Tamanho';

  @override
  String get customDialpadDeletePicker => 'Cor do botão eliminar';

  @override
  String get contactPhotoPreviewContacts => 'Contatos';

  @override
  String get contactPhotoPreviewRecents => 'Recentes';

  @override
  String get contactPhotoPreviewBothOn =>
      'Fotos mostradas em contatos e recentes';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Fotos apenas em contatos – Recentes mostra as iniciais';

  @override
  String get contactPhotoPickFromGallery => 'Escolha na galeria';

  @override
  String get contactPhotoRemove => 'Remover foto';

  @override
  String get contactPhotoUpdated => 'Foto do contato atualizada';

  @override
  String get contactPhotoRemoved => 'Foto do contato removida';

  @override
  String get contactPhotoPickError =>
      'Não foi possível atualizar a foto do contato';

  @override
  String get contactPhotoCropTitle => 'Cortar foto';

  @override
  String get contactPhotoCropDone => 'Concluído';

  @override
  String get contactPhotoCropCancel => 'Cancelar';

  @override
  String get appIcon => 'Ícone do aplicativo';

  @override
  String get answerMethod => 'Método de resposta';

  @override
  String get answerSlide => 'Deslize para responder';

  @override
  String get answerSlideSubtitle =>
      'Deslize para a esquerda/direita na barra, como o Google Phone';

  @override
  String get answerButton => 'Toque no botão';

  @override
  String get answerButtonSubtitle => 'Toque nos botões atender ou recusar';

  @override
  String get answerHuawei => 'Estilo Huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Arraste o círculo até o telefone verde para atender';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei – arraste para verde/vermelho';

  @override
  String get answerWithVolumeKey => 'Tecla de atendimento';

  @override
  String get answerWithVolumeKeySubtitle =>
      'As teclas de volume atendem uma chamada recebida';

  @override
  String get endCallWithPowerKey => 'Tecla para terminar chamada';

  @override
  String get endCallWithPowerKeySubtitle =>
      'O botão ligar/desligar rejeita uma chamada recebida ou termina a chamada atual';

  @override
  String get calling => 'Chamando';

  @override
  String get callDisplay => 'Exibição de chamada';

  @override
  String get callDisplaySubtitleDefault => 'Mostrar nome e número';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Nome apenas na entrada';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Nome apenas na saída';

  @override
  String get callDisplaySubtitleNameOnlyInCall =>
      'Nome apenas durante a chamada';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM oculto na entrada';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM oculto na saída';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM oculto durante chamada';

  @override
  String get incomingUi => 'Chamada recebida';

  @override
  String get incomingUiSubtitleDefault =>
      'Ecrã inteiro quando bloqueado e desbloqueado';

  @override
  String get incomingUiSheetTitle => 'Chamada recebida';

  @override
  String get incomingUiWhenLocked => 'Quando o telefone está bloqueado';

  @override
  String get incomingUiWhenUnlocked => 'No ecrã inicial ou noutras aplicações';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Enquanto estiver no Nothing Dialer, as chamadas recebidas usam um cartão na aplicação. O pop-up do sistema é usado no ecrã inicial ou noutras aplicações.';

  @override
  String get incomingUiStyleFullscreen => 'Ecrã inteiro';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Responder sobre o ecrã de bloqueio ou aplicação atual';

  @override
  String get incomingUiStylePopup => 'Pop-up';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Cartão superior com atender e recusar';

  @override
  String get incomingUiFullScreenPermissionTitle =>
      'Ecrã inteiro no ecrã de bloqueio';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'O Android tem de permitir notificações em ecrã inteiro para o Nothing Dialer, caso contrário as chamadas não cobrirão o ecrã de bloqueio.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Permitir nas Definições';

  @override
  String get callDisplaySheetTitle => 'Exibição de chamada';

  @override
  String get callDisplayHideNumberSection => 'Ocultar número';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Apenas para contatos salvos. Números desconhecidos ainda mostram o número.';

  @override
  String get callDisplayHideSimSection => 'Ocultar chamada do SIM';

  @override
  String get callDisplayHideNumberIncoming => 'Chamadas recebidas';

  @override
  String get callDisplayHideNumberOutgoing => 'Chamadas efetuadas';

  @override
  String get callDisplayHideNumberInCall => 'Durante a chamada';

  @override
  String get callDisplayHideSimIncoming => 'Chamadas recebidas';

  @override
  String get callDisplayHideSimOutgoing => 'Chamadas efetuadas';

  @override
  String get callDisplayHideSimInCall => 'Durante a chamada';

  @override
  String get defaultSim => 'SIM padrão';

  @override
  String get simIconColor => 'Cores dos ícones do SIM';

  @override
  String simIconColorFor(String label) {
    return 'Cor do ícone $label';
  }

  @override
  String get simIconColorSubtitle => 'Selo no histórico de chamadas';

  @override
  String get simIconColorDefault => 'Padrão do tema';

  @override
  String get simIconStyleOutline => 'Esboço';

  @override
  String get simIconStyleFill => 'Preencher';

  @override
  String get simIconStyleSection => 'Estilo';

  @override
  String get simIconBadgeColor => 'Cor';

  @override
  String get customSimIconColorPicker => 'Cor personalizada do ícone do SIM';

  @override
  String get askEveryTime => 'Pergunte sempre';

  @override
  String get askEveryTimeSubtitle =>
      'Mostrar seletor de SIM antes de cada chamada';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Nenhum cartão SIM encontrado';

  @override
  String couldNotLoadSims(String error) {
    return 'Não foi possível carregar os SIMs: $error';
  }

  @override
  String get allFavourites => 'Todos os favoritos';

  @override
  String get allFavouritesSubtitle => 'Reordenar, remover e adicionar contatos';

  @override
  String get blockedNumbers => 'Números bloqueados';

  @override
  String get blockedNumbersSubtitle => 'Ver e desbloquear números';

  @override
  String get soundsAndVibration => 'Sons e vibração';

  @override
  String get soundsAndVibrationSubtitle =>
      'Toque, vibração, tons do teclado de discagem';

  @override
  String couldNotOpenSettings(String error) {
    return 'Não foi possível abrir as configurações: $error';
  }

  @override
  String get frequentlyContacted => 'Contactado com frequência';

  @override
  String get numberOfRecords => 'Número de registros';

  @override
  String get timePeriod => 'Período de tempo';

  @override
  String get periodLast24Hours => 'Últimas 24 horas';

  @override
  String get periodLast24HoursSubtitle => 'Chamadas do dia anterior';

  @override
  String get periodLast7Days => 'Últimos 7 dias';

  @override
  String get periodLast7DaysSubtitle => 'Chamadas da semana passada';

  @override
  String get periodLast30Days => 'Últimos 30 dias';

  @override
  String get periodLast30DaysSubtitle => 'Chamadas do mês passado';

  @override
  String get periodLast12Months => 'Últimos 12 meses';

  @override
  String get periodLast12MonthsSubtitle => 'Chamadas do ano passado';

  @override
  String get periodAllTime => 'Todo o tempo';

  @override
  String get periodAllTimeSubtitle => 'Todo o histórico de chamadas';

  @override
  String get frequentMaxOff => 'Desligado';

  @override
  String frequentMaxCount(int count) {
    return '$count contatos';
  }

  @override
  String get torchBlink => 'Piscar da tocha';

  @override
  String get torchIncomingCall => 'Lanterna de chamada recebida';

  @override
  String get torchOutgoingCall => 'Tocha de chamada de saída';

  @override
  String get torchOngoingCall => 'Tocha de chamada em andamento';

  @override
  String get torchIncomingInterval => 'Intervalo de intermitência de entrada';

  @override
  String get torchOutgoingInterval => 'Intervalo de intermitência de saída';

  @override
  String get torchOngoingInterval => 'Intervalo de intermitência contínuo';

  @override
  String get torchOff => 'Desligado';

  @override
  String get torchOffIncomingSubtitle => 'Nenhuma tocha enquanto toca';

  @override
  String get torchOffOutgoingSubtitle => 'Sem tocha durante a discagem';

  @override
  String get torchOffOngoingSubtitle => 'Nenhuma tocha durante a chamada ativa';

  @override
  String get torchFixedInterval => 'Intervalo fixo';

  @override
  String get torchFixedIntervalSubtitle => 'Pisque a uma velocidade definida';

  @override
  String torchIntervalSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds pisca';
  }

  @override
  String get flashlightUnavailable =>
      'Lanterna não disponível neste dispositivo';

  @override
  String get glyphLights => 'Luzes de glifo';

  @override
  String get glyphCallingAnimation => 'Animação de chamada de glifo';

  @override
  String get glyphOngoingAnimation => 'Animação de chamada contínua de glifo';

  @override
  String get glyphNone => 'Nenhum';

  @override
  String get glyphNoneOutgoingSubtitle =>
      'Desative as luzes Glyph para chamadas efetuadas';

  @override
  String get glyphNoneInCallSubtitle =>
      'Desative as luzes Glyph enquanto estiver de plantão';

  @override
  String get glyphBreathProgress => 'Respiração e Progresso';

  @override
  String get glyphBreathProgressSubtitle =>
      'As luzes respiram enquanto a linha enche ao longo dos 65s';

  @override
  String get glyphAccumulate => 'Acumular';

  @override
  String get glyphAccumulateSubtitle => 'Acumulando animação nas luzes C1-C4';

  @override
  String get glyphSingle => 'Solteiro';

  @override
  String get glyphSingleSubtitle => 'Luz única movendo-se através de C1-C4';

  @override
  String get glyphBreath => 'Respiração';

  @override
  String get glyphBreathSubtitle => 'Escolha luzes e velocidade';

  @override
  String get glyphSteady => 'Estável';

  @override
  String get glyphSteadySubtitle => 'As luzes selecionadas permanecem acesas';

  @override
  String get breathSettings => 'Configurações de respiração';

  @override
  String get activeLights => 'Luzes ativas';

  @override
  String lightsCount(int count) {
    return '$count luzes';
  }

  @override
  String get speedSettings => 'Configurações de velocidade';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms de atraso';
  }

  @override
  String get durationAndSpeed => 'Duração e velocidade';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return 'Duração de ${duration}s, intervalo de ${interval}ms';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get done => 'Feito';

  @override
  String get save => 'Salvar';

  @override
  String get block => 'Bloquear';

  @override
  String get delete => 'Excluir';

  @override
  String get recents => 'Recentes';

  @override
  String get contacts => 'Contatos';

  @override
  String get hideFavouritesOnRecents => 'Ocultar favoritos em Recentes';

  @override
  String get showFavouritesOnRecents => 'Mostrar favoritos em Recentes';

  @override
  String get ongoingCall => 'Chamada em andamento';

  @override
  String get setAsDefaultTitle => 'DEFINIR COMO\nPADRÃO';

  @override
  String get setAsDefaultBody =>
      'Para usar o Nothing Dialer, ele deve ser definido como seu aplicativo de telefone padrão. Isso permite que você gerencie chamadas, visualize o histórico e use animações Glyph.';

  @override
  String get setAsDefaultButton => 'DEFINIR COMO PADRÃO';

  @override
  String get nothingDialerBrand => 'NADA DISCADOR 1';

  @override
  String get favourites => 'Favoritos';

  @override
  String get addFavourite => 'Adicionar favorito';

  @override
  String get favouritesDrawerHint =>
      'Use o menu para adicionar contatos. Toque fora da gaveta ou deslize-a para fechá-la. Marque um contato a partir de seus detalhes ou mantenha uma chamada pressionada em Recentes.';

  @override
  String get menu => 'Menu';

  @override
  String get noFavouritesYet =>
      'Ainda não há favoritos.\nAbra o menu para adicionar um ou marcar um contato com estrela.';

  @override
  String get contactsPermissionNeeded => 'Permissão de contatos necessária';

  @override
  String get chooseContact => 'Escolha o contato';

  @override
  String get noPhone => 'Sem telefone';

  @override
  String get pickNumber => 'Escolha o número';

  @override
  String get contactHasNoPhone => 'Este contato não tem número de telefone';

  @override
  String get blockNumber => 'Número do bloco';

  @override
  String get enterPhoneNumber => 'Digite o número de telefone';

  @override
  String unblockedDisplay(String display) {
    return 'Desbloqueado $display';
  }

  @override
  String get couldNotUnblockNumber => 'Não foi possível desbloquear o número';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bloqueado • $matched correspondido';
  }

  @override
  String get contactsPermissionMissing =>
      'Permissão de contatos ausente. Toque para corrigir.';

  @override
  String get noBlockedNumbers => 'Nenhum número bloqueado';

  @override
  String get unknownContact => 'Contato desconhecido';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get permissionNeeded => 'Permissão necessária';

  @override
  String get grantPhonePermission =>
      'Conceda permissão ao telefone para ver seu histórico de chamadas.';

  @override
  String get grantContactsPermission =>
      'Conceda permissão aos contatos para ver seu catálogo de endereços.';

  @override
  String get openSettings => 'Abra Configurações';

  @override
  String get tryAgain => 'Tente novamente';

  @override
  String get couldNotLoadContacts => 'Não foi possível carregar os contatos';

  @override
  String get contactsLoadError => 'Algo deu errado ao ler sua agenda.';

  @override
  String get noContactsFound => 'Nenhum contato encontrado';

  @override
  String get contactsEmptySubtitle =>
      'Os contatos do seu dispositivo aparecerão aqui.';

  @override
  String get searchContacts => 'Pesquisar contatos…';

  @override
  String get searchRecentCalls => 'Pesquisar chamadas recentes';

  @override
  String get fromContacts => 'Dos contatos';

  @override
  String get recentsSearchSection => 'Pesquisa recente';

  @override
  String get recentsSearchShowContacts => 'Mostrar contatos na pesquisa';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Ao pesquisar Recentes, mostre também as pessoas correspondentes do seu catálogo de endereços abaixo dos resultados do histórico de chamadas.';

  @override
  String get showMailSyncedContacts =>
      'Mostrar contactos sincronizados com o correio';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Incluir pessoas adicionadas a partir do e-mail sem número de telefone.';

  @override
  String get voiceSearch => 'Pesquisa por voz';

  @override
  String get createNewContact => 'Criar novo contato';

  @override
  String callError(String error) {
    return 'Erro de chamada: $error';
  }

  @override
  String get noRecentCalls => 'Nenhuma chamada recente';

  @override
  String get callHistoryEmpty => 'Seu histórico de chamadas aparecerá aqui.';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String get frequentlyContactedHeader => 'Contactado com frequência';

  @override
  String get recentHistory => 'História recente';

  @override
  String get noFavouritesRecentsHint =>
      'Ainda não há favoritos. Marque um contato com estrela, mantenha uma chamada pressionada ou use a guia Favoritos.';

  @override
  String get copyNumber => 'Copiar número';

  @override
  String get editNumberBeforeCall => 'Editar número antes de ligar';

  @override
  String get removeFromFavourites => 'Remover dos favoritos';

  @override
  String get addToFavourites => 'Adicionar aos favoritos';

  @override
  String get blockNumberQuestion => 'Número do bloco?';

  @override
  String blockNumberConfirm(String number) {
    return 'Você não receberá mais chamadas ou mensagens de texto de $number.';
  }

  @override
  String get blocked => 'Bloqueado';

  @override
  String get couldNotBlock => 'Não foi possível bloquear';

  @override
  String get contactNotOnDevice => 'Contato não salvo neste dispositivo';

  @override
  String get unblocked => 'Desbloqueado';

  @override
  String get numberCopied => 'Número copiado';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get showAllTimes => 'Mostrar todos os horários';

  @override
  String mostRecent(String time) {
    return 'Mais recentes · $time';
  }

  @override
  String get videoCall => 'Videochamada';

  @override
  String get couldNotPlaceVideoCall => 'Não foi possível fazer videochamada';

  @override
  String get message => 'Mensagem';

  @override
  String get couldNotOpenMessaging =>
      'Não foi possível abrir o aplicativo de mensagens';

  @override
  String get history => 'História';

  @override
  String get viewContact => 'Ver contato';

  @override
  String get addToContact => 'Adicionar ao contato';

  @override
  String get callTypeMissed => 'Perdido';

  @override
  String get callTypeRejected => 'Rejeitado';

  @override
  String get callTypeIncoming => 'Entrada';

  @override
  String get callTypeOutgoing => 'Extrovertido';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get justNow => 'Agora mesmo';

  @override
  String minutesAgo(int count) {
    return '$count minutos atrás';
  }

  @override
  String hoursAgo(int count) {
    return '$count horas atrás';
  }

  @override
  String get filterAll => 'Todos';

  @override
  String get filterMissed => 'Perdido';

  @override
  String get filterContacts => 'Contatos';

  @override
  String get filterNonContacts => 'Não-contatos';

  @override
  String get iconUpdated =>
      'Ícone atualizado. Sua tela inicial pode demorar um pouco para atualizar.';

  @override
  String get iconSavedRelease =>
      'Escolha salva. O ícone da tela inicial é atualizado nas versões de lançamento.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Não foi possível alterar o ícone: $error';
  }

  @override
  String get launcherClassicBlack => 'Clássico (preto)';

  @override
  String get launcherLight => 'Luz';

  @override
  String get launcherNothingRed => 'Nada vermelho';

  @override
  String get launcherNothingBlue => 'Nothing azul';

  @override
  String get launcherNothingGreen => 'Nothing verde';

  @override
  String get launcherSolidGreen => 'Verde sólido';

  @override
  String get launcherSolidBlue => 'Azul sólido';

  @override
  String get launcherDarkGrey => 'Cinza escuro';

  @override
  String get launcherCream => 'Creme';

  @override
  String get launcherRetroPhone => 'Telefone retrô';

  @override
  String get launcherRetroPhoneLight => 'Telefone retrô (leve)';

  @override
  String get voiceSearchUnavailable =>
      'A pesquisa por voz não está disponível neste dispositivo.';

  @override
  String voiceSearchFailed(String error) {
    return 'Falha na pesquisa por voz: $error';
  }

  @override
  String get customColor => 'Personalizado';

  @override
  String get selectColor => 'Selecione a cor';

  @override
  String get reset => 'Reiniciar';

  @override
  String get simPickerTitle => 'Escolha o SIM';

  @override
  String get simChooseForCall => 'Escolha SIM para esta chamada';

  @override
  String get defaultSimAsk => 'Pergunte sempre';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Detalhes de contato';

  @override
  String get call => 'Chamar';

  @override
  String get share => 'Compartilhar';

  @override
  String get favourite => 'Favorito';

  @override
  String get unfavourite => 'Não favorito';

  @override
  String get blockContact => 'Bloquear contato';

  @override
  String get unblockContact => 'Desbloquear contato';

  @override
  String get deleteContact => 'Excluir contato';

  @override
  String get phone => 'Telefone';

  @override
  String get email => 'E-mail';

  @override
  String get ringtone => 'Toque';

  @override
  String get defaultRingtone => 'Padrão';

  @override
  String get simForContact => 'SIM para este contato';

  @override
  String get callHistoryTitle => 'Histórico de chamadas';

  @override
  String get noCallsWithNumber => 'Não há chamadas com este número';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get glyphAnimationStyle => 'Animação de glifo';

  @override
  String get inCallGlyphAnimationStyle => 'Animação de glifo na chamada';

  @override
  String get recordsOff => 'Desligado';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'SIM padrão';

  @override
  String get nothingPhoneOnly => 'Nada Somente telefone';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Os recursos do Glyph requerem um Nothing Phone';

  @override
  String get custom => 'Personalizado';

  @override
  String presetColorHex(String hex) {
    return 'Predefinido · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Personalizado · $hex';
  }

  @override
  String get oneContact => '1 contato';

  @override
  String upToContacts(int count) {
    return 'Até $count contatos';
  }

  @override
  String get answerButtonTapSubtitle => 'Toque no botão para responder';

  @override
  String get filterCalls => 'Filtrar chamadas';

  @override
  String get filterTooltip => 'Filtro';

  @override
  String get settingsTooltip => 'Configurações';

  @override
  String get filterAllSubtitle => 'Registro de chamadas inteiro';

  @override
  String get filterMissedSubtitle => 'Perdido e rejeitado';

  @override
  String get filterContactsSubtitle =>
      'Chamadas correspondentes a um contato salvo';

  @override
  String get filterNonContactsSubtitle => 'Números que não estão na sua agenda';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Chamada em andamento: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM padrão para chamadas';

  @override
  String get blinkInterval => 'Intervalo de piscada';

  @override
  String get close => 'Fechar';

  @override
  String get frequentlyContactedInfoBody =>
      'Mostra os números de telefone mais chamados na parte superior da guia Recentes, com base em quantas chamadas recebidas, efetuadas, perdidas ou rejeitadas você recebeu com cada número no período escolhido.\n\nNúmero de registros: defina como 0 para desligar. Use de 1 a 20 para mostrar esse número de contatos principais.\n\nO período de tempo se aplica somente quando pelo menos um contato é mostrado.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count luzes, ${ms}ms velocidade';
  }

  @override
  String get deleteContactQuestion => 'Excluir contato?';

  @override
  String get deleteContactBody =>
      'Este contato será excluído permanentemente do seu dispositivo.';

  @override
  String get blockContactQuestion => 'Bloquear contato?';

  @override
  String get unblockContactQuestion => 'Desbloquear contato?';

  @override
  String get blockContactBody =>
      'Você não receberá mais chamadas ou mensagens de texto deste contato.';

  @override
  String get unblockContactBody =>
      'Você começará a receber ligações e mensagens de texto deste contato.';

  @override
  String get contactBlocked => 'Contato bloqueado';

  @override
  String get contactUnblocked => 'Contato desbloqueado';

  @override
  String get noPhoneNumbersToBlock => 'Nenhum número de telefone para bloquear';

  @override
  String get simSameAsSystem => 'Igual ao sistema';

  @override
  String get simSameAsSystemSubtitle => 'Segue SIM padrão nas configurações';

  @override
  String get simAskEveryTimeForContact =>
      'Sempre mostrar o seletor de SIM para este contato';

  @override
  String get ringtoneSetForContact =>
      'Toque definido globalmente para este contato';

  @override
  String get ringtoneClearedForContact =>
      'Toque de contato redefinido para o padrão';

  @override
  String get ringtoneSilent => 'Silencioso';

  @override
  String failedPickRingtone(String error) {
    return 'Falha ao escolher o toque: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Falha ao definir o toque: $error';
  }

  @override
  String genericError(String error) {
    return 'Erro: $error';
  }

  @override
  String get noCallHistoryFound => 'Nenhum histórico de chamadas encontrado';

  @override
  String get speedDialVoicemail => 'Discagem rápida: correio de voz';

  @override
  String shareContactSubject(String name) {
    return 'Contato: $name';
  }

  @override
  String get contactInfo => 'Informações de contato';

  @override
  String get dontAskAgainSim => 'Não pergunte novamente';

  @override
  String get simDontAskAgainSubtitle =>
      'Use este SIM como padrão (alteração nas configurações)';

  @override
  String get addContact => 'Adicionar contato';

  @override
  String get createContact => 'Criar contato';

  @override
  String get paste => 'Colar';

  @override
  String get clear => 'Claro';

  @override
  String get returnToCall => 'Voltar para ligar';

  @override
  String get numberOfRecordsTitle => 'Número de registros';

  @override
  String get recordsPickerSubtitle =>
      'Quantas entradas de contato frequente mostrar (0 = desativado)';

  @override
  String get torchInfoTitle => 'Tocha piscando';

  @override
  String get torchInfoBody =>
      'Pisca o flash da câmera durante chamadas recebidas, efetuadas ou em andamento. Independente de luzes Glyph.';

  @override
  String get glyphMapTitle => 'Layout de glifo';

  @override
  String get glyphMapBody =>
      'Nada de zonas de LED Glyph do Phone 1. As animações de saída e de chamada usam esses canais.';

  @override
  String get answerMethodTitle => 'Método de resposta';

  @override
  String get glyphOutgoingCallStyleTitle => 'Estilo de chamada de saída';

  @override
  String get glyphInCallAnimationTitle => 'Animação de glifo na chamada';

  @override
  String get themePickerTitle => 'Tema';

  @override
  String get torchIncomingTitle => 'Lanterna de chamada recebida';

  @override
  String get torchOutgoingTitle => 'Tocha de chamada de saída';

  @override
  String get torchOngoingTitle => 'Tocha de chamada em andamento';

  @override
  String get timePeriodTitle => 'Período de tempo';

  @override
  String get ok => 'OK';

  @override
  String get confirmDeleteCall => 'Excluir esta chamada do histórico?';

  @override
  String get confirmDeleteAllCalls =>
      'Excluir todas as chamadas com este número?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Envie uma mensagem';

  @override
  String get addToExistingContactAction => 'Adicionar a um contato';

  @override
  String get mobileLabel => 'Móvel';

  @override
  String get callingSimForContactTitle => 'Chamando SIM para este contato';

  @override
  String get contactSettings => 'Configurações de contato';

  @override
  String get setCallingSim => 'Definir chamada do SIM';

  @override
  String get contactRingtone => 'Toque de contato';

  @override
  String get shareContact => 'Compartilhar contato';

  @override
  String get blockNumbers => 'Bloquear números';

  @override
  String get unblockNumbers => 'Desbloquear números';

  @override
  String get connectedApps => 'Aplicativos conectados';

  @override
  String get simNotSet => 'Não definido';

  @override
  String get ringtoneDefault => 'Padrão';

  @override
  String get customRingtone => 'Personalizado';

  @override
  String get aboutSection => 'Sobre';

  @override
  String get aboutFeedbackSection => 'Sobre e comentários';

  @override
  String get aboutDescription =>
      'Nada Dialer é de código aberto. Se você é um desenvolvedor, pode explorar o código e contribuir.';

  @override
  String get aboutViewSource => 'Ver no GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Não foi possível abrir o link';

  @override
  String get reviewSection => 'Análise';

  @override
  String get reviewDescription =>
      'Gostando do Nada Dialer? Sua classificação no Google Play ajuda outras pessoas a encontrar o aplicativo.';

  @override
  String get reviewRateOnPlay => 'Avalie no Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Abre a listagem da Play Store';

  @override
  String get reviewCouldNotOpen => 'Não foi possível abrir o Google Play';

  @override
  String get breathSpeed => 'Velocidade da respiração';

  @override
  String get breathSpeedBlinkHint =>
      'Inferior = Piscar, Superior = Respiração Lenta';

  @override
  String get speedSliderHint => 'Inferior = mais rápido, superior = mais lento';

  @override
  String get swatchDefault => 'Padrão';

  @override
  String get customAccentColorPicker => 'Cor de destaque personalizada';

  @override
  String get customLightBackgroundPicker => 'Fundo claro personalizado';

  @override
  String get customDarkBackgroundPicker => 'Fundo escuro personalizado';

  @override
  String get customCallBackgroundPicker =>
      'Plano de fundo de chamada personalizado';

  @override
  String get ongoingCallStyleTitle => 'Estilo de chamada contínua';

  @override
  String get glyphMapUnavailable => 'Mapa de glifos indisponível';

  @override
  String get animationDelayRange => 'Atraso de animação (1s - 10s)';

  @override
  String get animationDelayRangeSingle => 'Atraso de animação (0,1s - 10s)';

  @override
  String get inCallMute => 'Mudo';

  @override
  String get inCallKeypad => 'Teclado';

  @override
  String get inCallSpeaker => 'Palestrante';

  @override
  String get inCallMore => 'Mais';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Telefone';

  @override
  String get inCallAddCall => 'Adicionar chamada';

  @override
  String get inCallChangeSim => 'Alterar cartão SIM';

  @override
  String get inCallDecline => 'Declínio';

  @override
  String get inCallAnswer => 'Responder';

  @override
  String get inCallMessage => 'Mensagem';

  @override
  String get inCallCalling => 'Chamando…';

  @override
  String get inCallIncoming => 'Chamada recebida';

  @override
  String get inCallSelectSim => 'Selecione SIM…';

  @override
  String get inCallSwitchingSim => 'Trocando SIM…';

  @override
  String get inCallCallEnded => 'Chamada encerrada';

  @override
  String inCallCallingVia(String sim) {
    return 'Ligando via $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Ligando via <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Escolha SIM para esta chamada';

  @override
  String get inCallDragAnswerDecline =>
      'Arraste para a direita para responder · Arraste para a esquerda para recusar';

  @override
  String inCallMobileNumber(String number) {
    return 'Celular $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (atual)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Ligue via <b>$sim</b> de';
  }

  @override
  String get inCallCallFrom => 'Ligar de';

  @override
  String get inCallUnknown => 'Desconhecido';

  @override
  String get selectContactRingtone => 'Selecione o toque do contato';

  @override
  String get speakToSearchPrompt => 'Fale para pesquisar';

  @override
  String get phonePermissionRequired => 'É necessária permissão de telefone';

  @override
  String callFailed(String error) {
    return 'Falha na chamada: $error';
  }

  @override
  String get callPermissionDenied => 'Permissão de chamada negada';

  @override
  String get alreadyDefaultDialer => 'Já definido como discador padrão';

  @override
  String get resetCustomization => 'Redefinir personalização';

  @override
  String get resetCustomizationSubtitle =>
      'Restaurar as configurações selecionadas para os padrões';

  @override
  String get resetCustomizationInfoTitle => 'O que é redefinido';

  @override
  String get resetCustomizationInfoBody =>
      'Eles retornam aos seus padrões:\n\n• Idioma (padrão do dispositivo)\n• Cores de tema, plano de fundo, destaque e plano de fundo da chamada\n• Fontes e ícone do aplicativo\n• Cores e estilos do emblema do SIM\n• Método de resposta\n• Tocha piscando durante chamadas\n• Chamadas de glifo e animações de chamada\n• Contatos frequentes (contagem e período de tempo)\n\nNão alterado: SIM padrão, números bloqueados, pesquisa recente e favoritos.';

  @override
  String get resetCustomizationConfirmTitle => 'Redefinir personalização?';

  @override
  String get resetCustomizationConfirmBody =>
      'As configurações selecionadas retornarão aos seus padrões. SIM padrão, números bloqueados, recentes e favoritos permanecem como estão.';

  @override
  String get resetCustomizationDone =>
      'Configurações redefinidas para os padrões';

  @override
  String get defaultDialerTitle => 'DEFINIR COMO\nPREDEFINIDA';

  @override
  String get defaultDialerBody =>
      'Para utilizar o Nothing Dialer, tem de o definir como aplicação de telefone predefinida. Isto permite gerir chamadas, ver o histórico e usar animações Glyph.';

  @override
  String get defaultDialerButton => 'DEFINIR COMO PREDEFINIDA';

  @override
  String get appIconPickerTitle => 'Ícone da aplicação';

  @override
  String get iconUpdatedApplied =>
      'Ícone atualizado. O ecrã inicial pode demorar um momento a atualizar.';

  @override
  String get iconUpdatedSaved =>
      'Escolha guardada. O ícone do ecrã inicial é atualizado nas compilações de lançamento.';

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
    return '$count chamadas no período selecionado';
  }

  @override
  String get notifChannelOngoingCalls => 'Chamadas em curso';

  @override
  String get notifChannelIncomingCalls => 'Chamadas recebidas';

  @override
  String get notifChannelMissedCalls => 'Chamadas não atendidas';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Chamada recebida de $number';
  }

  @override
  String get notifTapToReturn => 'Toque para regressar à chamada';

  @override
  String get inCallUnmute => 'Ativar som';

  @override
  String get inCallEnd => 'Terminar';

  @override
  String get missedCallSingle => 'Chamada não atendida';

  @override
  String missedCallCount(int count) {
    return '$count chamadas não atendidas';
  }

  @override
  String get missedCallBack => 'Devolver chamada';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Conceda permissão de telefone para devolver a chamada';

  @override
  String get nativeCannotPlaceCall => 'Não é possível efetuar a chamada';

  @override
  String get nativeCallFailedGeneric => 'A chamada falhou';

  @override
  String get quickReplyInClass => 'Na aula';

  @override
  String get quickReplyCallBack => 'Ligo de volta.';

  @override
  String get quickReplyCallLater => 'Ligo mais tarde.';

  @override
  String get quickReplyInBus => 'No autocarro';

  @override
  String get quickReplyWriteOwn => 'Escrever a sua...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Não existe nenhum reconhecedor de voz instalado neste dispositivo. Instale a aplicação Google ou ative o Device Speech Services.';
}
