/// Lưu tạm dữ liệu giữa các màn hình thông báo
/// (soạn -> chọn trường -> xác nhận -> thành công -> chi tiết).
class ThongBaoDraft {
  static String title = '';
  static String content = '';

  /// null = gửi tới toàn bộ người dùng; danh sách cụ thể = các trường được chọn.
  static List<String>? schoolIds;
  static String schoolName = 'Tất cả trường';

  /// null = tất cả vai trò; danh sách rỗng cũng được chuẩn hóa về null.
  static List<String>? recipientRoleNames;

  /// Thời gian địa phương; null = gửi ngay.
  static DateTime? scheduledAt;

  /// Kết quả POST gần nhất: { notificationId, recipientCount, isScheduled }.
  static Map<String, dynamic>? lastSent;

  /// Thông báo đang xem ở màn hình chi tiết (null = mới nhất).
  static String? selectedId;

  static void resetForm() {
    title = '';
    content = '';
    schoolIds = null;
    schoolName = 'Tất cả trường';
    recipientRoleNames = null;
    scheduledAt = null;
  }
}
