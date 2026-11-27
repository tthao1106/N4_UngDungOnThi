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
  static String? editingId;
  static bool editingDraft = false;

  static void beginEdit(Map<String, dynamic> notification) {
    title = (notification['title'] ?? '').toString();
    content = (notification['content'] ?? '').toString();

    final rawSchoolIds = notification['schoolIds'];
    schoolIds = rawSchoolIds is List
        ? rawSchoolIds.map((id) => '$id').toList()
        : null;
    schoolName = schoolIds == null
        ? 'Tất cả trường'
        : schoolIds!.length == 1
        ? 'Đã chọn 1 trường'
        : 'Đã chọn ${schoolIds!.length} trường';

    final rawRoleNames = notification['roleNames'];
    recipientRoleNames = rawRoleNames is List
        ? rawRoleNames.map((role) => '$role').toList()
        : null;

    final rawSentDate = notification['sentDate'];
    scheduledAt = rawSentDate is String
        ? DateTime.tryParse(rawSentDate)?.toLocal()
        : null;
    editingId = notification['notificationId']?.toString();
    editingDraft = notification['isDraft'] == true;
  }

  static void resetForm() {
    title = '';
    content = '';
    schoolIds = null;
    schoolName = 'Tất cả trường';
    recipientRoleNames = null;
    scheduledAt = null;
    editingId = null;
    editingDraft = false;
  }
}
