// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Trình quay số không có gì';

  @override
  String get settings => 'Cài đặt';

  @override
  String get settingsSearchHint => 'Cài đặt tìm kiếm';

  @override
  String get settingsSearchNoResults => 'Không tìm thấy cài đặt nào';

  @override
  String get general => 'Tổng quan';

  @override
  String get appearanceSection => 'Ngoại hình';

  @override
  String get inCallScreenSection => 'Màn hình trong cuộc gọi';

  @override
  String get simAndCallsSection => 'SIM và cuộc gọi';

  @override
  String get callListsSection => 'Danh sách cuộc gọi';

  @override
  String get contactsAndRecentsSection => 'Danh bạ & thông tin gần đây';

  @override
  String get glyphCallingSection => 'Glyph - gọi';

  @override
  String get glyphOngoingSection => 'Glyph - trong khi gọi';

  @override
  String get torchIncomingGroup => 'Đang đến';

  @override
  String get torchOutgoingGroup => 'Đi';

  @override
  String get torchDuringCallGroup => 'Trong cuộc gọi';

  @override
  String get theme => 'chủ đề';

  @override
  String get themeSystemDefault => 'Mặc định hệ thống';

  @override
  String get themeLight => 'Ánh sáng';

  @override
  String get themeDark => 'Tối tăm';

  @override
  String get themeFollowSystem => 'Thực hiện theo cài đặt hệ thống';

  @override
  String get themeAlwaysLight => 'Luôn sử dụng giao diện nhẹ nhàng';

  @override
  String get themeAlwaysDark => 'Luôn sử dụng giao diện tối';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageDeviceDefault => 'Mặc định của thiết bị';

  @override
  String get languagePickerTitle => 'Ngôn ngữ';

  @override
  String get languageSearchHint => 'Tìm kiếm ngôn ngữ';

  @override
  String get font => 'Phông chữ';

  @override
  String get fontSystem => 'Mặc định hệ thống';

  @override
  String get fontNdot => 'Không có gì (NDot)';

  @override
  String get fontSerif => 'Roboto Serif';

  @override
  String get fontNoto => 'Noto';

  @override
  String get fontNotoInfo =>
      'Một số phông chữ không hỗ trợ mọi hệ chữ viết. Hãy tải xuống gói này để mọi ngôn ngữ hiển thị đúng.';

  @override
  String get fontNotoAlreadyDownloaded =>
      'Các phông chữ này đã được tải xuống trên thiết bị này.';

  @override
  String get fontNotoDownload => 'Phông chữ đa ngôn ngữ';

  @override
  String get fontNotoDownloading => 'Đang tải xuống…';

  @override
  String get fontNotoReady => 'Đã tải xuống';

  @override
  String get fontNotoDownloadFailed =>
      'Tải xuống phông chữ không thành công. Hãy kiểm tra kết nối của bạn và thử lại.';

  @override
  String get fontNotoUseAfterDownload =>
      'Tải phông chữ đa ngôn ngữ để hỗ trợ đầy đủ ngôn ngữ';

  @override
  String get fontPickerTitle => 'Phông chữ';

  @override
  String get fontPreviewSample => 'Trình quay số không có gì';

  @override
  String get fontAppWide => 'Phông chữ ứng dụng';

  @override
  String get fontApplyTo => 'Áp dụng cho';

  @override
  String get fontApplyEntireApp => 'Toàn bộ ứng dụng';

  @override
  String get fontApplyEntireAppSubtitle =>
      'Phông chữ giống nhau ở mọi nơi, kể cả trong cuộc gọi';

  @override
  String get fontApplyTitlesOnly => 'Tiêu đề & tiêu đề';

  @override
  String get fontApplyTitlesOnlySubtitle => 'Chỉ tiêu đề lớn và tiêu đề phần';

  @override
  String get fontApplyCustomize => 'Tùy chỉnh';

  @override
  String get fontApplyCustomizeSubtitle =>
      'Chọn phông chữ cho mỗi màn hình và loại văn bản';

  @override
  String get fontCustomizeSection => 'Tùy chỉnh theo màn hình';

  @override
  String get fontCustomizeScreenHint =>
      'Chọn phông chữ cho từng kiểu văn bản. Các kiểu không thay đổi sử dụng phông chữ ứng dụng ở trên.';

  @override
  String get fontResetScreen => 'Đặt lại';

  @override
  String get fontUsesAppDefault => 'Giống như phông chữ ứng dụng';

  @override
  String fontCustomizeRolesCount(int count) {
    return 'Kiểu tùy chỉnh $count';
  }

  @override
  String get fontCustomizeGroupCalls => 'Cuộc gọi và mọi người';

  @override
  String get fontCustomizeGroupDialer => 'Trình quay số';

  @override
  String get fontCustomizeGroupApp => 'Ứng dụng & hệ thống';

  @override
  String get fontCustomizeEditScreens =>
      'Chỉnh sửa phông chữ trên mỗi màn hình';

  @override
  String get fontCustomizeEditScreensSubtitle =>
      'Chạm vào màn hình, sau đó điều chỉnh kiểu văn bản';

  @override
  String fontCustomizeScreensCount(int count) {
    return 'Màn hình $count được tùy chỉnh';
  }

  @override
  String fontRolePickerTitle(String role) {
    return 'Phông chữ cho $role';
  }

  @override
  String get fontChipSystem => 'Hệ thống';

  @override
  String get fontChipNdot => 'NDot';

  @override
  String get fontChipSerif => 'Serif';

  @override
  String get fontChipNoto => 'Noto';

  @override
  String get fontRolePageTitle => 'Tiêu đề trang';

  @override
  String get fontRoleSectionHeader => 'Tiêu đề phần';

  @override
  String get fontRolePrimary => 'Văn bản chính';

  @override
  String get fontRoleSecondary => 'Văn bản phụ';

  @override
  String get fontRoleButton => 'Nút';

  @override
  String get fontRoleDialKey => 'Phím quay số';

  @override
  String get fontSurfaceRecents => 'Gần đây';

  @override
  String get fontSurfaceContacts => 'Danh bạ';

  @override
  String get fontSurfaceSettings => 'Cài đặt';

  @override
  String get fontSurfaceDialpad => 'Bàn phím quay số';

  @override
  String get fontSurfaceShell => 'Điều hướng';

  @override
  String get fontSurfaceDefaultDialer => 'Lời nhắc quay số mặc định';

  @override
  String get fontSurfaceFavourites => 'Yêu thích';

  @override
  String get fontSurfaceBlocked => 'Số bị chặn';

  @override
  String get fontSurfaceContactDetail => 'Chi tiết liên hệ';

  @override
  String get fontSurfaceCallHistory => 'Lịch sử cuộc gọi';

  @override
  String get fontSurfaceSheets => 'Tờ & bộ chọn';

  @override
  String get fontSurfaceInCall => 'Màn hình trong cuộc gọi';

  @override
  String fontSubtitleEntireApp(String font) {
    return '$font - toàn bộ ứng dụng';
  }

  @override
  String fontSubtitleTitlesOnly(String font) {
    return '$font - chỉ tiêu đề';
  }

  @override
  String get fontSubtitleCustomize => 'Tùy chỉnh trên mỗi màn hình';

  @override
  String get fontTextSizeSection => 'Kích thước văn bản';

  @override
  String get fontTextSizeTitle => 'Tiêu đề';

  @override
  String get fontTextSizeSubtitle => 'phụ đề';

  @override
  String get fontTextSizeContent => 'Nội dung văn bản';

  @override
  String get fontTextSizeHint =>
      'Kích thước hiện tại là ở giữa. Di chuyển nhỏ hơn hoặc lớn hơn khi cần thiết.';

  @override
  String get fontTextSizeDefault => 'Mặc định';

  @override
  String get fontTextSizeCustom => 'Kích thước tùy chỉnh';

  @override
  String get fontTextSizeReset => 'Đặt lại về mặc định';

  @override
  String get fontTextSizePreviewLabel => 'Xem trước';

  @override
  String get background => 'Lý lịch';

  @override
  String get accent => 'Giọng';

  @override
  String get lightBackground => 'Nền sáng';

  @override
  String get lightAccent => 'Giọng nhẹ';

  @override
  String get darkBackground => 'Nền tối';

  @override
  String get darkAccent => 'Giọng tối';

  @override
  String get callBackground => 'Nền cuộc gọi';

  @override
  String get contactPhotos => 'Ảnh liên hệ';

  @override
  String get contactPhotoDisplayMode => 'Chế độ hiển thị';

  @override
  String get contactPhotoModeOff => 'Tắt';

  @override
  String get contactPhotoModeOffSubtitle =>
      'Chỉ hiển thị tên viết tắt, không có ảnh liên hệ';

  @override
  String get contactPhotoModeAvatar => 'Hình đại diện';

  @override
  String get contactPhotoModeAvatarSubtitle =>
      'Hiển thị ảnh được cắt thành hình trong danh sách và cuộc gọi';

  @override
  String get contactPhotoModeFullscreen => 'Toàn màn hình';

  @override
  String get contactPhotoModeFullscreenSubtitle =>
      'Sử dụng ảnh liên hệ làm nền trên màn hình chi tiết và trong cuộc gọi';

  @override
  String get contactPhotoFullscreenPlacementSection => 'Vị trí nền';

  @override
  String get contactPhotoFullscreenPlacementFull => 'Toàn màn hình';

  @override
  String get contactPhotoFullscreenPlacementFullSubtitle =>
      'Ảnh lấp đầy toàn bộ màn hình phía sau nội dung';

  @override
  String get contactPhotoFullscreenPlacementTop => 'Vùng trên';

  @override
  String get contactPhotoFullscreenPlacementTopSubtitle =>
      'Ảnh ở nửa trên, thu phóng ít hơn, thấy rõ khuôn mặt hơn';

  @override
  String get contactPhotoFullscreenPlacementCenter => 'Giữa';

  @override
  String get contactPhotoFullscreenPlacementCenterSubtitle =>
      'Ảnh căn giữa theo chiều dọc trên màn hình';

  @override
  String get contactPhotoFullscreenPlacementBottom => 'Vùng dưới';

  @override
  String get contactPhotoFullscreenPlacementBottomSubtitle =>
      'Ảnh ở nửa dưới màn hình';

  @override
  String get contactAvatarShape => 'Hình đại diện';

  @override
  String get contactAvatarShapeSubtitle =>
      'Hình dạng được sử dụng cho hình đại diện trong danh bạ, mục yêu thích và trên màn hình cuộc gọi';

  @override
  String get contactAvatarShapeCircle => 'vòng tròn';

  @override
  String get contactAvatarShapeRoundedSquare => 'Hình vuông tròn';

  @override
  String get contactAvatarShapeSquircle => 'hình tròn';

  @override
  String get contactAvatarShapeDiamond => 'kim cương';

  @override
  String get contactAvatarShapeHexagon => 'lục giác';

  @override
  String get contactAvatarShapeOctagon => 'hình bát giác';

  @override
  String get contactAvatarShapeStar => 'Ngôi sao';

  @override
  String get contactAvatarShapeShield => 'Khiên';

  @override
  String get contactAvatarShapePentagon => 'Lầu Năm Góc';

  @override
  String get recentsContactPhotosSection => 'Gần đây';

  @override
  String get recentsShowContactPhotos => 'Hiển thị ảnh trong Gần đây';

  @override
  String get recentsShowContactPhotosSubtitle =>
      'Hiển thị ảnh liên hệ trên màn hình Gần đây. Tắt theo mặc định.';

  @override
  String get recentsAvatarShape => 'Hình đại diện gần đây';

  @override
  String get recentsAvatarShapeSubtitle =>
      'Hình dạng chỉ được sử dụng cho hình đại diện trên màn hình Gần đây';

  @override
  String get contactAvatarSize => 'Kích thước ảnh đại diện liên hệ';

  @override
  String get contactAvatarSizeSubtitle =>
      'Kích thước ảnh trong Danh bạ, Yêu thích và chi tiết liên hệ';

  @override
  String get recentsAvatarSize => 'Kích thước ảnh trong gần đây';

  @override
  String get recentsAvatarSizeSubtitle =>
      'Kích thước ảnh trong danh sách Gần đây';

  @override
  String get openDialpadOnLaunch => 'Mở bàn phím quay số khi khởi động';

  @override
  String get openDialpadOnLaunchSubtitle =>
      'Hiển thị bàn phím quay số khi mở ứng dụng';

  @override
  String get dialpadDeleteButton => 'Nút xóa';

  @override
  String get dialpadDeleteColorDefault => 'Màu chủ đề';

  @override
  String get dialpadDeleteSize => 'Kích thước';

  @override
  String get customDialpadDeletePicker => 'Màu nút xóa';

  @override
  String get contactPhotoPreviewContacts => 'Danh bạ';

  @override
  String get contactPhotoPreviewRecents => 'Gần đây';

  @override
  String get contactPhotoPreviewBothOn =>
      'Ảnh hiển thị trong danh bạ và Gần đây';

  @override
  String get contactPhotoPreviewRecentsOff =>
      'Chỉ ảnh trong danh bạ - Gần đây hiển thị tên viết tắt';

  @override
  String get contactPhotoPickFromGallery => 'Chọn từ thư viện';

  @override
  String get contactPhotoRemove => 'Xóa ảnh';

  @override
  String get contactPhotoUpdated => 'Đã cập nhật ảnh liên hệ';

  @override
  String get contactPhotoRemoved => 'Đã xóa ảnh liên hệ';

  @override
  String get contactPhotoPickError => 'Không thể cập nhật ảnh liên hệ';

  @override
  String get contactPhotoCropTitle => 'Cắt ảnh';

  @override
  String get contactPhotoCropDone => 'Xong';

  @override
  String get contactPhotoCropCancel => 'Hủy bỏ';

  @override
  String get appIcon => 'Biểu tượng ứng dụng';

  @override
  String get answerMethod => 'Phương pháp trả lời';

  @override
  String get answerSlide => 'Trượt để trả lời';

  @override
  String get answerSlideSubtitle =>
      'Vuốt sang trái/phải trên thanh, giống như Google Phone';

  @override
  String get answerButton => 'Nhấn nút';

  @override
  String get answerButtonSubtitle => 'Nhấn vào nút trả lời hoặc từ chối';

  @override
  String get answerHuawei => 'phong cách Huawei';

  @override
  String get answerHuaweiSubtitle =>
      'Kéo vòng tròn vào điện thoại xanh để trả lời';

  @override
  String get answerHuaweiTileSubtitle => 'Huawei - kéo sang xanh / đỏ';

  @override
  String get answerWithVolumeKey => 'Phím trả lời';

  @override
  String get answerWithVolumeKeySubtitle =>
      'Phím âm lượng trả lời cuộc gọi đến';

  @override
  String get endCallWithPowerKey => 'Phím kết thúc cuộc gọi';

  @override
  String get endCallWithPowerKeySubtitle =>
      'Nút nguồn từ chối cuộc gọi đến hoặc kết thúc cuộc gọi hiện tại';

  @override
  String get calling => 'Đang gọi';

  @override
  String get callDisplay => 'Hiển thị cuộc gọi';

  @override
  String get callDisplaySubtitleDefault => 'Hiển thị tên và số';

  @override
  String get callDisplaySubtitleNameOnlyIncoming => 'Chỉ tên khi đến';

  @override
  String get callDisplaySubtitleNameOnlyOutgoing => 'Chỉ tên khi gửi đi';

  @override
  String get callDisplaySubtitleNameOnlyInCall => 'Chỉ gọi tên khi gọi';

  @override
  String get callDisplaySubtitleSimHiddenIncoming => 'SIM bị ẩn khi đến';

  @override
  String get callDisplaySubtitleSimHiddenOutgoing => 'SIM ẩn khi gửi đi';

  @override
  String get callDisplaySubtitleSimHiddenInCall => 'SIM ẩn trong khi gọi';

  @override
  String get incomingUi => 'Cuộc gọi đến';

  @override
  String get incomingUiSubtitleDefault => 'Toàn màn hình khi khóa và mở khóa';

  @override
  String get incomingUiSheetTitle => 'Cuộc gọi đến';

  @override
  String get incomingUiWhenLocked => 'Khi điện thoại bị khóa';

  @override
  String get incomingUiWhenUnlocked =>
      'Trên màn hình chính hoặc trong ứng dụng khác';

  @override
  String get incomingUiWhenUnlockedSubtitle =>
      'Khi bạn đang ở trong Nothing Dialer, cuộc gọi đến dùng thẻ trong ứng dụng. Cửa sổ bật lên hệ thống được dùng trên màn hình chính hoặc trong ứng dụng khác.';

  @override
  String get incomingUiStyleFullscreen => 'Toàn màn hình';

  @override
  String get incomingUiStyleFullscreenSubtitle =>
      'Trả lời trên màn hình khóa hoặc ứng dụng hiện tại';

  @override
  String get incomingUiStylePopup => 'Cửa sổ bật lên';

  @override
  String get incomingUiStylePopupSubtitle =>
      'Thẻ phía trên có nút trả lời và từ chối';

  @override
  String get incomingUiFullScreenPermissionTitle => 'Toàn màn hình khi khóa';

  @override
  String get incomingUiFullScreenPermissionBody =>
      'Android phải cho phép thông báo toàn màn hình cho Nothing Dialer, nếu không cuộc gọi sẽ không che màn hình khóa.';

  @override
  String get incomingUiFullScreenPermissionAction => 'Cho phép trong Cài đặt';

  @override
  String get callDisplaySheetTitle => 'Hiển thị cuộc gọi';

  @override
  String get callDisplayHideNumberSection => 'Ẩn số';

  @override
  String get callDisplayHideNumberSectionSubtitle =>
      'Chỉ dành cho các liên hệ đã lưu. Số chưa biết vẫn hiển thị số.';

  @override
  String get callDisplayHideSimSection => 'Ẩn SIM gọi điện';

  @override
  String get callDisplayHideNumberIncoming => 'Cuộc gọi đến';

  @override
  String get callDisplayHideNumberOutgoing => 'Cuộc gọi đi';

  @override
  String get callDisplayHideNumberInCall => 'Trong cuộc gọi';

  @override
  String get callDisplayHideSimIncoming => 'Cuộc gọi đến';

  @override
  String get callDisplayHideSimOutgoing => 'Cuộc gọi đi';

  @override
  String get callDisplayHideSimInCall => 'Trong cuộc gọi';

  @override
  String get defaultSim => 'SIM mặc định';

  @override
  String get simIconColor => 'Màu biểu tượng SIM';

  @override
  String simIconColorFor(String label) {
    return 'Màu biểu tượng $label';
  }

  @override
  String get simIconColorSubtitle => 'Huy hiệu trên lịch sử cuộc gọi';

  @override
  String get simIconColorDefault => 'Mặc định chủ đề';

  @override
  String get simIconStyleOutline => 'phác thảo';

  @override
  String get simIconStyleFill => 'Điền vào';

  @override
  String get simIconStyleSection => 'phong cách';

  @override
  String get simIconBadgeColor => 'Màu sắc';

  @override
  String get customSimIconColorPicker => 'Màu biểu tượng SIM tùy chỉnh';

  @override
  String get askEveryTime => 'Hỏi mọi lúc';

  @override
  String get askEveryTimeSubtitle => 'Hiển thị bộ chọn SIM trước mỗi cuộc gọi';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get noSimCardsFound => 'Không tìm thấy thẻ SIM';

  @override
  String couldNotLoadSims(String error) {
    return 'Không thể tải SIM: $error';
  }

  @override
  String get allFavourites => 'Tất cả mục yêu thích';

  @override
  String get allFavouritesSubtitle => 'Sắp xếp lại, xóa và thêm từ danh bạ';

  @override
  String get blockedNumbers => 'Số bị chặn';

  @override
  String get blockedNumbersSubtitle => 'Xem và bỏ chặn số';

  @override
  String get soundsAndVibration => 'Âm thanh và độ rung';

  @override
  String get soundsAndVibrationSubtitle =>
      'Nhạc chuông, rung, âm bàn phím quay số';

  @override
  String couldNotOpenSettings(String error) {
    return 'Không thể mở cài đặt: $error';
  }

  @override
  String get frequentlyContacted => 'Thường xuyên liên hệ';

  @override
  String get numberOfRecords => 'Số lượng hồ sơ';

  @override
  String get timePeriod => 'Khoảng thời gian';

  @override
  String get periodLast24Hours => '24 giờ qua';

  @override
  String get periodLast24HoursSubtitle => 'Cuộc gọi từ ngày hôm qua';

  @override
  String get periodLast7Days => '7 ngày qua';

  @override
  String get periodLast7DaysSubtitle => 'Cuộc gọi từ tuần trước';

  @override
  String get periodLast30Days => '30 ngày qua';

  @override
  String get periodLast30DaysSubtitle => 'Cuộc gọi từ tháng trước';

  @override
  String get periodLast12Months => '12 tháng qua';

  @override
  String get periodLast12MonthsSubtitle => 'Những cuộc gọi từ năm ngoái';

  @override
  String get periodAllTime => 'Mọi lúc';

  @override
  String get periodAllTimeSubtitle => 'Toàn bộ lịch sử cuộc gọi';

  @override
  String get frequentMaxOff => 'Tắt';

  @override
  String frequentMaxCount(int count) {
    return '$count liên hệ';
  }

  @override
  String get torchBlink => 'Ngọn đuốc nhấp nháy';

  @override
  String get torchIncomingCall => 'Đèn báo cuộc gọi đến';

  @override
  String get torchOutgoingCall => 'Đèn báo cuộc gọi đi';

  @override
  String get torchOngoingCall => 'Ngọn đuốc cuộc gọi đang diễn ra';

  @override
  String get torchIncomingInterval => 'Khoảng thời gian nhấp nháy đến';

  @override
  String get torchOutgoingInterval => 'Khoảng thời gian nhấp nháy đi';

  @override
  String get torchOngoingInterval => 'Khoảng thời gian chớp mắt liên tục';

  @override
  String get torchOff => 'Tắt';

  @override
  String get torchOffIncomingSubtitle => 'Không có đèn pin khi đổ chuông';

  @override
  String get torchOffOutgoingSubtitle => 'Không có đèn pin khi quay số';

  @override
  String get torchOffOngoingSubtitle => 'Không có đèn pin trong khi đang gọi';

  @override
  String get torchFixedInterval => 'Khoảng thời gian cố định';

  @override
  String get torchFixedIntervalSubtitle => 'Nhấp nháy ở tốc độ đã đặt';

  @override
  String torchIntervalSeconds(String seconds) {
    return '$seconds giây';
  }

  @override
  String torchIntervalBlink(String seconds) {
    return '$seconds chớp mắt';
  }

  @override
  String get flashlightUnavailable => 'Đèn pin không có sẵn trên thiết bị này';

  @override
  String get glyphLights => 'Đèn Glyph';

  @override
  String get glyphCallingAnimation => 'Hoạt hình gọi Glyph';

  @override
  String get glyphOngoingAnimation => 'Hoạt hình cuộc gọi đang diễn ra Glyph';

  @override
  String get glyphNone => 'Không có';

  @override
  String get glyphNoneOutgoingSubtitle => 'Tắt đèn Glyph cho cuộc gọi đi';

  @override
  String get glyphNoneInCallSubtitle =>
      'Tắt đèn Glyph khi đang thực hiện cuộc gọi';

  @override
  String get glyphBreathProgress => 'Hơi thở & Tiến bộ';

  @override
  String get glyphBreathProgressSubtitle =>
      'Đèn thở trong khi dòng lấp đầy trong hơn 65 giây';

  @override
  String get glyphAccumulate => 'tích lũy';

  @override
  String get glyphAccumulateSubtitle => 'Tích lũy hoạt ảnh trên đèn C1-C4';

  @override
  String get glyphSingle => 'Đơn';

  @override
  String get glyphSingleSubtitle => 'Ánh sáng đơn di chuyển qua C1-C4';

  @override
  String get glyphBreath => 'Hơi thở';

  @override
  String get glyphBreathSubtitle => 'Chọn đèn và tốc độ';

  @override
  String get glyphSteady => 'Vững chắc';

  @override
  String get glyphSteadySubtitle => 'Đèn đã chọn vẫn sáng';

  @override
  String get breathSettings => 'Cài đặt hơi thở';

  @override
  String get activeLights => 'Đèn hoạt động';

  @override
  String lightsCount(int count) {
    return '$count đèn';
  }

  @override
  String get speedSettings => 'Cài đặt tốc độ';

  @override
  String speedSettingsDelay(int ms) {
    return 'Độ trễ ${ms}ms';
  }

  @override
  String get durationAndSpeed => 'Thời lượng & Tốc độ';

  @override
  String durationSpeedSummary(int duration, int interval) {
    return 'Thời lượng ${duration}s, khoảng thời gian ${interval}ms';
  }

  @override
  String get cancel => 'Hủy bỏ';

  @override
  String get done => 'Xong';

  @override
  String get save => 'Cứu';

  @override
  String get block => 'Khối';

  @override
  String get delete => 'Xóa bỏ';

  @override
  String get recents => 'Gần đây';

  @override
  String get contacts => 'Danh bạ';

  @override
  String get hideFavouritesOnRecents => 'Ẩn mục yêu thích trên Gần đây';

  @override
  String get showFavouritesOnRecents => 'Hiển thị mục yêu thích trên Gần đây';

  @override
  String get ongoingCall => 'Cuộc gọi đang diễn ra';

  @override
  String get setAsDefaultTitle => 'ĐẶT LÀ\nMẶC ĐỊNH';

  @override
  String get setAsDefaultBody =>
      'Để sử dụng Nothing Dialer, nó phải được đặt làm ứng dụng điện thoại mặc định của bạn. Điều này cho phép bạn quản lý cuộc gọi, xem lịch sử và sử dụng hoạt ảnh Glyph.';

  @override
  String get setAsDefaultButton => 'ĐẶT LÀM MẶC ĐỊNH';

  @override
  String get nothingDialerBrand => 'KHÔNG GÌ ĐÓNG GÓI 1';

  @override
  String get favourites => 'Yêu thích';

  @override
  String get addFavourite => 'Thêm yêu thích';

  @override
  String get favouritesDrawerHint =>
      'Sử dụng menu để thêm liên hệ. Chạm vào bên ngoài ngăn kéo hoặc vuốt nó đóng lại. Gắn dấu sao cho một liên hệ từ thông tin chi tiết của họ hoặc nhấn và giữ một cuộc gọi trong Gần đây.';

  @override
  String get menu => 'Thực đơn';

  @override
  String get noFavouritesYet =>
      'Chưa có mục yêu thích nào.\nMở menu để thêm một liên hệ hoặc gắn dấu sao cho một liên hệ.';

  @override
  String get contactsPermissionNeeded => 'Cần có quyền liên hệ';

  @override
  String get chooseContact => 'Chọn liên hệ';

  @override
  String get noPhone => 'Không có điện thoại';

  @override
  String get pickNumber => 'Chọn số';

  @override
  String get contactHasNoPhone => 'Liên hệ này không có số điện thoại';

  @override
  String get blockNumber => 'Số khối';

  @override
  String get enterPhoneNumber => 'Nhập số điện thoại';

  @override
  String unblockedDisplay(String display) {
    return 'Đã bỏ chặn $display';
  }

  @override
  String get couldNotUnblockNumber => 'Không thể bỏ chặn số';

  @override
  String blockedSummary(int blocked, int matched) {
    return '$blocked bị chặn • $matched khớp';
  }

  @override
  String get contactsPermissionMissing =>
      'Quyền liên hệ bị thiếu. Nhấn để sửa.';

  @override
  String get noBlockedNumbers => 'Không có số bị chặn';

  @override
  String get unknownContact => 'Địa chỉ liên hệ không xác định';

  @override
  String get unblock => 'Bỏ chặn';

  @override
  String get permissionNeeded => 'Cần có sự cho phép';

  @override
  String get grantPhonePermission =>
      'Cấp quyền cho điện thoại để xem lịch sử cuộc gọi của bạn.';

  @override
  String get grantContactsPermission =>
      'Cấp cho người liên hệ quyền xem sổ địa chỉ của bạn.';

  @override
  String get openSettings => 'Mở cài đặt';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get couldNotLoadContacts => 'Không thể tải danh bạ';

  @override
  String get contactsLoadError => 'Đã xảy ra lỗi khi đọc sổ địa chỉ của bạn.';

  @override
  String get noContactsFound => 'Không tìm thấy địa chỉ liên hệ nào';

  @override
  String get contactsEmptySubtitle =>
      'Danh bạ từ thiết bị của bạn sẽ xuất hiện ở đây.';

  @override
  String get searchContacts => 'Tìm kiếm liên hệ…';

  @override
  String get searchRecentCalls => 'Tìm kiếm cuộc gọi gần đây';

  @override
  String get fromContacts => 'Từ danh bạ';

  @override
  String get recentsSearchSection => 'Tìm kiếm gần đây';

  @override
  String get recentsSearchShowContacts => 'Hiển thị liên hệ trong tìm kiếm';

  @override
  String get recentsSearchShowContactsSubtitle =>
      'Trong khi tìm kiếm Gần đây, cũng hiển thị những người phù hợp từ sổ địa chỉ của bạn bên dưới kết quả lịch sử cuộc gọi.';

  @override
  String get showMailSyncedContacts => 'Hiển thị danh bạ đồng bộ từ thư';

  @override
  String get showMailSyncedContactsInfoBody =>
      'Bao gồm những người được thêm từ email không có số điện thoại.';

  @override
  String get voiceSearch => 'Tìm kiếm bằng giọng nói';

  @override
  String get createNewContact => 'Tạo liên hệ mới';

  @override
  String callError(String error) {
    return 'Lỗi cuộc gọi: $error';
  }

  @override
  String get noRecentCalls => 'Không có cuộc gọi gần đây';

  @override
  String get callHistoryEmpty => 'Lịch sử cuộc gọi của bạn sẽ xuất hiện ở đây.';

  @override
  String get loadMore => 'Tải thêm';

  @override
  String get frequentlyContactedHeader => 'Thường xuyên liên lạc';

  @override
  String get recentHistory => 'Lịch sử gần đây';

  @override
  String get noFavouritesRecentsHint =>
      'Chưa có mục yêu thích nào. Gắn dấu sao cho một liên hệ, nhấn và giữ cuộc gọi hoặc sử dụng tab Yêu thích.';

  @override
  String get copyNumber => 'Sao chép số';

  @override
  String get editNumberBeforeCall => 'Chỉnh sửa số trước khi gọi';

  @override
  String get removeFromFavourites => 'Xóa khỏi mục yêu thích';

  @override
  String get addToFavourites => 'Thêm vào mục yêu thích';

  @override
  String get blockNumberQuestion => 'Chặn số?';

  @override
  String blockNumberConfirm(String number) {
    return 'Bạn sẽ không còn nhận được cuộc gọi hoặc tin nhắn từ $number.';
  }

  @override
  String get blocked => 'Bị chặn';

  @override
  String get couldNotBlock => 'Không thể chặn';

  @override
  String get contactNotOnDevice => 'Liên hệ không được lưu trên thiết bị này';

  @override
  String get unblocked => 'Đã bỏ chặn';

  @override
  String get numberCopied => 'Số đã sao chép';

  @override
  String get showLess => 'Hiển thị ít hơn';

  @override
  String get showAllTimes => 'Hiển thị tất cả thời gian';

  @override
  String mostRecent(String time) {
    return 'Gần đây nhất · $time';
  }

  @override
  String get videoCall => 'Cuộc gọi video';

  @override
  String get couldNotPlaceVideoCall =>
      'Không thể thực hiện cuộc gọi điện video';

  @override
  String get message => 'Tin nhắn';

  @override
  String get couldNotOpenMessaging => 'Không thể mở ứng dụng nhắn tin';

  @override
  String get history => 'Lịch sử';

  @override
  String get viewContact => 'Xem liên hệ';

  @override
  String get addToContact => 'Thêm vào liên hệ';

  @override
  String get callTypeMissed => 'Bỏ lỡ';

  @override
  String get callTypeRejected => 'Vật bị loại bỏ';

  @override
  String get callTypeIncoming => 'Đang đến';

  @override
  String get callTypeOutgoing => 'Hướng ngoại';

  @override
  String get today => 'Hôm nay';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String get justNow => 'Vừa rồi';

  @override
  String minutesAgo(int count) {
    return '$count phút trước';
  }

  @override
  String hoursAgo(int count) {
    return '$count giờ trước';
  }

  @override
  String get filterAll => 'Tất cả';

  @override
  String get filterMissed => 'Bỏ lỡ';

  @override
  String get filterContacts => 'Danh bạ';

  @override
  String get filterNonContacts => 'Không liên lạc';

  @override
  String get iconUpdated =>
      'Biểu tượng được cập nhật. Màn hình chính của bạn có thể mất một chút thời gian để làm mới.';

  @override
  String get iconSavedRelease =>
      'Đã lưu lựa chọn. Biểu tượng màn hình chính cập nhật trong các bản phát hành.';

  @override
  String couldNotChangeIcon(String error) {
    return 'Không thể thay đổi biểu tượng: $error';
  }

  @override
  String get launcherClassicBlack => 'Cổ điển (đen)';

  @override
  String get launcherLight => 'Ánh sáng';

  @override
  String get launcherNothingRed => 'Không có gì màu đỏ';

  @override
  String get launcherNothingBlue => 'Nothing xanh dương';

  @override
  String get launcherNothingGreen => 'Nothing xanh lá';

  @override
  String get launcherSolidGreen => 'Xanh lá đậm';

  @override
  String get launcherSolidBlue => 'Xanh dương đậm';

  @override
  String get launcherDarkGrey => 'Màu xám đậm';

  @override
  String get launcherCream => 'Kem';

  @override
  String get launcherRetroPhone => 'Điện thoại cổ điển';

  @override
  String get launcherRetroPhoneLight => 'Điện thoại cổ điển (đèn)';

  @override
  String get voiceSearchUnavailable =>
      'Tìm kiếm bằng giọng nói không khả dụng trên thiết bị này.';

  @override
  String voiceSearchFailed(String error) {
    return 'Tìm kiếm bằng giọng nói không thành công: $error';
  }

  @override
  String get customColor => 'Phong tục';

  @override
  String get selectColor => 'Chọn màu';

  @override
  String get reset => 'Cài lại';

  @override
  String get simPickerTitle => 'Chọn SIM';

  @override
  String get simChooseForCall => 'Chọn SIM cho cuộc gọi này';

  @override
  String get defaultSimAsk => 'Hỏi mọi lúc';

  @override
  String defaultSimFixed(int slot) {
    return 'SIM $slot';
  }

  @override
  String get contactDetails => 'Chi tiết liên hệ';

  @override
  String get call => 'Gọi';

  @override
  String get share => 'Chia sẻ';

  @override
  String get favourite => 'Yêu thích';

  @override
  String get unfavourite => 'Không yêu thích';

  @override
  String get blockContact => 'Chặn liên hệ';

  @override
  String get unblockContact => 'Bỏ chặn liên hệ';

  @override
  String get deleteContact => 'Xóa liên hệ';

  @override
  String get phone => 'Điện thoại';

  @override
  String get email => 'E-mail';

  @override
  String get ringtone => 'Nhạc chuông';

  @override
  String get defaultRingtone => 'Mặc định';

  @override
  String get simForContact => 'SIM cho liên hệ này';

  @override
  String get callHistoryTitle => 'Lịch sử cuộc gọi';

  @override
  String get noCallsWithNumber => 'Không có cuộc gọi nào với số này';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds giây';
  }

  @override
  String get glyphAnimationStyle => 'Hoạt hình Glyph';

  @override
  String get inCallGlyphAnimationStyle => 'Hoạt ảnh Glyph trong cuộc gọi';

  @override
  String get recordsOff => 'Tắt';

  @override
  String recordsCount(int count) {
    return '$count';
  }

  @override
  String get pickDefaultSim => 'SIM mặc định';

  @override
  String get nothingPhoneOnly => 'Không có gì Chỉ có điện thoại';

  @override
  String get nothingPhoneOnlySubtitle =>
      'Tính năng Glyph yêu cầu Nothing Phone';

  @override
  String get custom => 'Phong tục';

  @override
  String presetColorHex(String hex) {
    return 'Đặt trước · $hex';
  }

  @override
  String customColorHex(String hex) {
    return 'Tùy chỉnh · $hex';
  }

  @override
  String get oneContact => '1 liên hệ';

  @override
  String upToContacts(int count) {
    return 'Lên tới $count liên hệ';
  }

  @override
  String get answerButtonTapSubtitle => 'Nhấn nút để trả lời';

  @override
  String get filterCalls => 'Lọc cuộc gọi';

  @override
  String get filterTooltip => 'Lọc';

  @override
  String get settingsTooltip => 'Cài đặt';

  @override
  String get filterAllSubtitle => 'Toàn bộ nhật ký cuộc gọi';

  @override
  String get filterMissedSubtitle => 'Bị bỏ lỡ và bị từ chối';

  @override
  String get filterContactsSubtitle =>
      'Cuộc gọi trùng khớp với một liên hệ đã lưu';

  @override
  String get filterNonContactsSubtitle =>
      'Những số không có trong sổ địa chỉ của bạn';

  @override
  String ongoingCallWithDetail(String detail) {
    return 'Cuộc gọi đang diễn ra: $detail';
  }

  @override
  String get defaultSimForCalls => 'SIM mặc định cho cuộc gọi';

  @override
  String get blinkInterval => 'Khoảng thời gian chớp mắt';

  @override
  String get close => 'Đóng';

  @override
  String get frequentlyContactedInfoBody =>
      'Hiển thị các số điện thoại được gọi nhiều nhất của bạn ở đầu tab Gần đây, dựa trên số lượng cuộc gọi đến, đi, nhỡ hoặc bị từ chối mà bạn có với mỗi số trong khoảng thời gian bạn chọn.\n\nSố lượng bản ghi: đặt thành 0 để tắt tính năng này. Sử dụng 1–20 để hiển thị nhiều địa chỉ liên hệ hàng đầu.\n\nKhoảng thời gian chỉ áp dụng khi có ít nhất một liên hệ được hiển thị.';

  @override
  String breathSettingsSpeedSummary(int count, int ms) {
    return '$count đèn, tốc độ ${ms}ms';
  }

  @override
  String get deleteContactQuestion => 'Xóa liên hệ?';

  @override
  String get deleteContactBody =>
      'Liên hệ này sẽ bị xóa vĩnh viễn khỏi thiết bị của bạn.';

  @override
  String get blockContactQuestion => 'Chặn liên lạc?';

  @override
  String get unblockContactQuestion => 'Bỏ chặn liên hệ?';

  @override
  String get blockContactBody =>
      'Bạn sẽ không còn nhận được cuộc gọi hoặc tin nhắn từ liên hệ này nữa.';

  @override
  String get unblockContactBody =>
      'Bạn sẽ bắt đầu nhận cuộc gọi và tin nhắn từ liên hệ này.';

  @override
  String get contactBlocked => 'Liên hệ bị chặn';

  @override
  String get contactUnblocked => 'Đã bỏ chặn liên hệ';

  @override
  String get noPhoneNumbersToBlock => 'Không có số điện thoại nào để chặn';

  @override
  String get simSameAsSystem => 'Tương tự như hệ thống';

  @override
  String get simSameAsSystemSubtitle => 'Theo dõi SIM mặc định trong Cài đặt';

  @override
  String get simAskEveryTimeForContact =>
      'Luôn hiển thị bộ chọn SIM cho liên hệ này';

  @override
  String get ringtoneSetForContact =>
      'Nhạc chuông được đặt chung cho liên hệ này';

  @override
  String get ringtoneClearedForContact =>
      'Nhạc chuông liên hệ được đặt lại về mặc định';

  @override
  String get ringtoneSilent => 'Im lặng';

  @override
  String failedPickRingtone(String error) {
    return 'Không chọn được nhạc chuông: $error';
  }

  @override
  String failedSetRingtone(String error) {
    return 'Không cài được nhạc chuông: $error';
  }

  @override
  String genericError(String error) {
    return 'Lỗi: $error';
  }

  @override
  String get noCallHistoryFound => 'Không tìm thấy lịch sử cuộc gọi';

  @override
  String get speedDialVoicemail => 'Quay số nhanh: Thư thoại';

  @override
  String shareContactSubject(String name) {
    return 'Liên hệ: $name';
  }

  @override
  String get contactInfo => 'Thông tin liên hệ';

  @override
  String get dontAskAgainSim => 'Đừng hỏi lại';

  @override
  String get simDontAskAgainSubtitle =>
      'Sử dụng SIM này làm mặc định (thay đổi trong Cài đặt)';

  @override
  String get addContact => 'Thêm liên hệ';

  @override
  String get createContact => 'Tạo liên hệ';

  @override
  String get paste => 'Dán';

  @override
  String get clear => 'Thông thoáng';

  @override
  String get returnToCall => 'Quay lại cuộc gọi';

  @override
  String get numberOfRecordsTitle => 'Số lượng hồ sơ';

  @override
  String get recordsPickerSubtitle =>
      'Có bao nhiêu mục được liên hệ thường xuyên để hiển thị (0 = tắt)';

  @override
  String get torchInfoTitle => 'Ngọn đuốc nhấp nháy';

  @override
  String get torchInfoBody =>
      'Nhấp nháy đèn flash của máy ảnh trong khi có cuộc gọi đến, cuộc gọi đi hoặc cuộc gọi đang diễn ra. Độc lập với đèn Glyph.';

  @override
  String get glyphMapTitle => 'Bố cục Glyph';

  @override
  String get glyphMapBody =>
      'Không có gì Điện thoại 1 Vùng LED Glyph. Hoạt ảnh đi và trong cuộc gọi sử dụng các kênh này.';

  @override
  String get answerMethodTitle => 'Phương pháp trả lời';

  @override
  String get glyphOutgoingCallStyleTitle => 'Kiểu cuộc gọi đi';

  @override
  String get glyphInCallAnimationTitle => 'Hoạt ảnh trong cuộc gọi Glyph';

  @override
  String get themePickerTitle => 'chủ đề';

  @override
  String get torchIncomingTitle => 'Đèn báo cuộc gọi đến';

  @override
  String get torchOutgoingTitle => 'Đèn báo cuộc gọi đi';

  @override
  String get torchOngoingTitle => 'Ngọn đuốc cuộc gọi đang diễn ra';

  @override
  String get timePeriodTitle => 'Khoảng thời gian';

  @override
  String get ok => 'ĐƯỢC RỒI';

  @override
  String get confirmDeleteCall => 'Xóa cuộc gọi này khỏi lịch sử?';

  @override
  String get confirmDeleteAllCalls => 'Xóa tất cả cuộc gọi có số này?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sendMessage => 'Gửi tin nhắn';

  @override
  String get addToExistingContactAction => 'Thêm vào một liên hệ';

  @override
  String get mobileLabel => 'Điện thoại di động';

  @override
  String get callingSimForContactTitle => 'Đang gọi SIM cho liên hệ này';

  @override
  String get contactSettings => 'Cài đặt liên hệ';

  @override
  String get setCallingSim => 'Đặt SIM gọi điện';

  @override
  String get contactRingtone => 'Nhạc chuông liên lạc';

  @override
  String get shareContact => 'Chia sẻ liên hệ';

  @override
  String get blockNumbers => 'Chặn số';

  @override
  String get unblockNumbers => 'Bỏ chặn số';

  @override
  String get connectedApps => 'Ứng dụng được kết nối';

  @override
  String get simNotSet => 'Chưa đặt';

  @override
  String get ringtoneDefault => 'Mặc định';

  @override
  String get customRingtone => 'Phong tục';

  @override
  String get aboutSection => 'Về';

  @override
  String get aboutFeedbackSection => 'Giới thiệu & phản hồi';

  @override
  String get aboutDescription =>
      'Nothing Dialer là mã nguồn mở. Nếu bạn là nhà phát triển, bạn có thể khám phá mã và đóng góp.';

  @override
  String get aboutViewSource => 'Xem trên GitHub';

  @override
  String get aboutRepositoryHost => 'github.com/rkvishwa/Nothing-Dialer-1';

  @override
  String get aboutCouldNotOpenLink => 'Không thể mở liên kết';

  @override
  String get reviewSection => 'Ôn tập';

  @override
  String get reviewDescription =>
      'Bạn đang thích thú với Trình quay số không có gì? Xếp hạng của bạn trên Google Play giúp người khác tìm thấy ứng dụng.';

  @override
  String get reviewRateOnPlay => 'Xếp hạng trên Google Play';

  @override
  String get reviewRateOnPlaySubtitle => 'Mở danh sách Cửa hàng Play';

  @override
  String get reviewCouldNotOpen => 'Không thể mở Google Play';

  @override
  String get breathSpeed => 'Tốc độ thở';

  @override
  String get breathSpeedBlinkHint => 'Thấp hơn = Nháy mắt, Cao hơn = Thở chậm';

  @override
  String get speedSliderHint => 'Thấp hơn = Nhanh hơn, Cao hơn = Chậm hơn';

  @override
  String get swatchDefault => 'Mặc định';

  @override
  String get customAccentColorPicker => 'Màu nhấn tùy chỉnh';

  @override
  String get customLightBackgroundPicker => 'Nền sáng tùy chỉnh';

  @override
  String get customDarkBackgroundPicker => 'Nền tối tùy chỉnh';

  @override
  String get customCallBackgroundPicker => 'Nền cuộc gọi tùy chỉnh';

  @override
  String get ongoingCallStyleTitle => 'Kiểu cuộc gọi đang diễn ra';

  @override
  String get glyphMapUnavailable => 'Bản đồ Glyph không có sẵn';

  @override
  String get animationDelayRange => 'Độ trễ hoạt ảnh (1 giây - 10 giây)';

  @override
  String get animationDelayRangeSingle =>
      'Độ trễ hoạt ảnh (0,1 giây - 10 giây)';

  @override
  String get inCallMute => 'Tắt tiếng';

  @override
  String get inCallKeypad => 'Bàn phím';

  @override
  String get inCallSpeaker => 'Loa';

  @override
  String get inCallMore => 'Hơn';

  @override
  String get inCallBluetooth => 'Bluetooth';

  @override
  String get inCallPhone => 'Điện thoại';

  @override
  String get inCallAddCall => 'Thêm cuộc gọi';

  @override
  String get inCallChangeSim => 'Đổi SIM';

  @override
  String get inCallDecline => 'Sự suy sụp';

  @override
  String get inCallAnswer => 'Trả lời';

  @override
  String get inCallMessage => 'Tin nhắn';

  @override
  String get inCallCalling => 'Đang gọi…';

  @override
  String get inCallIncoming => 'Cuộc gọi đến';

  @override
  String get inCallSelectSim => 'Chọn SIM…';

  @override
  String get inCallSwitchingSim => 'Đang chuyển đổi SIM…';

  @override
  String get inCallCallEnded => 'Cuộc gọi đã kết thúc';

  @override
  String inCallCallingVia(String sim) {
    return 'Gọi qua $sim';
  }

  @override
  String inCallCallingViaHtml(String sim) {
    return 'Gọi qua <b>$sim</b>';
  }

  @override
  String get inCallChooseSim => 'Chọn SIM cho cuộc gọi này';

  @override
  String get inCallDragAnswerDecline =>
      'Kéo sang phải để trả lời · Kéo sang trái để từ chối';

  @override
  String inCallMobileNumber(String number) {
    return 'Điện thoại di động $number';
  }

  @override
  String inCallAudioRouteCurrent(String label) {
    return '$label (Hiện tại)';
  }

  @override
  String inCallCallViaFrom(String sim) {
    return 'Gọi qua <b>$sim</b> từ';
  }

  @override
  String get inCallCallFrom => 'Gọi từ';

  @override
  String get inCallUnknown => 'Không xác định';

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
  String get selectContactRingtone => 'Chọn nhạc chuông liên hệ';

  @override
  String get speakToSearchPrompt => 'Nói để tìm kiếm';

  @override
  String get phonePermissionRequired => 'Cần có sự cho phép của điện thoại';

  @override
  String callFailed(String error) {
    return 'Cuộc gọi không thành công: $error';
  }

  @override
  String get callPermissionDenied => 'Quyền gọi bị từ chối';

  @override
  String get alreadyDefaultDialer => 'Đã được đặt làm trình quay số mặc định';

  @override
  String get resetCustomization => 'Đặt lại tùy chỉnh';

  @override
  String get resetCustomizationSubtitle =>
      'Khôi phục cài đặt đã chọn về mặc định';

  @override
  String get resetCustomizationInfoTitle => 'Những gì được thiết lập lại';

  @override
  String get resetCustomizationInfoBody =>
      'Các mục này trở về mặc định:\n\n• Ngôn ngữ (mặc định của thiết bị)\n• Chủ đề, hình nền, dấu nhấn và màu nền cuộc gọi\n• Phông chữ và biểu tượng ứng dụng\n• Màu sắc và kiểu huy hiệu SIM\n• Phương thức trả lời\n• Đèn pin nhấp nháy trong khi gọi\n• Hoạt ảnh Glyph khi gọi và trong cuộc gọi\n• Đã liên hệ thường xuyên (số lượng và khoảng thời gian)\n\nKhông thay đổi: SIM mặc định, số bị chặn, tìm kiếm gần đây và mục yêu thích.';

  @override
  String get resetCustomizationConfirmTitle => 'Đặt lại tùy chỉnh?';

  @override
  String get resetCustomizationConfirmBody =>
      'Cài đặt đã chọn sẽ trở về mặc định. SIM mặc định, các số bị chặn, các cuộc gọi gần đây và các mục yêu thích vẫn giữ nguyên như cũ.';

  @override
  String get resetCustomizationDone => 'Cài đặt lại về mặc định';

  @override
  String get defaultDialerTitle => 'ĐẶT LÀM\nMẶC ĐỊNH';

  @override
  String get defaultDialerBody =>
      'Để sử dụng Nothing Dialer, ứng dụng phải được đặt làm ứng dụng điện thoại mặc định. Điều này cho phép bạn quản lý cuộc gọi, xem lịch sử và dùng hoạt ảnh Glyph.';

  @override
  String get defaultDialerButton => 'ĐẶT LÀM MẶC ĐỊNH';

  @override
  String get appIconPickerTitle => 'Biểu tượng ứng dụng';

  @override
  String get iconUpdatedApplied =>
      'Đã cập nhật biểu tượng. Màn hình chính của bạn có thể mất một chút thời gian để làm mới.';

  @override
  String get iconUpdatedSaved =>
      'Đã lưu lựa chọn. Biểu tượng màn hình chính sẽ cập nhật trong bản phát hành.';

  @override
  String get contactAvatarStyleNormal => 'Bình thường';

  @override
  String get contactAvatarStyleNothing => 'Kiểu Nothing';

  @override
  String contactsCount(int count) {
    return '$count liên hệ';
  }

  @override
  String callsInSelectedPeriod(int count) {
    return '$count cuộc gọi trong khoảng thời gian đã chọn';
  }

  @override
  String get notifChannelOngoingCalls => 'Cuộc gọi đang diễn ra';

  @override
  String get notifChannelIncomingCalls => 'Cuộc gọi đến';

  @override
  String get notifChannelMissedCalls => 'Cuộc gọi nhỡ';

  @override
  String notifIncomingCallFrom(String number) {
    return 'Cuộc gọi đến từ $number';
  }

  @override
  String get notifTapToReturn => 'Nhấn để quay lại cuộc gọi';

  @override
  String get inCallUnmute => 'Bật micrô';

  @override
  String get inCallEnd => 'Kết thúc';

  @override
  String get missedCallSingle => 'Cuộc gọi nhỡ';

  @override
  String missedCallCount(int count) {
    return '$count cuộc gọi nhỡ';
  }

  @override
  String get missedCallBack => 'Gọi lại';

  @override
  String get nativeGrantPhonePermissionCallback =>
      'Cấp quyền điện thoại để gọi lại';

  @override
  String get nativeCannotPlaceCall => 'Không thể thực hiện cuộc gọi';

  @override
  String get nativeCallFailedGeneric => 'Cuộc gọi thất bại';

  @override
  String get quickReplyInClass => 'Đang trong lớp';

  @override
  String get quickReplyCallBack => 'Tôi sẽ gọi lại cho bạn.';

  @override
  String get quickReplyCallLater => 'Tôi sẽ gọi cho bạn sau.';

  @override
  String get quickReplyInBus => 'Đang trên xe buýt';

  @override
  String get quickReplyWriteOwn => 'Tự soạn tin nhắn...';

  @override
  String get nativeNoSpeechRecognizer =>
      'Thiết bị này chưa cài đặt trình nhận dạng giọng nói. Hãy cài đặt ứng dụng Google hoặc bật Device Speech Services.';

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
