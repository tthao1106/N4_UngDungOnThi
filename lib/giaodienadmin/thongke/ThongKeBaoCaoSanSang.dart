import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/models/admin/account_model.dart';
import 'package:ungdungonthi/models/admin/admin_exam.dart';
import 'package:ungdungonthi/models/admin/admin_statistics_model.dart';
import 'package:ungdungonthi/services/admin_account_service.dart';
import 'package:ungdungonthi/services/admin_exam_service.dart';
import 'package:ungdungonthi/services/admin_statistics_service.dart';

const _blue = Color(0xFF168EF2);
const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);
const _grey = Color(0xFF6C7C89);

class ThongKeBaoCaoSanSang extends StatefulWidget {
  const ThongKeBaoCaoSanSang({super.key, required this.rangeDays});

  final int rangeDays;

  @override
  State<ThongKeBaoCaoSanSang> createState() => ThongKeBaoCaoSanSangState();
}

class ThongKeBaoCaoSanSangState extends State<ThongKeBaoCaoSanSang> {
  _StatisticsReportData? _reportData;
  bool _isLoading = true;
  bool _isExporting = false;
  String? _errorMessage;
  DateTime? _generatedAt;

  static const _sections = [
    ('Tổng quan', 'Chỉ số chung của toàn hệ thống'),
    ('Trường học', 'Quy mô và trạng thái từng trường'),
    ('Tài khoản', 'Cơ cấu vai trò và trạng thái tài khoản'),
    ('Nội dung', 'Câu hỏi, đề thi, chuyên đề và tài liệu'),
    ('Học tập', 'Lượt làm bài và đề thi theo môn'),
    ('Hệ thống', 'Trạng thái tài khoản và hoạt động quản trị'),
  ];

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  String _formatNumber(int value) => value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );

  String _formatDateTime(DateTime date) {
    final local = date.toLocal();
    return '${local.day.toString().padLeft(2, '0')}/'
        '${local.month.toString().padLeft(2, '0')}/'
        '${local.year} '
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }

  String get _rangeLabel => widget.rangeDays == 0
      ? 'Toàn thời gian'
      : '${widget.rangeDays} ngày gần nhất';

  String get _accountTrendRangeLabel =>
      widget.rangeDays == 0 ? '7 tháng gần nhất' : _rangeLabel;

  bool _isInRange(DateTime? date) {
    if (widget.rangeDays == 0) return true;
    if (date == null) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final value = date.toLocal();
    final dateOnly = DateTime(value.year, value.month, value.day);
    final firstDay = today.subtract(Duration(days: widget.rangeDays - 1));
    return !dateOnly.isBefore(firstDay) && !dateOnly.isAfter(today);
  }

  List<List<String>> _accountTrendRows(List<AccountModel> accounts) {
    final now = DateTime.now();
    final counts = List<int>.filled(7, 0);

    if (widget.rangeDays == 0) {
      final firstMonth = DateTime(now.year, now.month - 6, 1);
      for (final account in accounts) {
        final created = account.createdDate?.toLocal();
        if (created == null) continue;
        final monthIndex =
            (created.year - firstMonth.year) * 12 +
            created.month -
            firstMonth.month;
        if (monthIndex >= 0 && monthIndex < counts.length) {
          counts[monthIndex]++;
        }
      }

      return [
        ['Thang', 'Tai khoan moi'],
        for (var index = 0; index < counts.length; index++)
          [
            DateTime(
              now.year,
              now.month - 6 + index,
            ).month.toString().padLeft(2, '0'),
            _formatNumber(counts[index]),
          ],
      ];
    }

    final today = DateTime(now.year, now.month, now.day);
    final start = today.subtract(Duration(days: widget.rangeDays - 1));
    const weekdays = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
    for (final account in accounts) {
      final created = account.createdDate?.toLocal();
      if (created == null) continue;
      final createdDay = DateTime(created.year, created.month, created.day);
      final daysAgo = createdDay.difference(start).inDays;
      if (daysAgo < 0 || daysAgo >= widget.rangeDays) continue;
      final index = widget.rangeDays == 7
          ? daysAgo
          : (daysAgo * counts.length / widget.rangeDays).floor();
      counts[index]++;
    }

    return [
      ['Thoi gian', 'Tai khoan moi'],
      for (var index = 0; index < counts.length; index++)
        [
          widget.rangeDays == 7
              ? weekdays[start.add(Duration(days: index)).weekday - 1]
              : '${(index * widget.rangeDays + 6) ~/ 7 + 1}-'
                    '${((index + 1) * widget.rangeDays + 6) ~/ 7}',
          _formatNumber(counts[index]),
        ],
    ];
  }

  Future<_StatisticsReportData> _fetchReportData() async {
    final results = await Future.wait<Object>([
      AdminStatisticsService.getOverview(),
      SchoolRepository.loadSchools(),
      AdminAccountService.getAccounts(),
      AdminContentRepository.subjects(),
      AdminContentRepository.questions(),
      AdminContentRepository.materials(),
      AdminContentRepository.activity(),
      AdminExamService().getAllExams(),
    ]);

    return _StatisticsReportData(
      AdminStatisticsModel.fromJson(
        Map<String, dynamic>.from(results[0] as Map),
      ),
      results[1] as List<SchoolRecord>,
      results[2] as List<AccountModel>,
      results[3] as List<AdminSubject>,
      results[4] as List<AdminQuestion>,
      results[5] as List<AdminMaterial>,
      results[6] as List<AdminActivity>,
      results[7] as List<AdminExam>,
    );
  }

  Future<void> _loadStatistics() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final data = await _fetchReportData();
      if (!mounted) return;
      setState(() {
        _reportData = data;
        _generatedAt = DateTime.now();
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = error.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<Uint8List> _createPdf(
    _StatisticsReportData data,
    DateTime generatedAt,
  ) async {
    final regularFont = pw.Font.ttf(
      await rootBundle.load('assets/fonts/arial.ttf'),
    );
    final boldFont = pw.Font.ttf(
      await rootBundle.load('assets/fonts/arialbd.ttf'),
    );
    final pdf = pw.Document();
    final theme = pw.ThemeData.withFont(base: regularFont, bold: boldFont);
    final navy = PdfColor.fromHex('#072C56');
    final blue = PdfColor.fromHex('#168EF2');
    final grey = PdfColor.fromHex('#6C7C89');
    final paleBlue = PdfColor.fromHex('#EAF1F8');
    var pageNumber = 0;

    pw.Widget header(String title, String subtitle) {
      return pw.Container(
        width: double.infinity,
        padding: const pw.EdgeInsets.only(bottom: 12),
        decoration: pw.BoxDecoration(
          border: pw.Border(bottom: pw.BorderSide(color: blue, width: 2)),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'THONG KE HE THONG ON THI',
              style: pw.TextStyle(font: boldFont, fontSize: 9, color: blue),
            ),
            pw.SizedBox(height: 7),
            pw.Text(
              title,
              style: pw.TextStyle(font: boldFont, fontSize: 19, color: navy),
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              subtitle,
              style: pw.TextStyle(font: regularFont, fontSize: 9, color: grey),
            ),
          ],
        ),
      );
    }

    pw.Widget sectionTitle(String title) => pw.Padding(
      padding: const pw.EdgeInsets.only(top: 15, bottom: 7),
      child: pw.Text(
        title,
        style: pw.TextStyle(font: boldFont, fontSize: 12, color: navy),
      ),
    );

    pw.Widget table(List<List<String>> rows) => pw.TableHelper.fromTextArray(
      context: null,
      data: rows,
      border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
      headerDecoration: pw.BoxDecoration(color: paleBlue),
      headerStyle: pw.TextStyle(font: boldFont, fontSize: 8, color: navy),
      cellStyle: pw.TextStyle(font: regularFont, fontSize: 8, color: navy),
      cellPadding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      cellAlignment: pw.Alignment.centerLeft,
    );

    pw.Widget note(String text) => pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.all(9),
      decoration: pw.BoxDecoration(
        color: paleBlue,
        borderRadius: pw.BorderRadius.circular(5),
      ),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: regularFont, fontSize: 8, color: navy),
      ),
    );

    pw.Widget metricGrid(List<(String, String)> metrics) {
      pw.Widget metricCard((String, String) metric) => pw.Container(
        padding: const pw.EdgeInsets.all(9),
        decoration: pw.BoxDecoration(
          color: paleBlue,
          borderRadius: pw.BorderRadius.circular(5),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              metric.$1,
              style: pw.TextStyle(font: boldFont, fontSize: 15, color: navy),
            ),
            pw.SizedBox(height: 3),
            pw.Text(
              metric.$2,
              style: pw.TextStyle(font: regularFont, fontSize: 8, color: grey),
            ),
          ],
        ),
      );

      return pw.Column(
        children: [
          for (var index = 0; index < metrics.length; index += 2)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 7),
              child: pw.Row(
                children: [
                  pw.Expanded(child: metricCard(metrics[index])),
                  pw.SizedBox(width: 8),
                  pw.Expanded(
                    child: index + 1 < metrics.length
                        ? metricCard(metrics[index + 1])
                        : pw.SizedBox(),
                  ),
                ],
              ),
            ),
        ],
      );
    }

    pw.Widget chartPanel(String title, pw.Widget chart) => pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        color: PdfColors.white,
        border: pw.Border.all(color: PdfColors.grey300, width: 0.6),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(font: boldFont, fontSize: 10, color: navy),
          ),
          pw.SizedBox(height: 7),
          chart,
        ],
      ),
    );

    pw.Widget horizontalBars(Map<String, int> counts, {int limit = 6}) {
      final entries = counts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      final visible = entries.take(limit).toList();
      if (visible.isEmpty) return note('Chưa có dữ liệu để phân tích.');
      final maxValue = visible.first.value;
      const barWidth = 250.0;

      return pw.Column(
        children: [
          for (final entry in visible)
            pw.Padding(
              padding: const pw.EdgeInsets.symmetric(vertical: 3),
              child: pw.Row(
                children: [
                  pw.SizedBox(
                    width: 105,
                    child: pw.Text(
                      entry.key,
                      maxLines: 1,
                      overflow: pw.TextOverflow.clip,
                      style: pw.TextStyle(
                        font: regularFont,
                        fontSize: 8,
                        color: navy,
                      ),
                    ),
                  ),
                  pw.SizedBox(width: 7),
                  pw.Container(
                    width: barWidth,
                    height: 8,
                    decoration: pw.BoxDecoration(
                      color: paleBlue,
                      borderRadius: pw.BorderRadius.circular(4),
                    ),
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Container(
                        width: maxValue == 0
                            ? 0
                            : barWidth * entry.value / maxValue,
                        height: 8,
                        decoration: pw.BoxDecoration(
                          color: blue,
                          borderRadius: pw.BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  pw.SizedBox(width: 7),
                  pw.SizedBox(
                    width: 32,
                    child: pw.Text(
                      _formatNumber(entry.value),
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(
                        font: boldFont,
                        fontSize: 8,
                        color: navy,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      );
    }

    pw.Widget trendBars(List<List<String>> rows) {
      final points = rows.skip(1).toList();
      final values = points
          .map((point) => int.tryParse(point[1].replaceAll('.', '')) ?? 0)
          .toList();
      final maxValue = values.fold<int>(
        0,
        (maximum, value) => value > maximum ? value : maximum,
      );

      return pw.SizedBox(
        height: 105,
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            for (var index = 0; index < points.length; index++)
              pw.Expanded(
                child: pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.Text(
                      _formatNumber(values[index]),
                      style: pw.TextStyle(
                        font: regularFont,
                        fontSize: 7,
                        color: grey,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Container(
                      width: 16,
                      height: maxValue == 0 || values[index] == 0
                          ? 2
                          : 62 * values[index] / maxValue,
                      decoration: pw.BoxDecoration(
                        color: blue,
                        borderRadius: pw.BorderRadius.circular(3),
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Text(
                      points[index][0],
                      style: pw.TextStyle(
                        font: regularFont,
                        fontSize: 7,
                        color: grey,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    }

    pw.Widget donutChart(Map<String, int> counts) {
      final entries = counts.entries.where((entry) => entry.value > 0).toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      final total = entries.fold<int>(0, (sum, entry) => sum + entry.value);
      if (total == 0) return note('Chưa có dữ liệu để phân tích.');
      const colors = [
        PdfColor.fromInt(0xFF168EF2),
        PdfColor.fromInt(0xFF20A67A),
        PdfColor.fromInt(0xFFF2B544),
        PdfColor.fromInt(0xFF9B59B6),
        PdfColor.fromInt(0xFFE56B63),
        PdfColor.fromInt(0xFF13A7A0),
      ];

      return pw.Row(
        children: [
          pw.SizedBox(
            width: 135,
            height: 135,
            child: pw.Chart(
              grid: pw.PieGrid(),
              datasets: [
                for (var index = 0; index < entries.length; index++)
                  pw.PieDataSet(
                    value: entries[index].value,
                    color: colors[index % colors.length],
                    legendPosition: pw.PieLegendPosition.none,
                    innerRadius: 25,
                  ),
              ],
              overlay: pw.Center(
                child: pw.Text(
                  _formatNumber(total),
                  style: pw.TextStyle(
                    font: boldFont,
                    fontSize: 12,
                    color: navy,
                  ),
                ),
              ),
            ),
          ),
          pw.SizedBox(width: 10),
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                for (var index = 0; index < entries.length; index++)
                  pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(vertical: 3),
                    child: pw.Row(
                      children: [
                        pw.Container(
                          width: 7,
                          height: 7,
                          decoration: pw.BoxDecoration(
                            color: colors[index % colors.length],
                            shape: pw.BoxShape.circle,
                          ),
                        ),
                        pw.SizedBox(width: 5),
                        pw.Expanded(
                          child: pw.Text(
                            entries[index].key,
                            style: pw.TextStyle(
                              font: regularFont,
                              fontSize: 8,
                              color: navy,
                            ),
                          ),
                        ),
                        pw.Text(
                          '${_formatNumber(entries[index].value)} (${(entries[index].value * 100 / total).round()}%)',
                          style: pw.TextStyle(
                            font: boldFont,
                            fontSize: 8,
                            color: navy,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      );
    }

    void addReportPage(String title, String subtitle, List<pw.Widget> content) {
      final currentPage = ++pageNumber;
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          theme: theme,
          margin: const pw.EdgeInsets.all(34),
          build: (_) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              header(title, subtitle),
              ...content,
              pw.Spacer(),
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text(
                  'Trang $currentPage/6 • Xuất lúc ${_formatDateTime(generatedAt)}',
                  style: pw.TextStyle(
                    font: regularFont,
                    fontSize: 8,
                    color: grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    Map<String, int> countsBy<T>(
      List<T> values,
      String Function(T value) labelOf,
    ) {
      final counts = <String, int>{};
      for (final value in values) {
        final label = labelOf(value).trim();
        final key = label.isEmpty ? 'Chưa phân loại' : label;
        counts.update(key, (count) => count + 1, ifAbsent: () => 1);
      }
      return counts;
    }

    final stats = data.summary;
    final accountsInRange = data.accounts
        .where((account) => _isInRange(account.createdDate))
        .toList();
    final examsInRange = data.exams
        .where((exam) => _isInRange(exam.createdDate))
        .toList();
    final materialsInRange = data.materials
        .where((material) => _isInRange(material.updatedDate))
        .toList();
    final activitiesInRange = data.activities
        .where((activity) => _isInRange(activity.time))
        .toList();
    final accountTrendRows = _accountTrendRows(data.accounts);
    final activeAccounts = data.accounts
        .where((account) => account.isActive)
        .length;
    final lockedAccounts = data.accounts.length - activeAccounts;
    final newStudents = accountsInRange
        .where((account) => account.roleId.toUpperCase() == 'R01')
        .length;
    List<AccountModel> accountsForSchool(SchoolRecord school) => data.accounts
        .where((account) => account.schoolId == school.id)
        .toList();
    int studentsForSchool(SchoolRecord school) => accountsForSchool(
      school,
    ).where((account) => account.roleId.toUpperCase() == 'R01').length;
    int teachersForSchool(SchoolRecord school) => accountsForSchool(
      school,
    ).where((account) => account.roleId.toUpperCase() == 'R02').length;
    int newStudentsAtSchool(SchoolRecord school) => accountsInRange
        .where(
          (account) =>
              account.schoolId == school.id &&
              account.roleId.toUpperCase() == 'R01',
        )
        .length;
    int newTeachersAtSchool(SchoolRecord school) => accountsInRange
        .where(
          (account) =>
              account.schoolId == school.id &&
              account.roleId.toUpperCase() == 'R02',
        )
        .length;
    final schoolStudents = data.schools.fold<int>(
      0,
      (total, school) => total + studentsForSchool(school),
    );
    final schoolTeachers = data.schools.fold<int>(
      0,
      (total, school) => total + teachersForSchool(school),
    );
    final newSchoolStudents = data.schools.fold<int>(
      0,
      (total, school) => total + newStudentsAtSchool(school),
    );
    final newTeachersInSchools = data.schools.fold<int>(
      0,
      (total, school) => total + newTeachersAtSchool(school),
    );
    final freeCandidates = data.accounts
        .where(
          (account) =>
              account.roleId.toUpperCase() == 'R01' && account.schoolId == null,
        )
        .length;
    final teachers = data.accounts
        .where((account) => account.roleId.toUpperCase() == 'R02')
        .length;
    final headOfSubjects = data.accounts
        .where((account) => account.roleId.toUpperCase() == 'R03')
        .length;
    final admins = data.accounts
        .where((account) => account.roleId.toUpperCase() == 'R04')
        .length;
    final questionCounts = countsBy<AdminQuestion>(
      data.questions,
      (question) => question.subjectName.isNotEmpty
          ? question.subjectName
          : question.subjectId,
    );
    final questionTypes = countsBy<AdminQuestion>(
      data.questions,
      (question) => question.questionType,
    );
    final difficulties = countsBy<AdminQuestion>(
      data.questions,
      (question) => question.difficulty,
    );
    final examTypes = countsBy<AdminExam>(
      examsInRange,
      (exam) => _examTypeLabel(exam.examType),
    );
    final subjectNames = {
      for (final subject in data.subjects) subject.id: subject.name,
    };
    final examsBySubject = countsBy<AdminExam>(
      examsInRange,
      (exam) => subjectNames[exam.subjectId] ?? exam.subjectId ?? '',
    );

    addReportPage(
      '01 • Tổng quan',
      'Số liệu hiện có • xu hướng tài khoản mới trong $_accountTrendRangeLabel',
      [
        metricGrid([
          (_formatNumber(data.schools.length), 'Trường học'),
          (_formatNumber(data.accounts.length), 'Tài khoản'),
          (_formatNumber(stats.totalExams), 'Đề thi'),
          (_formatNumber(stats.totalAttempts), 'Lượt làm bài'),
        ]),
        chartPanel(
          'Trạng thái tài khoản',
          donutChart({
            'Đang hoạt động': activeAccounts,
            'Đã khóa': lockedAccounts,
          }),
        ),
        chartPanel('Tài khoản mới theo thời gian', trendBars(accountTrendRows)),
        note(
          'Số liệu tài khoản, vai trò và trạng thái đếm từ danh sách tài khoản quản trị. '
          'Lượt làm bài là số tích lũy toàn thời gian.',
        ),
      ],
    );

    final sortedSchools = [...data.schools]
      ..sort((a, b) => studentsForSchool(b).compareTo(studentsForSchool(a)));
    final activeSchools = data.schools
        .where((school) => school.isActive)
        .length;
    final lockedSchools = data.schools.length - activeSchools;
    final studentsBySchool = Map<String, int>.fromEntries(
      sortedSchools
          .take(6)
          .map((school) => MapEntry(school.name, studentsForSchool(school))),
    );
    addReportPage(
      '02 • Trường học',
      widget.rangeDays == 0
          ? 'Quy mô và trạng thái hiện có'
          : 'Quy mô hiện có • tài khoản mới trong $_rangeLabel',
      [
        metricGrid([
          (_formatNumber(activeSchools), 'Trường hoạt động'),
          (_formatNumber(lockedSchools), 'Trường tạm khóa'),
          (_formatNumber(schoolStudents), 'Học sinh'),
          (_formatNumber(schoolTeachers), 'Giáo viên'),
          if (widget.rangeDays != 0)
            (_formatNumber(newSchoolStudents), 'Học sinh mới'),
          if (widget.rangeDays != 0)
            (_formatNumber(newTeachersInSchools), 'Giáo viên mới'),
        ]),
        chartPanel(
          'Quy mô học sinh theo trường',
          horizontalBars(studentsBySchool, limit: 6),
        ),
        sectionTitle('Chi tiết trường (tối đa 6 trường theo số học sinh)'),
        table([
          [
            'Truong',
            'Trang thai',
            'Tai khoan',
            'Hoc sinh',
            'Giao vien',
            if (widget.rangeDays != 0) 'Moi trong ky',
          ],
          for (final school in sortedSchools.take(6))
            [
              school.name,
              school.statusLabel,
              _formatNumber(accountsForSchool(school).length),
              _formatNumber(studentsForSchool(school)),
              _formatNumber(teachersForSchool(school)),
              if (widget.rangeDays != 0)
                '${newStudentsAtSchool(school)} HS / ${newTeachersAtSchool(school)} GV',
            ],
        ]),
      ],
    );

    addReportPage(
      '03 • Tài khoản',
      widget.rangeDays == 0
          ? 'Vai trò và trạng thái tài khoản hiện có'
          : 'Tài khoản hiện có • phát sinh trong $_rangeLabel',
      [
        metricGrid([
          (_formatNumber(data.accounts.length), 'Tổng tài khoản'),
          (_formatNumber(activeAccounts), 'Đang hoạt động'),
          (_formatNumber(lockedAccounts), 'Đã khóa'),
          if (widget.rangeDays != 0)
            (_formatNumber(accountsInRange.length), 'Tài khoản mới'),
        ]),
        chartPanel(
          'Tài khoản theo vai trò',
          donutChart({
            'Học sinh tại trường': schoolStudents,
            'Thí sinh tự do': freeCandidates,
            'Giáo viên': teachers,
            'Trưởng bộ môn': headOfSubjects,
            'Quản trị viên': admins,
          }),
        ),
        chartPanel('Tài khoản mới theo thời gian', trendBars(accountTrendRows)),
        chartPanel(
          'Trạng thái tài khoản',
          donutChart({
            'Đang hoạt động': activeAccounts,
            'Đã khóa': lockedAccounts,
          }),
        ),
      ],
    );

    addReportPage(
      '04 • Nội dung',
      widget.rangeDays == 0
          ? 'Số lượng nội dung hiện có'
          : 'Nội dung hiện có • đề thi, tài liệu trong $_rangeLabel',
      [
        metricGrid([
          (_formatNumber(data.questions.length), 'Câu hỏi'),
          (
            _formatNumber(
              data.subjects.fold<int>(
                0,
                (total, subject) => total + subject.topicCount,
              ),
            ),
            'Chuyên đề',
          ),
          (_formatNumber(examsInRange.length), 'Đề thi'),
          (_formatNumber(materialsInRange.length), 'Tài liệu'),
        ]),
        chartPanel(
          'Ngân hàng câu hỏi theo môn',
          horizontalBars(questionCounts, limit: 4),
        ),
        chartPanel('Câu hỏi theo loại', donutChart(questionTypes)),
        chartPanel(
          'Câu hỏi theo độ khó',
          horizontalBars(difficulties, limit: 4),
        ),
        chartPanel('Đề thi theo loại', donutChart(examTypes)),
      ],
    );

    addReportPage(
      '05 • Học tập',
      widget.rangeDays == 0
          ? 'Lượt làm tích lũy và quy mô học sinh'
          : 'Lượt làm tích lũy • học sinh, đề thi trong $_rangeLabel',
      [
        metricGrid([
          (_formatNumber(stats.totalAttempts), 'Lượt làm bài • tích lũy'),
          (_formatNumber(examsInRange.length), 'Đề thi'),
          (_formatNumber(newStudents), 'Học sinh'),
        ]),
        chartPanel(
          widget.rangeDays == 0
              ? 'Đề thi theo môn • toàn thời gian'
              : 'Đề thi mới theo môn',
          horizontalBars(examsBySubject, limit: 6),
        ),
        note(
          'API hiện cung cấp tổng lượt làm bài, chưa cung cấp lịch sử điểm/lượt làm '
          'theo ngày hoặc theo môn; báo cáo không tự suy diễn các số liệu này.',
        ),
      ],
    );

    final recentActivities = [
      ...activitiesInRange,
    ]..sort((a, b) => (b.time ?? DateTime(0)).compareTo(a.time ?? DateTime(0)));
    addReportPage(
      '06 • Hệ thống',
      widget.rangeDays == 0
          ? 'Trạng thái tài khoản và nhật ký hoạt động'
          : 'Trạng thái hiện có • nhật ký trong $_rangeLabel',
      [
        metricGrid([
          (_formatNumber(data.accounts.length), 'Tổng tài khoản'),
          (_formatNumber(activeAccounts), 'Đang hoạt động'),
          (_formatNumber(lockedAccounts), 'Đã khóa'),
          if (widget.rangeDays != 0)
            (_formatNumber(accountsInRange.length), 'Tài khoản mới'),
          (_formatNumber(activitiesInRange.length), 'Hoạt động trong kỳ'),
        ]),
        chartPanel(
          'Trạng thái tài khoản',
          donutChart({
            'Đang hoạt động': activeAccounts,
            'Đã khóa': lockedAccounts,
          }),
        ),
        chartPanel(
          'Hoạt động quản trị trong kỳ (${_formatNumber(activitiesInRange.length)})',
          table([
            ['Thoi gian', 'Hoat dong', 'Bang du lieu'],
            for (final activity in recentActivities.take(5))
              [
                activity.time == null ? '—' : _formatDateTime(activity.time!),
                activity.action.isEmpty ? 'Cap nhat du lieu' : activity.action,
                activity.table,
              ],
          ]),
        ),
        note(
          'Nhật ký hoạt động lấy theo tài khoản quản trị hiện đăng nhập. '
          'Hiển thị tối đa 5 hoạt động mới nhất trong kỳ.',
        ),
      ],
    );

    return Uint8List.fromList(await pdf.save());
  }

  String _examTypeLabel(String type) {
    switch (type.toUpperCase()) {
      case 'EXAM':
      case 'DATASET':
        return 'De thi';
      case 'PRACTICE':
      case 'REVIEW':
        return 'De on';
      default:
        return type.isEmpty ? 'Khac' : type;
    }
  }

  Future<void> _exportPdf() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);

    try {
      final data = await _fetchReportData();
      final generatedAt = DateTime.now();
      final bytes = await _createPdf(data, generatedAt);
      if (!mounted) return;

      await Printing.layoutPdf(
        onLayout: (_) async => bytes,
        name:
            'Bao_cao_thong_ke_${generatedAt.year}'
            '${generatedAt.month.toString().padLeft(2, '0')}'
            '${generatedAt.day.toString().padLeft(2, '0')}.pdf',
      );

      if (!mounted) return;
      setState(() {
        _reportData = data;
        _generatedAt = generatedAt;
      });
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Không thể xuất báo cáo: $error'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: _blue));
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 42),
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
                style: const TextStyle(color: _grey, fontSize: 12),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _loadStatistics,
                icon: const Icon(Icons.refresh),
                label: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }

    final data = _reportData!;
    final stats = data.summary;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Báo cáo thống kê hệ thống',
                style: TextStyle(
                  color: _navy,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Số liệu cập nhật ${_formatDateTime(_generatedAt ?? DateTime.now())} • $_rangeLabel',
                style: const TextStyle(color: _grey, fontSize: 11),
              ),
              const SizedBox(height: 12),
              _summaryRow('Trường học', data.schools.length),
              _summaryRow('Tài khoản', data.accounts.length),
              _summaryRow('Đề thi', stats.totalExams),
              _summaryRow('Lượt làm bài', stats.totalAttempts),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (var index = 0; index < _sections.length; index++)
          _sectionPreview(index + 1, _sections[index].$1, _sections[index].$2),
        const SizedBox(height: 16),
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
              _isExporting ? 'Đang tạo báo cáo...' : 'Tải báo cáo PDF',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: _blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _summaryRow(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: _grey, fontSize: 12),
            ),
          ),
          Text(
            _formatNumber(value),
            style: const TextStyle(
              color: _navy,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionPreview(int page, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF1F8),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$page',
              style: const TextStyle(
                color: _blue,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: _grey, fontSize: 10),
                ),
              ],
            ),
          ),
          const Icon(Icons.description_outlined, color: _blue, size: 17),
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
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: _navy),
                    tooltip: 'Quay lại',
                  ),
                  const Expanded(
                    child: Text(
                      'Báo cáo thống kê',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _isLoading ? null : _loadStatistics,
                    icon: const Icon(Icons.refresh, color: _blue),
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

class _StatisticsReportData {
  const _StatisticsReportData(
    this.summary,
    this.schools,
    this.accounts,
    this.subjects,
    this.questions,
    this.materials,
    this.activities,
    this.exams,
  );

  final AdminStatisticsModel summary;
  final List<SchoolRecord> schools;
  final List<AccountModel> accounts;
  final List<AdminSubject> subjects;
  final List<AdminQuestion> questions;
  final List<AdminMaterial> materials;
  final List<AdminActivity> activities;
  final List<AdminExam> exams;
}
