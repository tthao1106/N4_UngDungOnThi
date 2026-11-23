
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import 'package:ungdungonthi/models/admin/admin_statistics_model.dart';
import 'package:ungdungonthi/services/admin_statistics_service.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);
const _grey = Color(0xFF6C7C89);

class ThongKeBaoCaoSanSang extends StatefulWidget {
  const ThongKeBaoCaoSanSang({super.key});

  @override
  State<ThongKeBaoCaoSanSang> createState() =>
      ThongKeBaoCaoSanSangState();
}

class ThongKeBaoCaoSanSangState
    extends State<ThongKeBaoCaoSanSang> {
  AdminStatisticsModel? _statistics;

  bool _isLoading = true;
  bool _isExporting = false;
  String? _errorMessage;

  DateTime? _generatedAt;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  String _formatNumber(int value) {
    return value.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  String _formatDateTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}'
        ' • ${_formatDate(date)}';
  }

  Future<void> _loadStatistics() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final json = await AdminStatisticsService.getOverview();

      final result = AdminStatisticsModel.fromJson(json);

      if (!mounted) return;

      setState(() {
        _statistics = result;
        _generatedAt = DateTime.now();
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<Uint8List> _createPdf(
    AdminStatisticsModel stats,
    DateTime generatedAt,
  ) async {
    // Font hỗ trợ tiếng Việt
    final regularFont = pw.Font.ttf(
      await rootBundle.load('assets/fonts/arial.ttf'),
    );

    final boldFont = pw.Font.ttf(
      await rootBundle.load('assets/fonts/arialbd.ttf'),
    );

    final pdf = pw.Document();

    final theme = pw.ThemeData.withFont(
      base: regularFont,
      bold: boldFont,
    );

    final navy = PdfColor.fromHex('#072C56');
    final blue = PdfColor.fromHex('#144497');
    final grey = PdfColor.fromHex('#6C7C89');
    final lightBlue = PdfColor.fromHex('#EAF1F8');

    pw.Widget sectionTitle(String title) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(
          top: 18,
          bottom: 9,
        ),
        child: pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: navy,
          ),
        ),
      );
    }

    pw.Widget infoTable(List<List<String>> data) {
      return pw.TableHelper.fromTextArray(
        context: null,
        data: data,
        border: pw.TableBorder.all(
          color: PdfColors.grey300,
          width: 0.5,
        ),
        headerDecoration: pw.BoxDecoration(
          color: lightBlue,
        ),
        headerStyle: pw.TextStyle(
          font: boldFont,
          fontSize: 10,
          color: navy,
        ),
        cellStyle: pw.TextStyle(
          font: regularFont,
          fontSize: 10,
          color: navy,
        ),
        cellPadding: const pw.EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 8,
        ),
        cellAlignment: pw.Alignment.centerLeft,
        columnWidths: {
          0: const pw.FlexColumnWidth(3),
          1: const pw.FlexColumnWidth(1.2),
        },
      );
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: theme,
        margin: const pw.EdgeInsets.all(38),
        footer: (context) {
          return pw.Container(
            alignment: pw.Alignment.centerRight,
            margin: const pw.EdgeInsets.only(top: 15),
            child: pw.Text(
              'Trang ${context.pageNumber}/${context.pagesCount}',
              style: pw.TextStyle(
                font: regularFont,
                fontSize: 9,
                color: grey,
              ),
            ),
          );
        },
        build: (context) => [
          pw.Container(
            padding: const pw.EdgeInsets.only(bottom: 14),
            decoration: pw.BoxDecoration(
              border: pw.Border(
                bottom: pw.BorderSide(
                  color: blue,
                  width: 2,
                ),
              ),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'UNG DUNG ON THI THPT QUOC GIA',
                  style: pw.TextStyle(
                    font: boldFont,
                    fontSize: 11,
                    color: blue,
                  ),
                ),
                pw.SizedBox(height: 12),
                pw.Text(
                  'BAO CAO THONG KE TOAN HE THONG',
                  style: pw.TextStyle(
                    font: boldFont,
                    fontSize: 19,
                    color: navy,
                  ),
                ),
                pw.SizedBox(height: 8),
                pw.Text(
                  'Ngay xuat bao cao: ${_formatDateTime(generatedAt)}',
                  style: pw.TextStyle(
                    font: regularFont,
                    fontSize: 10,
                    color: grey,
                  ),
                ),
                pw.Text(
                  'Pham vi: Toan bo he thong',
                  style: pw.TextStyle(
                    font: regularFont,
                    fontSize: 10,
                    color: grey,
                  ),
                ),
              ],
            ),
          ),

          sectionTitle('1. Tong quan he thong'),

          infoTable([
            ['Chi tieu', 'So luong'],
            ['Tong so truong hoc', _formatNumber(stats.totalSchools)],
            ['Tong so tai khoan', _formatNumber(stats.totalAccounts)],
            ['Tong so de thi', _formatNumber(stats.totalExams)],
            ['Tong luot lam bai', _formatNumber(stats.totalAttempts)],
          ]),

          sectionTitle('2. Thong ke tai khoan theo vai tro'),

          infoTable([
            ['Loai tai khoan', 'So luong'],
            ['Hoc sinh', _formatNumber(stats.totalStudents)],
            ['Giao vien', _formatNumber(stats.totalTeachers)],
            [
              'Truong bo mon',
              _formatNumber(stats.totalHeadOfSubjects),
            ],
            ['Quan tri vien', _formatNumber(stats.totalAdmins)],
          ]),

          sectionTitle('3. Trang thai tai khoan'),

          infoTable([
            ['Trang thai', 'So luong'],
            ['Dang hoat dong', _formatNumber(stats.activeAccounts)],
            ['Da khoa', _formatNumber(stats.lockedAccounts)],
          ]),

          pw.SizedBox(height: 25),

          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: lightBlue,
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Text(
              'Ghi chu: Bao cao su dung so lieu tong hop tai thoi diem xuat. '
              'Tong luot lam bai la so lieu tich luy, khong phai so lieu '
              'trong mot khoang thoi gian rieng.',
              style: pw.TextStyle(
                font: regularFont,
                fontSize: 9,
                color: navy,
              ),
            ),
          ),

          pw.SizedBox(height: 30),

          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              'BAO CAO DUOC XUAT TU HE THONG',
              style: pw.TextStyle(
                font: boldFont,
                fontSize: 9,
                color: grey,
              ),
            ),
          ),
        ],
      ),
    );

    return Uint8List.fromList(await pdf.save());
  }

  Future<void> _exportPdf() async {
    if (_isExporting) return;

    setState(() {
      _isExporting = true;
    });

    try {
      // Lấy số liệu mới nhất trước khi xuất
      final json = await AdminStatisticsService.getOverview();

      final stats = AdminStatisticsModel.fromJson(json);
      final generatedAt = DateTime.now();

      final bytes = await _createPdf(stats, generatedAt);

      if (!mounted) return;

      // Mở giao diện xem trước / in / lưu PDF
      await Printing.layoutPdf(
        onLayout: (format) async => bytes,
        name: 'Bao_cao_thong_ke_${generatedAt.year}'
            '${generatedAt.month.toString().padLeft(2, '0')}'
            '${generatedAt.day.toString().padLeft(2, '0')}.pdf',
      );

      if (!mounted) return;

      setState(() {
        _statistics = stats;
        _generatedAt = generatedAt;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Không thể xuất báo cáo: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isExporting = false;
        });
      }
    }
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
            child: Text(
              label,
              style: const TextStyle(
                color: _grey,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: _navy,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statRow(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: _navy,
                fontSize: 13,
              ),
            ),
          ),
          Text(
            _formatNumber(value),
            style: const TextStyle(
              color: _navy,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: _blue,
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 42,
              ),
              const SizedBox(height: 12),
              const Text(
                'Không tải được dữ liệu thống kê',
                style: TextStyle(
                  color: _navy,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: _grey,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _loadStatistics,
                icon: const Icon(Icons.refresh),
                label: const Text('Thử lại'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final stats = _statistics!;
    final generatedAt = _generatedAt ?? DateTime.now();

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 12),

          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: const Color(0xFFD9F0E5),
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Icon(
              Icons.check_circle_outline,
              color: Color(0xFF15965C),
              size: 42,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Báo cáo đã sẵn sàng',
            style: TextStyle(
              color: _navy,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Dữ liệu thống kê đã được tải thành công.\n'
            'Bạn có thể xuất báo cáo PDF.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _grey,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 22),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE8E8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.picture_as_pdf,
                        color: Colors.red,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Thống kê toàn hệ thống',
                            style: TextStyle(
                              color: _navy,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'PDF • Báo cáo tổng quan',
                            style: TextStyle(
                              color: _grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const Divider(height: 25),

                _infoRow(
                  'Thời gian',
                  'Tại thời điểm xuất báo cáo',
                ),

                _infoRow(
                  'Trường học',
                  'Toàn bộ hệ thống',
                ),

                _infoRow(
                  'Môn học',
                  'Tất cả môn học',
                ),

                _infoRow(
                  'Nội dung',
                  'Tổng quan, tài khoản, đề thi, lượt làm bài',
                ),

                const Divider(height: 25),

                const Text(
                  'SỐ LIỆU TỔNG QUAN',
                  style: TextStyle(
                    color: _grey,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                _statRow('Trường học', stats.totalSchools),
                _statRow('Tài khoản', stats.totalAccounts),
                _statRow('Đề thi', stats.totalExams),
                _statRow('Lượt làm bài', stats.totalAttempts),

                const Divider(height: 25),

                const Text(
                  'CƠ CẤU TÀI KHOẢN',
                  style: TextStyle(
                    color: _grey,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                _statRow('Học sinh', stats.totalStudents),
                _statRow('Giáo viên', stats.totalTeachers),
                _statRow('Trưởng bộ môn', stats.totalHeadOfSubjects),
                _statRow('Quản trị viên', stats.totalAdmins),

                const Divider(height: 25),

                const Text(
                  'TRẠNG THÁI TÀI KHOẢN',
                  style: TextStyle(
                    color: _grey,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                _statRow('Đang hoạt động', stats.activeAccounts),
                _statRow('Đã khóa', stats.lockedAccounts),

                const Divider(height: 20),

                Text(
                  'Tạo lúc ${_formatDateTime(generatedAt)}',
                  style: const TextStyle(
                    color: _grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFD9F0F4),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: _blue,
                  size: 19,
                ),
                SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Báo cáo chứa dữ liệu quản trị. '
                    'Chỉ chia sẻ với người được cấp quyền.',
                    style: TextStyle(
                      color: Color(0xFF344B60),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isExporting ? null : _exportPdf,
              icon: _isExporting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.picture_as_pdf),
              label: Text(
                _isExporting
                    ? 'Đang tạo báo cáo...'
                    : 'Tải báo cáo PDF',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B86D7),
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: _navy,
                padding: const EdgeInsets.symmetric(vertical: 15),
                side: const BorderSide(
                  color: Color(0xFFDDE5EB),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Quay lại thống kê',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(30),
                    child: const Padding(
                      padding: EdgeInsets.all(6),
                      child: Icon(
                        Icons.arrow_back,
                        color: _navy,
                        size: 25,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Báo cáo sẵn sàng',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _isLoading ? null : _loadStatistics,
                    icon: const Icon(
                      Icons.refresh,
                      color: _blue,
                    ),
                    tooltip: 'Làm mới dữ liệu',
                  ),
                ],
              ),
            ),

            Expanded(
              child: RefreshIndicator(
                onRefresh: _loadStatistics,
                color: _blue,
                child: _buildContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
