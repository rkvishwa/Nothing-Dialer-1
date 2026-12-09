// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '아무것도 걸지 않음';

  @override
  String get settings => '설정';

  @override
  String get settingsSearchHint => '검색 설정';

  @override
  String get settingsSearchNoResults => '설정을 찾을 수 없습니다.';

  @override
  String get general => '일반적인';

  @override
  String get appearanceSection => '외관';

  @override
  String get inCallScreenSection => '통화 중 화면';

  @override
  String get simAndCallsSection => 'SIM 및 통화';

  @override
  String get callListsSection => '통화 목록';

  @override
  String get contactsAndRecentsSection => '연락처 및 최근 항목';

  @override
  String get glyphCallingSection => '문양 - 전화';

  @override
  String get glyphOngoingSection => '문양 - 통화 중';

  @override
  String get torchIncomingGroup => '수신';

  @override
  String get torchOutgoingGroup => '발신';

  @override
  String get torchDuringCallGroup => '통화 중';

  @override
  String get theme => '주제';

  @override
  String get themeSystemDefault => '시스템 기본값';

  @override
  String get themeLight => '빛';

  @override
  String get themeDark => '어두운';

  @override
  String get themeFollowSystem => '시스템 설정을 따르세요';

  @override
  String get themeAlwaysLight => '항상 밝은 테마 사용';

  @override
  String get themeAlwaysDark => '항상 어두운 테마를 사용하세요';

  @override
  String get language => '언어';

  @override
  String get languageDeviceDefault => '장치 기본값';

  @override
  String get languagePickerTitle => '언어';

  @override
  String get languageSearchHint => '언어 검색';

  @override
  String get font => '세례반';

  @override
  String get fontSystem => '시스템 기본값';

  @override
  String get fontNdot => '아무것도 (NDot)';

  @override
  String get fontSerif => '로보토 세리프';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      '일부 글꼴은 모든 문자 체계를 지원하지 않습니다. 모든 언어가 올바르게 표시되도록 이 팩을 다운로드하세요.';

  @override
  String get fontNotoAlreadyDownloaded => '이 글꼴은 이 기기에 이미 다운로드되어 있습니다.';

  @override
  String get fontNotoDownload => '다국어 글꼴';

  @override
  String get fontNotoDownloading => '다운로드 중…';

  @override
  String get fontNotoReady => '다운로드됨';

  @override
  String get fontNotoDownloadFailed => '글꼴 다운로드에 실패했습니다. 연결을 확인하고 다시 시도하세요.';

  @override
  String get fontNotoUseAfterDownload => '전체 언어 지원을 위해 다국어 글꼴을 다운로드하세요';

  @override
  String get fontPickerTitle => '세례반';

  @override
  String get fontPreviewSample => '아무것도 걸지 않음';

  @override
  String get fontAppWide => '앱 글꼴';

  @override
  String get fontApplyTo => '신청 대상';

  @override
  String get fontApplyEntireApp => '전체 앱';

  @override
  String get fontApplyEntireAppSubtitle => '통화 중을 포함하여 어디에서나 동일한 글꼴';

  @override
  String get fontApplyTitlesOnly => '제목 및 헤더';

  @override
  String get fontApplyTitlesOnlySubtitle => '큰 제목과 섹션 헤더만';

  @override
  String get fontApplyCustomize => '사용자 정의';

  @override
  String get fontApplyCustomizeSubtitle => '화면 및 텍스트 유형별로 글꼴 선택';

  @override
  String get fontCustomizeSection => '화면별로 맞춤설정';

  @override
  String get fontCustomizeScreenHint =>
      '각 텍스트 스타일에 대한 글꼴을 선택합니다. 변경되지 않은 스타일은 위의 앱 글꼴을 사용합니다.';

  @override
  String get fontResetScreen => '재설정';

  @override
  String get fontUsesAppDefault => '앱 글꼴과 동일';

  @override
  String fontCustomizeRolesCount(int count) {
    return '$count 사용자 정의 스타일';
  }

  @override
  String get fontCustomizeGroupCalls => '통화 및 사람';

  @override
  String get fontCustomizeGroupDialer => '다이얼러';

  @override
  String get fontCustomizeGroupApp => '앱 및 시스템';

  @override
  String get fontCustomizeEditScreens => '화면별 글꼴 편집';

  @override
  String get fontCustomizeEditScreensSubtitle => '화면을 탭한 다음 텍스트 스타일을 조정하세요.';

  @override
  String fontCustomizeScreensCount(int count) {
    return '$count 화면 맞춤형';
  }

  @override
  String fontRolePickerTitle(String role) {
    return '$role용 글꼴';
  }

  @override
  String get fontChipSystem => '시스템';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => '세리프';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => '페이지 제목';

  @override
  String get fontRoleSectionHeader => '섹션 헤더';

  @override
  String get fontRolePrimary => '기본 텍스트';

  @override
  String get fontRoleSecondary => '보조 텍스트';

  @override
  String get fontRoleButton => '버튼';

  @override
  String get fontRoleDialKey => '다이얼패드 키';

  @override
  String get fontSurfaceRecents => '최근';

  @override
  String get fontSurfaceContacts => '콘택트 렌즈';

  @override
  String get fontSurfaceSettings => '설정';

  @override
  String get fontSurfaceDialpad => '다이얼패드';

  @override
  String get fontSurfaceShell => '항해';

  @override
  String get fontSurfaceDefaultDialer => '기본 다이얼러 프롬프트';

  @override
  String get fontSurfaceFavourites => '즐겨찾기';

  @override
  String get fontSurfaceBlocked => '차단된 번호';

  @override
  String get fontSurfaceContactDetail => '연락처 정보';

  @override
  String get fontSurfaceCallHistory => '통화 기록';

  @override
  String get fontSurfaceSheets => '시트 및 선택기';

  @override
  String get fontSurfaceInCall => '통화 중 화면';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - 전체 앱';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - 제목만';
  }

  @override
  String get fontSubtitleCustomize => '화면별 맞춤';

  @override
  String get fontTextSizeSection => '텍스트 크기';

  @override
  String get fontTextSizeTitle => '제목';

  @override
  String get fontTextSizeSubtitle => '자막';

  @override
  String get fontTextSizeContent => '본문 텍스트';

  @override
  String get fontTextSizeHint => '현재 크기는 중간입니다. 필요에 따라 더 작게 또는 더 크게 움직입니다.';

  @override
  String get fontTextSizeDefault => '기본값';

  @override
  String get fontTextSizeCustom => '맞춤 크기';

  @override
  String get fontTextSizeReset => '기본값으로 재설정';

  @override
  String get fontTextSizePreviewLabel => '미리보기';

  @override
  String get background => '배경';

  @override
  String get accent => '악센트';

  @override
  String get lightBackground => '밝은 배경';

  @override
  String get lightAccent => '가벼운 악센트';

  @override
  String get darkBackground => '어두운 배경';

  @override
  String get darkAccent => '어두운 악센트';

  @override
  String get callBackground => '통화 배경';

  @override
  String get contactPhotos => '연락처 사진';

  @override
  String get contactPhotoDisplayMode => '디스플레이 모드';

  @override
  String get contactPhotoModeOff => '끄기';

  @override
  String get contactPhotoModeOffSubtitle => '이니셜만 표시, 연락처 사진 없음';

  @override
  String get contactPhotoModeAvatar => '아바타';

  @override
  String get contactPhotoModeAvatarSubtitle => '목록 및 통화에서 도형에 잘린 사진 표시';

  @override
  String get contactPhotoModeFullscreen => '전체 화면';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      '세부정보 및 통화 중 화면에서 연락처 사진을 배경으로 사용';

  @override
  String get contactPhotoFullscreenPlacementSection => '배경 위치';

  @override
  String get contactPhotoFullscreenPlacementFull => '전체 화면';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      '사진이 콘텐츠 뒤의 전체 화면을 채웁니다';

  @override
  String get contactPhotoFullscreenPlacementTop => '상단 영역';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      '상단 절반에 사진 배치, 확대 감소, 얼굴이 더 잘 보임';

  @override
  String get contactPhotoFullscreenPlacementCenter => '가운데';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      '사진이 화면 세로 중앙에 배치됩니다';

  @override
  String get contactPhotoFullscreenPlacementBottom => '하단 영역';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle => '화면 하단 절반에 사진 배치';

  @override
  String get contactAvatarShape => '아바타 모양';

  @override
  String get contactAvatarShapeSubtitle => '연락처, 즐겨찾기, 통화 화면의 아바타에 사용되는 모양';

  @override
  String get contactAvatarShapeCircle => '서클';

  @override
  String get contactAvatarShapeRoundedSquare => '둥근 사각형';

  @override
  String get contactAvatarShapeSquircle => '다람쥐';

  @override
  String get contactAvatarShapeDiamond => '다이아몬드';

  @override
  String get contactAvatarShapeHexagon => '육각형';

  @override
  String get contactAvatarShapeOctagon => '팔각형';

  @override
  String get contactAvatarShapeStar => '스타';

  @override
  String get contactAvatarShapeShield => '방패';

  @override
  String get contactAvatarShapePentagon => '펜타곤';

  @override
  String get recentsContactPhotosSection => '최근';

  @override
  String get recentsShowContactPhotos => '최근 항목에 사진 표시';

  @override
  String get recentsShowContactPhotosSubtitle =>
      '최근 화면에 연락처 사진을 표시합니다. 기본적으로 꺼져 있습니다.';

  @override
  String get recentsAvatarShape => '최근 아바타 모양';

  @override
  String get recentsAvatarShapeSubtitle => '최근 화면에서만 아바타에 사용되는 모양';

  @override
  String get contactAvatarSize => '연락처 아바타 크기';

  @override
  String get contactAvatarSizeSubtitle => '연락처, 즐겨찾기 및 연락처 세부 정보의 아바타 크기';

  @override
  String get recentsAvatarSize => '최근 항목 아바타 크기';

  @override
  String get recentsAvatarSizeSubtitle => '최근 목록의 아바타 크기';

  @override
  String get openDialpadOnLaunch => '앱 실행 시 다이얼 패드 열기';

  @override
  String get openDialpadOnLaunchSubtitle => '앱을 열 때 다이얼 패드 표시';

  @override
  String get dialpadDeleteButton => '삭제 버튼';

  @override
  String get dialpadDeleteColorDefault => '테마 색상';

  @override
  String get dialpadDeleteSize => '크기';

  @override
  String get customDialpadDeletePicker => '삭제 버튼 색상';

  @override
  String get contactPhotoPreviewContacts => '연락처';

  @override
  String get contactPhotoPreviewRecents => '최근';

  @override
  String get contactPhotoPreviewBothOn => '연락처 및 최근 항목에 표시된 사진';

  @override
  String get contactPhotoPreviewRecentsOff =>
      '연락처에 있는 사진만 - 최근 항목에는 이니셜이 표시됩니다.';

  @override
  String get contactPhotoPickFromGallery => '갤러리에서 선택';

  @override
  String get contactPhotoRemove => '사진 삭제';

  @override
  String get contactPhotoUpdated => '연락처 사진이 업데이트되었습니다.';

  @override
  String get contactPhotoRemoved => '연락처 사진이 삭제되었습니다.';

  @override
  String get contactPhotoPickError => '연락처 사진을 업데이트할 수 없습니다.';

  @override
  String get contactPhotoCropTitle => '사진 자르기';

  @override
  String get contactPhotoCropDone => '완료';

  @override
  String get contactPhotoCropCancel => '취소';

  @override
  String get appIcon => '앱 아이콘';

  @override
  String get answerMethod => '답변 방법';

  @override
  String get answerSlide => '슬라이드하여 답변';

  @override
  String get answerSlideSubtitle => 'Google Phone처럼 바를 왼쪽/오른쪽으로 스와이프하세요.';

  @override
  String get answerButton => '버튼 탭';

  @override
  String get answerButtonSubtitle => '응답 또는 거부 버튼을 탭하세요.';

  @override
  String get answerHuawei => '화웨이 스타일';

  @override
  String get answerHuaweiSubtitle => '전화를 받으려면 원을 녹색 전화로 드래그하세요.';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - 녹색/빨간색으로 드래그';

  @override
  String get answerWithVolumeKey => '통화 수신 키';

  @override
  String get answerWithVolumeKeySubtitle => '음량 버튼으로 수신 전화에 응답합니다';

  @override
  String get endCallWithPowerKey => '통화 종료 키';

  @override
  String get endCallWithPowerKeySubtitle => '전원 버튼으로 수신 전화를 거절하거나 현재 통화를 종료합니다';

  @override
  String get calling => '부름';

  @override
  String get callDisplay => '통화 표시';

  @override
  String get callDisplaySubtitleDefault => '이름과 전화번호 표시';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => '수신 시에만 이름 지정';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => '발신시에만 이름';

  @override
  String get callDisplaySubtitleNameOnlyInCall => '통화 중에만 이름을 지정하세요.';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => '수신 시 SIM이 숨겨짐';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => '발신시 SIM이 숨겨짐';

  @override
  String get callDisplaySubtitleSimHiddenInCall => '통화 중에 SIM이 숨겨졌습니다.';

  @override
  String get incomingUi => '수신 전화';

  @override
  String get incomingUiSubtitleDefault => '잠금 및 잠금 해제 시 전체 화면';

  @override
  String get incomingUiSheetTitle => '수신 전화';

  @override
  String get incomingUiWhenLocked => '휴대전화가 잠겨 있을 때';

  @override
  String get incomingUiWhenUnlocked => '홈 화면 또는 다른 앱에서';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Nothing Dialer 내부에 있는 동안 수신 전화는 앱 내 카드를 사용합니다. 홈 화면이나 다른 앱에서는 시스템 팝업이 사용됩니다.';

  @override
  String get incomingUiStyleFullscreen => '전체 화면';

  @override
  String get incomingUiStyleFullscreenSubtitle => '잠금 화면 또는 현재 앱 위에 표시하여 응답';

  @override
  String get incomingUiStylePopup => '팝업';

  @override
  String get incomingUiStylePopupSubtitle => '응답 및 거절 버튼이 있는 상단 카드';

  @override
  String get incomingUiFullScreenPermissionTitle => '잠금 화면 전체 화면';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android에서 Nothing Dialer의 전체 화면 알림을 허용해야 통화가 잠금 화면을 덮을 수 있습니다.';

  @override
  String get incomingUiFullScreenPermissionAction => '설정에서 허용';

  @override
  String get callDisplaySheetTitle => '통화 표시';

  @override
  String get callDisplayHideNumberSection => '전화번호 숨기기';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      '저장된 연락처에만 해당됩니다. 알 수 없는 번호에는 여전히 해당 번호가 표시됩니다.';

  @override
  String get callDisplayHideSimSection => '통화 SIM 숨기기';

  @override
  String get callDisplayHideNumberIncoming => '수신 전화';

  @override
  String get callDisplayHideNumberOutgoing => '발신 전화';

  @override
  String get callDisplayHideNumberInCall => '통화 중';

  @override
  String get callDisplayHideSimIncoming => '수신 전화';

  @override
  String get callDisplayHideSimOutgoing => '발신 전화';

  @override
  String get callDisplayHideSimInCall => '통화 중';

  @override
  String get defaultSim => '기본 SIM';

  @override
  String get simIconColor => 'SIM 아이콘 색상';

  @override
  String simIconColorFor(String label) {
    return '$label 아이콘 색상';
  }

  @override
  String get simIconColorSubtitle => '통화 기록에 배지';

  @override
  String get simIconColorDefault => '테마 기본값';

  @override
  String get simIconStyleOutline => '개요';

  @override
  String get simIconStyleFill => '채우기';

  @override
  String get simIconStyleSection => '스타일';

  @override
  String get simIconBadgeColor => '색상';

  @override
  String get customSimIconColorPicker => '맞춤 SIM 아이콘 색상';

  @override
  String get askEveryTime => '매번 물어보세요';

  @override
  String get askEveryTimeSubtitle => '통화할 때마다 SIM 선택 도구 표시';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'SIM 카드를 찾을 수 없습니다.';

  @override
  String couldNotLoadSims(String error) {
    return 'SIM을 로드할 수 없습니다: $error';
  }

  @override
  String get allFavourites => '모든 즐겨찾기';

  @override
  String get allFavouritesSubtitle => '연락처에서 재정렬, 제거 및 추가';

  @override
  String get blockedNumbers => '차단된 번호';

  @override
  String get blockedNumbersSubtitle => '번호 보기 및 차단 해제';

  @override
  String get soundsAndVibration => '소리와 진동';

  @override
  String get soundsAndVibrationSubtitle => '벨소리, 진동, 다이얼 패드 톤';

  @override
  String couldNotOpenSettings(String error) {
    return '설정을 열 수 없습니다: $error';
  }

  @override
  String get frequentlyContacted => '자주 연락하는 사람';

  @override
  String get numberOfRecords => '레코드 수';

  @override
  String get timePeriod => '기간';

  @override
  String get periodLast24Hours => '지난 24시간';

  @override
  String get periodLast24HoursSubtitle => '지난 날의 전화';

  @override
  String get periodLast7Days => '지난 7일';

  @override
  String get periodLast7DaysSubtitle => '지난주에 걸려온 전화';

  @override
  String get periodLast30Days => '지난 30일';

  @override
  String get periodLast30DaysSubtitle => '지난달에 걸려온 전화';

  @override
  String get periodLast12Months => '지난 12개월';

  @override
  String get periodLast12MonthsSubtitle => '작년에 걸려온 전화';

  @override
  String get periodAllTime => '모든 시간';

  @override
  String get periodAllTimeSubtitle => '전체 통화 내역';

  @override
  String get frequentMaxOff => '끄다';

  @override
  String frequentMaxCount(int count) {
    return '$count 연락처';
  }

  @override
  String get torchBlink => '토치 블링크';

  @override
  String get torchIncomingCall => '수신 전화 토치';

  @override
  String get torchOutgoingCall => '발신 통화 토치';

  @override
  String get torchOngoingCall => '진행중인 통화 토치';

  @override
  String get torchIncomingInterval => '들어오는 깜박임 간격';

  @override
  String get torchOutgoingInterval => '나가는 깜박임 간격';

  @override
  String get torchOngoingInterval => '지속적인 깜박임 간격';

  @override
  String get torchOff => '끄다';

  @override
  String get torchOffIncomingSubtitle => '벨이 울리는 동안 횃불이 울리지 않음';

  @override
  String get torchOffOutgoingSubtitle => '전화를 거는 동안 손전등이 없습니다.';

  @override
  String get torchOffOngoingSubtitle => '활성 통화 중에는 손전등이 없습니다.';

  @override
  String get torchFixedInterval => '고정 간격';

  @override
  String get torchFixedIntervalSubtitle => '설정된 속도로 깜박임';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds초';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds 깜박임';
  }

  @override
  String get flashlightUnavailable => '이 기기에서는 손전등을 사용할 수 없습니다.';

  @override
  String get glyphLights => '글리프 라이트';

  @override
  String get glyphCallingAnimation => '글리프 호출 애니메이션';

  @override
  String get glyphOngoingAnimation => 'Glyph 진행 중인 통화 애니메이션';

  @override
  String get glyphNone => '없음';

  @override
  String get glyphNoneOutgoingSubtitle => '발신 통화에 대한 글리프 표시등 비활성화';

  @override
  String get glyphNoneInCallSubtitle => '통화 중일 때 글리프 조명 비활성화';

  @override
  String get glyphBreathProgress => '호흡 및 진행';

  @override
  String get glyphBreathProgressSubtitle => '65초 동안 라인이 채워지는 동안 조명이 숨쉬게 됩니다.';

  @override
  String get glyphAccumulate => '모으다';

  @override
  String get glyphAccumulateSubtitle => '조명 C1-C4에 애니메이션 축적';

  @override
  String get glyphSingle => '하나의';

  @override
  String get glyphSingleSubtitle => 'C1-C4를 가로질러 이동하는 단일 조명';

  @override
  String get glyphBreath => '호흡';

  @override
  String get glyphBreathSubtitle => '조명과 속도 선택';

  @override
  String get glyphSteady => '꾸준한';

  @override
  String get glyphSteadySubtitle => '선택한 조명은 계속 켜져 있습니다.';

  @override
  String get breathSettings => '호흡 설정';

  @override
  String get activeLights => '활성 조명';

  @override
  String lightsCount(int count) {
    return '$count 조명';
  }

  @override
  String get speedSettings => '속도 설정';

  @override
  String speedSettingsDelay(int ms) {
    return '${ms}ms 지연';
  }

  @override
  String get durationAndSpeed => '기간 및 속도';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return '$duration초 지속 시간, ${interval}ms 간격';
  }

  @override
  String get cancel => '취소';

  @override
  String get done => '완료';

  @override
  String get save => '구하다';

  @override
  String get block => '차단하다';

  @override
  String get delete => '삭제';

  @override
  String get recents => '최근';

  @override
  String get contacts => '콘택트 렌즈';

  @override
  String get hideFavouritesOnRecents => '최근 항목에서 즐겨찾기 숨기기';

  @override
  String get showFavouritesOnRecents => '최근 항목에 즐겨찾기 표시';

  @override
  String get ongoingCall => '진행 중인 통화';

  @override
  String get setAsDefaultTitle => '다음으로 설정\n기본값';

  @override
  String get setAsDefaultBody =>
      'Nothing Dialer를 사용하려면 기본 전화 앱으로 설정해야 합니다. 이를 통해 통화를 관리하고, 기록을 보고, 글리프 애니메이션을 사용할 수 있습니다.';

  @override
  String get setAsDefaultButton => '기본값으로 설정';

  @override
  String get nothingDialerBrand => '아무것도 다이얼러 1';

  @override
  String get favourites => '즐겨찾기';

  @override
  String get addFavourite => '즐겨찾기 추가';

  @override
  String get favouritesDrawerHint =>
      '메뉴를 사용하여 연락처를 추가하세요. 서랍 바깥쪽을 탭하거나 밀어서 닫으세요. 세부정보에서 연락처에 별표를 표시하거나 최근 통화에서 통화를 길게 누르세요.';

  @override
  String get menu => '메뉴';

  @override
  String get noFavouritesYet => '아직 즐겨찾기가 없습니다.\n메뉴를 열어 추가하거나 연락처에 별표를 표시하세요.';

  @override
  String get contactsPermissionNeeded => '연락처 권한이 필요합니다';

  @override
  String get chooseContact => '연락처 선택';

  @override
  String get noPhone => '전화 없음';

  @override
  String get pickNumber => '번호 선택';

  @override
  String get contactHasNoPhone => '이 연락처에는 전화번호가 없습니다.';

  @override
  String get blockNumber => '블록 번호';

  @override
  String get enterPhoneNumber => '전화번호를 입력하세요';

  @override
  String unblockedDisplay(String display) {
    return '차단 해제됨 $display';
  }

  @override
  String get couldNotUnblockNumber => '번호 차단을 해제할 수 없습니다.';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked 차단됨 • $matched 일치함';
  }

  @override
  String get contactsPermissionMissing => '연락처 권한이 없습니다. 수정하려면 탭하세요.';

  @override
  String get noBlockedNumbers => '차단된 번호 없음';

  @override
  String get unknownContact => '알 수 없는 연락처';

  @override
  String get unblock => '차단 해제';

  @override
  String get permissionNeeded => '권한이 필요합니다';

  @override
  String get grantPhonePermission => '통화 기록을 보려면 전화 권한을 부여하세요.';

  @override
  String get grantContactsPermission => '연락처에게 주소록을 볼 수 있는 권한을 부여하세요.';

  @override
  String get openSettings => '설정 열기';

  @override
  String get tryAgain => '다시 시도하세요';

  @override
  String get couldNotLoadContacts => '연락처를 로드할 수 없습니다.';

  @override
  String get contactsLoadError => '주소록을 읽는 중에 문제가 발생했습니다.';

  @override
  String get noContactsFound => '연락처를 찾을 수 없습니다.';

  @override
  String get contactsEmptySubtitle => '기기의 연락처가 여기에 표시됩니다.';

  @override
  String get searchContacts => '연락처 검색…';

  @override
  String get searchRecentCalls => '최근 통화 검색';

  @override
  String get fromContacts => '연락처에서';

  @override
  String get recentsSearchSection => '최근 검색';

  @override
  String get recentsSearchShowContacts => '검색에 연락처 표시';

  @override
  String get recentsSearchShowContactsSubtitle =>
      '최근 항목을 검색하는 동안 통화 기록 결과 아래에 주소록에서 일치하는 사람도 표시됩니다.';

  @override
  String get showMailSyncedContacts => '메일 동기화 연락처 표시';

  @override
  String get showMailSyncedContactsInfoBody => '전화번호 없이 이메일에서 추가된 사람도 포함합니다.';

  @override
  String get voiceSearch => '음성 검색';

  @override
  String get createNewContact => '새 연락처 만들기';

  @override
  String callError(String error) {
    return '통화 오류: $error';
  }

  @override
  String get noRecentCalls => '최근 통화 없음';

  @override
  String get callHistoryEmpty => '통화 기록이 여기에 표시됩니다.';

  @override
  String get loadMore => '더 로드하기';

  @override
  String get frequentlyContactedHeader => '자주 연락하는 사람';

  @override
  String get recentHistory => '최근 역사';

  @override
  String get noFavouritesRecentsHint =>
      '아직 즐겨찾기가 없습니다. 연락처에 별표를 표시하거나, 통화를 길게 누르거나, 즐겨찾기 탭을 사용하세요.';

  @override
  String get copyNumber => '번호 복사';

  @override
  String get editNumberBeforeCall => '통화 전 번호 수정';

  @override
  String get removeFromFavourites => '즐겨찾기에서 제거';

  @override
  String get addToFavourites => '즐겨찾기에 추가';

  @override
  String get blockNumberQuestion => '블록 번호?';

  @override
  String blockNumberConfirm(String number) {
    return '$number로부터 더 이상 전화나 문자를 받지 않습니다.';
  }

  @override
  String get blocked => '막힌';

  @override
  String get couldNotBlock => '차단할 수 없습니다.';

  @override
  String get contactNotOnDevice => '이 기기에 연락처가 저장되지 않았습니다.';

  @override
  String get unblocked => '차단 해제됨';

  @override
  String get numberCopied => '복사된 번호';

  @override
  String get showLess => '간략히 보기';

  @override
  String get showAllTimes => '모든 시간 표시';

  @override
  String mostRecent(String time) {
    return '가장 최근 · $time';
  }

  @override
  String get videoCall => '영상통화';

  @override
  String get couldNotPlaceVideoCall => '화상 통화를 걸 수 없습니다.';

  @override
  String get message => '메시지';

  @override
  String get couldNotOpenMessaging => '메시지 앱을 열 수 없습니다.';

  @override
  String get history => '역사';

  @override
  String get viewContact => '연락처 보기';

  @override
  String get addToContact => '연락처에 추가';

  @override
  String get callTypeMissed => '놓친';

  @override
  String get callTypeRejected => '거부됨';

  @override
  String get callTypeIncoming => '들어오는';

  @override
  String get callTypeOutgoing => '나가는';

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String get justNow => '방금';

  @override
  String minutesAgo(int count) {
    return '$count분 전';
  }

  @override
  String hoursAgo(int count) {
    return '$count시간 전';
  }

  @override
  String get filterAll => '모두';

  @override
  String get filterMissed => '놓친';

  @override
  String get filterContacts => '콘택트 렌즈';

  @override
  String get filterNonContacts => '비접촉';

  @override
  String get iconUpdated => '아이콘이 업데이트되었습니다. 홈 화면을 새로 고치는 데 잠시 시간이 걸릴 수 있습니다.';

  @override
  String get iconSavedRelease => '선택사항이 저장되었습니다. 릴리스 빌드에서 홈 화면 아이콘이 업데이트됩니다.';

  @override
  String couldNotChangeIcon(String error) {
    return '아이콘을 변경할 수 없습니다: $error';
  }

  @override
  String get launcherClassicBlack => '클래식(블랙)';

  @override
  String get launcherLight => '빛';

  @override
  String get launcherNothingRed => '빨간색은 없습니다';

  @override
  String get launcherNothingBlue => 'Nothing 블루';

  @override
  String get launcherNothingGreen => 'Nothing 그린';

  @override
  String get launcherSolidGreen => '단색 그린';

  @override
  String get launcherSolidBlue => '단색 블루';

  @override
  String get launcherDarkGrey => '다크 그레이';

  @override
  String get launcherCream => '크림';

  @override
  String get launcherRetroPhone => '레트로폰';

  @override
  String get launcherRetroPhoneLight => '레트로폰(라이트)';

  @override
  String get voiceSearchUnavailable => '이 기기에서는 음성 검색을 사용할 수 없습니다.';

  @override
  String voiceSearchFailed(String error) {
    return '음성 검색 실패: $error';
  }

  @override
  String get customColor => '관습';

  @override
  String get selectColor => '색상 선택';

  @override
  String get reset => '다시 놓기';

  @override
  String get simPickerTitle => 'SIM을 선택하세요';

  @override
  String get simChooseForCall => '이 통화에 SIM을 선택하세요';

  @override
  String get defaultSimAsk => '매번 물어보세요';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => '연락처';

  @override
  String get call => '부르다';

  @override
  String get share => '공유하다';

  @override
  String get favourite => '가장 좋아하는';

  @override
  String get unfavourite => '마음에 들지 않는';

  @override
  String get blockContact => '연락 차단';

  @override
  String get unblockContact => '연락처 차단 해제';

  @override
  String get deleteContact => '연락처 삭제';

  @override
  String get phone => '핸드폰';

  @override
  String get email => '이메일';

  @override
  String get ringtone => '벨소리';

  @override
  String get defaultRingtone => '기본';

  @override
  String get simForContact => '이 연락처의 SIM';

  @override
  String get callHistoryTitle => '통화 기록';

  @override
  String get noCallsWithNumber => '이 번호로 전화가 오지 않습니다';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String get glyphAnimationStyle => '글리프 애니메이션';

  @override
  String get inCallGlyphAnimationStyle => '통화 중 글리프 애니메이션';

  @override
  String get recordsOff => '끄다';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => '기본 SIM';

  @override
  String get nothingPhoneOnly => '없음 전화만 가능';

  @override
  String get nothingPhoneOnlySubtitle => 'Glyph 기능에는 Nothing Phone이 필요합니다.';

  @override
  String get custom => '관습';

  @override
  String presetColorHex(String hex) {
    return '사전 설정 · $hex';
  }

  @override
  String customColorHex(String hex) {
    return '맞춤 · $hex';
  }

  @override
  String get oneContact => '연락처 1개';

  @override
  String upToContacts(int count) {
    return '최대 $count 연락처';
  }

  @override
  String get answerButtonTapSubtitle => '답변하려면 버튼을 탭하세요.';

  @override
  String get filterCalls => '통화 필터링';

  @override
  String get filterTooltip => '필터';

  @override
  String get settingsTooltip => '설정';

  @override
  String get filterAllSubtitle => '전체 통화 기록';

  @override
  String get filterMissedSubtitle => '누락 및 거부됨';

  @override
  String get filterContactsSubtitle => '저장된 연락처와 일치하는 통화';

  @override
  String get filterNonContactsSubtitle => '주소록에 없는 번호';

  @override
  String ongoingCallWithDetail(String detail) {
    return '진행 중인 통화: $detail';
  }

  @override
  String get defaultSimForCalls => '통화용 기본 SIM';

  @override
  String get blinkInterval => '깜박임 간격';

  @override
  String get close => '닫다';

  @override
  String get frequentlyContactedInfoBody =>
      '선택한 기간 동안 각 전화번호에 대해 수신, 발신, 부재중 또는 거부된 전화 수를 기준으로 최근 탭 상단에 가장 많이 전화한 전화번호를 표시합니다.\n\n레코드 수: 이 기능을 끄려면 0으로 설정하세요. 1~20을 사용하여 많은 주요 연락처를 표시합니다.\n\n기간은 하나 이상의 연락처가 표시되는 경우에만 적용됩니다.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count 조명, ${ms}ms 속도';
  }

  @override
  String get deleteContactQuestion => '연락처를 삭제하시겠습니까?';

  @override
  String get deleteContactBody => '이 연락처는 기기에서 영구적으로 삭제됩니다.';

  @override
  String get blockContactQuestion => '연락을 차단하시겠습니까?';

  @override
  String get unblockContactQuestion => '연락처 차단을 해제하시겠습니까?';

  @override
  String get blockContactBody => '더 이상 이 연락처로부터 전화나 문자를 받지 않습니다.';

  @override
  String get unblockContactBody => '이 연락처로부터 전화와 문자를 받기 시작합니다.';

  @override
  String get contactBlocked => '연락처가 차단되었습니다.';

  @override
  String get contactUnblocked => '연락처가 차단 해제되었습니다.';

  @override
  String get noPhoneNumbersToBlock => '차단할 전화번호가 없습니다.';

  @override
  String get simSameAsSystem => '시스템과 동일';

  @override
  String get simSameAsSystemSubtitle => '설정에서 기본 SIM을 따릅니다.';

  @override
  String get simAskEveryTimeForContact => '이 연락처에 대해 SIM 선택기를 항상 표시합니다.';

  @override
  String get ringtoneSetForContact => '이 연락처에 대해 전역적으로 벨소리가 설정되었습니다.';

  @override
  String get ringtoneClearedForContact => '연락처 벨소리를 기본값으로 재설정';

  @override
  String get ringtoneSilent => '침묵';

  @override
  String failedPickRingtone(String error) {
    return '벨소리 선택 실패: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return '벨소리를 설정하지 못했습니다: $error';
  }

  @override
  String genericError(String error) {
    return '오류: $error';
  }

  @override
  String get noCallHistoryFound => '통화 기록을 찾을 수 없습니다.';

  @override
  String get speedDialVoicemail => '단축 다이얼: 음성 메일';

  @override
  String shareContactSubject(String name) {
    return '연락처: $name';
  }

  @override
  String get contactInfo => '연락처 정보';

  @override
  String get dontAskAgainSim => '다시 묻지 마세요';

  @override
  String get simDontAskAgainSubtitle => '이 SIM을 기본값으로 사용(설정에서 변경)';

  @override
  String get addContact => '연락처 추가';

  @override
  String get createContact => '연락처 만들기';

  @override
  String get paste => '반죽';

  @override
  String get clear => '분명한';

  @override
  String get returnToCall => '통화로 돌아가기';

  @override
  String get numberOfRecordsTitle => '레코드 수';

  @override
  String get recordsPickerSubtitle => '표시할 자주 연락하는 항목 수(0 = 꺼짐)';

  @override
  String get torchInfoTitle => '토치 깜박임';

  @override
  String get torchInfoBody =>
      '전화 수신, 발신 또는 통화 진행 중에 카메라 플래시를 깜박입니다. Glyph 조명과 무관합니다.';

  @override
  String get glyphMapTitle => '글리프 레이아웃';

  @override
  String get glyphMapBody =>
      'Phone 1 Glyph LED 영역이 없습니다. 발신 및 통화 중 애니메이션은 이러한 채널을 사용합니다.';

  @override
  String get answerMethodTitle => '답변 방법';

  @override
  String get glyphOutgoingCallStyleTitle => '발신 통화 스타일';

  @override
  String get glyphInCallAnimationTitle => '글리프 통화 중 애니메이션';

  @override
  String get themePickerTitle => '주제';

  @override
  String get torchIncomingTitle => '수신 전화 토치';

  @override
  String get torchOutgoingTitle => '발신 통화 토치';

  @override
  String get torchOngoingTitle => '진행중인 통화 토치';

  @override
  String get timePeriodTitle => '기간';

  @override
  String get ok => '좋아요';

  @override
  String get confirmDeleteCall => '이 통화를 기록에서 삭제하시겠습니까?';

  @override
  String get confirmDeleteAllCalls => '이 번호로 걸려온 통화를 모두 삭제하시겠습니까?';

  @override
  String get whatsapp => '왓츠앱';

  @override
  String get sendMessage => '메시지 보내기';

  @override
  String get addToExistingContactAction => '연락처에 추가';

  @override
  String get mobileLabel => '이동하는';

  @override
  String get callingSimForContactTitle => '이 연락처에 SIM에 전화 거는 중';

  @override
  String get contactSettings => '연락처 설정';

  @override
  String get setCallingSim => '통화 SIM 설정';

  @override
  String get contactRingtone => '연락처 벨소리';

  @override
  String get shareContact => '연락처 공유';

  @override
  String get blockNumbers => '블록 번호';

  @override
  String get unblockNumbers => '번호 차단 해제';

  @override
  String get connectedApps => '연결된 앱';

  @override
  String get simNotSet => '설정되지 않음';

  @override
  String get ringtoneDefault => '기본';

  @override
  String get customRingtone => '관습';

  @override
  String get aboutSection => '에 대한';

  @override
  String get aboutFeedbackSection => '정보 및 피드백';

  @override
  String get aboutDescription =>
      '아무것도 다이얼러는 오픈 소스입니다. 개발자라면 코드를 탐색하고 기여할 수 있습니다.';

  @override
  String get aboutViewSource => 'GitHub에서 보기';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => '링크를 열 수 없습니다.';

  @override
  String get reviewSection => '검토';

  @override
  String get reviewDescription =>
      '아무것도 다이얼러를 즐기고 계십니까? Google Play에서의 평가는 다른 사람들이 앱을 찾는 데 도움이 됩니다.';

  @override
  String get reviewRateOnPlay => 'Google Play에서 평가하기';

  @override
  String get reviewRateOnPlaySubtitle => 'Play 스토어 목록을 엽니다.';

  @override
  String get reviewCouldNotOpen => 'Google Play를 열 수 없습니다.';

  @override
  String get breathSpeed => '호흡 속도';

  @override
  String get breathSpeedBlinkHint => '낮음 = 깜박임, 높음 = 느린 호흡';

  @override
  String get speedSliderHint => '낮음 = 빠름, 높음 = 느림';

  @override
  String get swatchDefault => '기본';

  @override
  String get customAccentColorPicker => '맞춤 강조 색상';

  @override
  String get customLightBackgroundPicker => '사용자 정의 밝은 배경';

  @override
  String get customDarkBackgroundPicker => '사용자 정의 어두운 배경';

  @override
  String get customCallBackgroundPicker => '맞춤 통화 배경';

  @override
  String get ongoingCallStyleTitle => '진행 중인 통화 스타일';

  @override
  String get glyphMapUnavailable => '글리프 지도를 사용할 수 없습니다.';

  @override
  String get animationDelayRange => '애니메이션 지연(1초 - 10초)';

  @override
  String get animationDelayRangeSingle => '애니메이션 지연(0.1초 - 10초)';

  @override
  String get inCallMute => '무음';

  @override
  String get inCallKeypad => '키패드';

  @override
  String get inCallSpeaker => '스피커';

  @override
  String get inCallMore => '더';

  @override
  String get inCallBluetooth => '블루투스';

  @override
  String get inCallPhone => '핸드폰';

  @override
  String get inCallAddCall => '통화 추가';

  @override
  String get inCallChangeSim => 'SIM 변경';

  @override
  String get inCallDecline => '감소';

  @override
  String get inCallAnswer => '답변';

  @override
  String get inCallMessage => '메시지';

  @override
  String get inCallCalling => '부름…';

  @override
  String get inCallIncoming => '전화 수신';

  @override
  String get inCallSelectSim => 'SIM을 선택하세요…';

  @override
  String get inCallSwitchingSim => 'SIM 전환 중…';

  @override
  String get inCallCallEnded => '통화가 종료되었습니다.';

  @override
  String inCallCallingVia(String sim) {
    return '$sim로 전화 걸기';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return '<b>$sim</b>로 전화 걸기';
  }

  @override
  String get inCallChooseSim => '이 통화에 SIM을 선택하세요';

  @override
  String get inCallDragAnswerDecline =>
      '응답하려면 오른쪽으로 드래그하세요. 거부하려면 왼쪽으로 드래그하세요.';

  @override
  String inCallMobileNumber(String number) {
    return '모바일 $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (현재)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return '에서 <b>$sim</b>로 전화하세요.';
  }

  @override
  String get inCallCallFrom => '다음에서 전화 걸기';

  @override
  String get inCallUnknown => '알려지지 않은';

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
  String get selectContactRingtone => '연락처 벨소리 선택';

  @override
  String get speakToSearchPrompt => '음성으로 검색';

  @override
  String get phonePermissionRequired => '전화 권한이 필요합니다';

  @override
  String callFailed(String error) {
    return '통화 실패: $error';
  }

  @override
  String get callPermissionDenied => '통화 권한이 거부되었습니다.';

  @override
  String get alreadyDefaultDialer => '이미 기본 다이얼러로 설정되어 있습니다.';

  @override
  String get resetCustomization => '맞춤설정 재설정';

  @override
  String get resetCustomizationSubtitle => '선택한 설정을 기본값으로 복원';

  @override
  String get resetCustomizationInfoTitle => '재설정되는 항목';

  @override
  String get resetCustomizationInfoBody =>
      '기본값으로 돌아갑니다.\n\n• 언어(기기 기본값)\n• 테마, 배경, 악센트 및 통화 배경 색상\n• 글꼴 및 앱 아이콘\n• SIM 배지 색상 및 스타일\n• 응답 방법\n• 통화 중 표시등 깜박임\n• 문자 통화 및 통화 중 애니메이션\n• 자주 연락하는 항목(횟수 및 기간)\n\n변경되지 않음: 기본 SIM, 차단된 번호, 최근 항목 검색 및 즐겨찾기.';

  @override
  String get resetCustomizationConfirmTitle => '맞춤설정을 재설정하시겠습니까?';

  @override
  String get resetCustomizationConfirmBody =>
      '선택한 설정이 기본값으로 돌아갑니다. 기본 SIM, 차단된 번호, 최근 통화, 즐겨찾기는 그대로 유지됩니다.';

  @override
  String get resetCustomizationDone => '설정이 기본값으로 재설정됨';

  @override
  String get defaultDialerTitle => '기본 앱으로\n설정';

  @override
  String get defaultDialerBody =>
      'Nothing Dialer를 사용하려면 기본 전화 앱으로 설정해야 합니다. 이를 통해 통화 관리, 기록 보기, Glyph 애니메이션을 사용할 수 있습니다.';

  @override
  String get defaultDialerButton => '기본 앱으로 설정';

  @override
  String get appIconPickerTitle => '앱 아이콘';

  @override
  String get iconUpdatedApplied =>
      '아이콘이 업데이트되었습니다. 홈 화면이 새로고침되는 데 잠시 시간이 걸릴 수 있습니다.';

  @override
  String get iconUpdatedSaved => '선택이 저장되었습니다. 홈 화면 아이콘은 출시 빌드에서 업데이트됩니다.';

  @override
  String get contactAvatarStyleNormal => '일반';

  @override
  String get contactAvatarStyleNothing => 'Nothing 스타일';

  @override
  String contactsCount(int count) {
    return '연락처 $count개';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '선택한 기간 내 통화 $count건';
  }

  @override
  String get notifChannelOngoingCalls => '진행 중인 통화';

  @override
  String get notifChannelIncomingCalls => '수신 전화';

  @override
  String get notifChannelMissedCalls => '부재중 전화';

  @override
  String notifIncomingCallFrom(String number) {
    return '$number에서 걸려온 전화';
  }

  @override
  String get notifTapToReturn => '통화로 돌아가려면 탭하세요';

  @override
  String get inCallUnmute => '음소거 해제';

  @override
  String get inCallEnd => '종료';

  @override
  String get missedCallSingle => '부재중 전화';

  @override
  String missedCallCount(int count) {
    return '부재중 전화 $count건';
  }

  @override
  String get missedCallBack => '다시 걸기';

  @override
  String get nativeGrantPhonePermissionCallback => '다시 전화를 걸려면 전화 권한을 허용하세요';

  @override
  String get nativeCannotPlaceCall => '전화를 걸 수 없습니다';

  @override
  String get nativeCallFailedGeneric => '통화 실패';

  @override
  String get quickReplyInClass => '수업 중입니다';

  @override
  String get quickReplyCallBack => '다시 전화드리겠습니다.';

  @override
  String get quickReplyCallLater => '나중에 전화드리겠습니다.';

  @override
  String get quickReplyInBus => '버스 안입니다';

  @override
  String get quickReplyWriteOwn => '직접 입력...';

  @override
  String get nativeNoSpeechRecognizer =>
      '이 기기에 음성 인식기가 설치되어 있지 않습니다. Google 앱을 설치하거나 Device Speech Services를 활성화하세요.';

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
