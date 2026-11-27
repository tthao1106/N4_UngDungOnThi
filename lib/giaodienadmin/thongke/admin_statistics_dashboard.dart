import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKeBaoCaoSanSang.dart';
import 'package:ungdungonthi/models/admin/account_model.dart';
import 'package:ungdungonthi/models/admin/admin_exam.dart';
import 'package:ungdungonthi/models/admin/admin_statistics_model.dart';
import 'package:ungdungonthi/services/admin_account_service.dart';
import 'package:ungdungonthi/services/admin_exam_service.dart';
import 'package:ungdungonthi/services/admin_statistics_service.dart';

const _blue = Color(0xFF168EF2);
const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);
const _muted = Color(0xFF748194);

class AdminStatisticsDashboard extends StatefulWidget {
  const AdminStatisticsDashboard({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<AdminStatisticsDashboard> createState() =>
      _AdminStatisticsDashboardState();
}

class _AdminStatisticsDashboardState extends State<AdminStatisticsDashboard> {
  static const _tabs = [
    'Tổng quan',
    'Trường học',
    'Tài khoản',
    'Nội dung',
    'Học tập',
    'Hệ thống',
  ];

  static const _weekdays = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];

  late int _selectedTab;
  AdminStatisticsModel? _summary;
  List<AccountModel> _accounts = const [];
  List<SchoolRecord> _schools = const [];
  List<AdminSubject> _subjects = const [];
  List<AdminQuestion> _questions = const [];
  List<AdminMaterial> _materials = const [];
  List<AdminActivity> _activities = const [];
  List<AdminExam> _exams = const [];
  bool _isLoading = true;
  String? _errorMessage;
  String? _activityError;
  DateTime? _lastUpdated;
  int _trendRangeDays = 7;

  @override
  void initState() {
    super.initState();
    _selectedTab = widget.initialTab.clamp(0, _tabs.length - 1);
    _trendRangeDays = _defaultRangeForTab(_selectedTab);
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _activityError = null;
    });

    try {
      final results = await Future.wait<Object>([
        AdminStatisticsService.getOverview(),
        AdminAccountService.getAccounts(),
        SchoolRepository.loadSchools(),
        AdminContentRepository.subjects(),
        AdminContentRepository.questions(),
        AdminContentRepository.materials(),
        _loadActivities(),
        AdminExamService().getAllExams(),
      ]);

      final activityResult = results[6] as _ActivityResult;
      if (!mounted) return;
      setState(() {
        _summary = AdminStatisticsModel.fromJson(
          Map<String, dynamic>.from(results[0] as Map),
        );
        _accounts = results[1] as List<AccountModel>;
        _schools = results[2] as List<SchoolRecord>;
        _subjects = results[3] as List<AdminSubject>;
        _questions = results[4] as List<AdminQuestion>;
        _materials = results[5] as List<AdminMaterial>;
        _activities = activityResult.activities;
        _activityError = activityResult.error;
        _exams = results[7] as List<AdminExam>;
        _lastUpdated = DateTime.now();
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

  Future<_ActivityResult> _loadActivities() async {
    try {
      return _ActivityResult(await AdminContentRepository.activity(), null);
    } catch (error) {
      return _ActivityResult(
        const [],
        error.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  String _formatNumber(int value) => value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );

  int _defaultRangeForTab(int tab) {
    switch (tab) {
      case 1:
      case 3:
      case 4:
        return 30;
      case 5:
        return 7;
      default:
        return 7;
    }
  }

  bool _isInSelectedRange(DateTime? date) {
    if (_trendRangeDays == 0) return true;
    if (date == null) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final value = date.toLocal();
    final dateOnly = DateTime(value.year, value.month, value.day);
    final firstDay = today.subtract(Duration(days: _trendRangeDays - 1));
    return !dateOnly.isBefore(firstDay) && !dateOnly.isAfter(today);
  }

  List<AccountModel> get _accountsInRange => _accounts
      .where((account) => _isInSelectedRange(account.createdDate))
      .toList();

  List<AccountModel> get _studentsInRange => _accountsInRange
      .where((account) => account.roleId.toUpperCase() == 'R01')
      .toList();

  List<AdminExam> get _examsInRange =>
      _exams.where((exam) => _isInSelectedRange(exam.createdDate)).toList();

  List<AdminMaterial> get _materialsInRange => _materials
      .where((material) => _isInSelectedRange(material.updatedDate))
      .toList();

  List<AdminActivity> get _activitiesInRange => _activities
      .where((activity) => _isInSelectedRange(activity.time))
      .toList();

  int get _totalAccountCount => _accounts.length;

  int get _activeAccountCount =>
      _accounts.where((account) => account.isActive).length;

  int get _lockedAccountCount => _totalAccountCount - _activeAccountCount;

  int get _studentAccountCount => _accounts
      .where((account) => account.roleId.toUpperCase() == 'R01')
      .length;

  @override
  Widget build(BuildContext context) {
    return AdminDashboardBack(
      child: Scaffold(
        backgroundColor: _background,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _loadStatistics,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 10),
                      _buildTabs(),
                      const SizedBox(height: 12),
                      _buildFilters(),
                      const SizedBox(height: 10),
                      if (_isLoading)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 80),
                          child: Center(
                            child: CircularProgressIndicator(color: _blue),
                          ),
                        )
                      else if (_errorMessage != null)
                        _buildError()
                      else if (_summary != null) ...[
                        _buildSelectedContent(_summary!),
                        if (_lastUpdated != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            'Cập nhật lúc ${_formatDateTime(_lastUpdated!)}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: _muted, fontSize: 10),
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
              ),
              const AdminBottomNavigation(currentIndex: 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        IconButton(
          onPressed: () => returnToAdminDashboard(context),
          icon: const Icon(Icons.arrow_back, color: _navy, size: 21),
          tooltip: 'Quay lại',
          visualDensity: VisualDensity.compact,
        ),
        const Expanded(
          child: Text(
            'Thống kê hệ thống',
            style: TextStyle(
              color: _navy,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        IconButton(
          onPressed: _isLoading ? null : _loadStatistics,
          icon: const Icon(Icons.refresh, color: _blue, size: 19),
          tooltip: 'Làm mới dữ liệu',
          visualDensity: VisualDensity.compact,
        ),
        TextButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => ThongKeBaoCaoSanSang(rangeDays: _trendRangeDays),
            ),
          ),
          icon: const Icon(Icons.file_download_outlined, size: 15),
          label: const Text('Xuất báo cáo', style: TextStyle(fontSize: 10)),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            foregroundColor: _navy,
            visualDensity: VisualDensity.compact,
          ),
        ),
      ],
    );
  }

  Widget _buildTabs() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _tabs.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        mainAxisExtent: 36,
      ),
      itemBuilder: (context, index) {
        final selected = index == _selectedTab;
        return InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => setState(() {
            _selectedTab = index;
            _trendRangeDays = _defaultRangeForTab(index);
          }),
          child: Container(
            width: double.infinity,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? _blue : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: selected ? _blue : const Color(0xFFC9D2DC),
                width: 0.8,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                _tabs[index],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? Colors.white : _navy,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFilters() {
    return Row(
      children: [
        PopupMenuButton<int>(
          initialValue: _trendRangeDays,
          onSelected: (days) => setState(() => _trendRangeDays = days),
          itemBuilder: (context) => const [
            PopupMenuItem(value: 7, child: Text('7 ngày gần nhất')),
            PopupMenuItem(value: 30, child: Text('30 ngày gần nhất')),
            PopupMenuItem(value: 90, child: Text('90 ngày gần nhất')),
            PopupMenuItem(value: 0, child: Text('Toàn thời gian')),
          ],
          child: _dateFilterLabel(
            _trendRangeDays == 0
                ? 'Toàn thời gian'
                : '$_trendRangeDays ngày gần nhất',
          ),
        ),
        const Spacer(),
        Text(
          _tabs[_selectedTab],
          style: const TextStyle(
            color: _navy,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildError() {
    return _panel(
      child: Column(
        children: [
          const Icon(Icons.error_outline, color: Colors.redAccent, size: 38),
          const SizedBox(height: 8),
          const Text(
            'Không thể tải thống kê',
            style: TextStyle(color: _navy, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            _errorMessage!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _muted, fontSize: 12),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _loadStatistics,
            icon: const Icon(Icons.refresh),
            label: const Text('Thử lại'),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedContent(AdminStatisticsModel summary) {
    switch (_selectedTab) {
      case 1:
        return _buildSchools();
      case 2:
        return _buildAccounts();
      case 3:
        return _buildContent();
      case 4:
        return _buildStudy(summary);
      case 5:
        return _buildSystem(summary);
      default:
        return _buildOverview(summary);
    }
  }

  Widget _buildOverview(AdminStatisticsModel summary) {
    final questionsBySubject = _questionCountsBySubject;
    final totalAccounts = _totalAccountCount;
    final activeAccounts = _activeAccountCount;

    return Column(
      children: [
        _metricGrid([
          _MetricData(
            _formatNumber(_schools.length),
            'Trường học',
            const Color(0xFFDDF2E2),
          ),
          _MetricData(
            _formatNumber(totalAccounts),
            'Tài khoản',
            const Color(0xFFFFF3CF),
          ),
          _MetricData(
            _formatNumber(summary.totalAttempts),
            'Lượt làm bài',
            const Color(0xFFF3E5F5),
          ),
          _MetricData(
            _formatNumber(summary.totalExams),
            'Đề thi',
            const Color(0xFFDFF2F5),
          ),
        ]),
        const SizedBox(height: 9),
        _lineChartPanel(
          title: 'Tài khoản mới theo thời gian',
          subtitle: _trendSubtitle,
          points: _accountCreationTrend,
        ),
        const SizedBox(height: 9),
        _panel(
          child: Row(
            children: [
              const Icon(
                Icons.health_and_safety_outlined,
                color: Color(0xFF15966A),
                size: 24,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Tài khoản đang hoạt động',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${_formatNumber(activeAccounts)} / ${_formatNumber(totalAccounts)} tài khoản',
                      style: const TextStyle(color: _muted, fontSize: 9),
                    ),
                  ],
                ),
              ),
              Text(
                '${_percentage(activeAccounts, totalAccounts)}%',
                style: const TextStyle(
                  color: Color(0xFF15966A),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        if (questionsBySubject.isNotEmpty) ...[
          const SizedBox(height: 9),
          _barChartPanel(
            title: 'Ngân hàng câu hỏi theo môn',
            items: questionsBySubject.take(4).toList(),
          ),
        ],
      ],
    );
  }

  Widget _buildSchools() {
    final activeSchools = _schools.where((school) => school.isActive).length;
    final lockedSchools = _schools.length - activeSchools;
    final schoolStats = _schools.map((school) {
      final allAccounts = _accounts
          .where((account) => account.schoolId == school.id)
          .toList();
      final periodAccounts =
          (_trendRangeDays == 0 ? _accounts : _accountsInRange)
              .where((account) => account.schoolId == school.id)
              .toList();
      return _SchoolStat(
        school,
        allAccounts
            .where((account) => account.roleId.toUpperCase() == 'R01')
            .length,
        allAccounts
            .where((account) => account.roleId.toUpperCase() == 'R02')
            .length,
        allAccounts.length,
        periodAccounts
            .where((account) => account.roleId.toUpperCase() == 'R01')
            .length,
        periodAccounts
            .where((account) => account.roleId.toUpperCase() == 'R02')
            .length,
      );
    }).toList();
    final students = schoolStats.fold<int>(
      0,
      (total, school) => total + school.students,
    );
    final teachers = schoolStats.fold<int>(
      0,
      (total, school) => total + school.teachers,
    );
    final maxStudents = schoolStats.fold<int>(
      0,
      (maximum, school) =>
          maximum > school.students ? maximum : school.students,
    );
    final sortedSchools = [...schoolStats]
      ..sort((a, b) => b.students.compareTo(a.students));

    return Column(
      children: [
        _metricGrid([
          _MetricData(
            _formatNumber(activeSchools),
            'Trường hoạt động',
            const Color(0xFFDDF2E2),
          ),
          _MetricData(
            _formatNumber(lockedSchools),
            'Trường tạm khóa',
            const Color(0xFFFCE1DE),
          ),
          _MetricData(
            _formatNumber(students),
            'Học sinh',
            const Color(0xFFDFF2F5),
          ),
          _MetricData(
            _formatNumber(teachers),
            'Giáo viên',
            const Color(0xFFFFF3CF),
          ),
        ]),
        if (_trendRangeDays != 0) ...[
          const SizedBox(height: 9),
          _panel(
            child: Row(
              children: [
                const Icon(Icons.trending_up, color: _blue, size: 16),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    'Tài khoản mới ($_trendSubtitle): ${_formatNumber(schoolStats.fold<int>(0, (total, school) => total + school.newStudents))} học sinh • ${_formatNumber(schoolStats.fold<int>(0, (total, school) => total + school.newTeachers))} giáo viên',
                    style: const TextStyle(color: _navy, fontSize: 9),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 9),
        if (sortedSchools.isEmpty)
          _emptyPanel('Chưa có dữ liệu trường học.')
        else
          _panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _panelTitle('Quy mô tài khoản theo trường'),
                const SizedBox(height: 8),
                for (final school in sortedSchools.take(6))
                  _schoolRow(school, maxStudents),
              ],
            ),
          ),
      ],
    );
  }

  Widget _schoolRow(_SchoolStat data, int maxStudents) {
    final ratio = maxStudents == 0 ? 0.0 : data.students / maxStudents;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  data.school.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '${_formatNumber(data.students)} HS',
                style: const TextStyle(
                  color: _navy,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: ratio.toDouble(),
              minHeight: 5,
              backgroundColor: const Color(0xFFE9EFF5),
              color: _blue,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '${_formatNumber(data.teachers)} giáo viên • ${_formatNumber(data.accounts)} tài khoản'
            '${_trendRangeDays == 0 ? '' : '\n$_trendSubtitle: +${_formatNumber(data.newStudents)} HS • +${_formatNumber(data.newTeachers)} GV'}',
            style: const TextStyle(color: _muted, fontSize: 8, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildAccounts() {
    final isAllTime = _trendRangeDays == 0;
    final roles = _groupCounts<AccountModel>(
      _accounts,
      (account) => _accountRole(account),
    );

    return Column(
      children: [
        _metricGrid([
          _MetricData(
            _formatNumber(_totalAccountCount),
            'Tổng tài khoản',
            const Color(0xFFFFF3CF),
          ),
          _MetricData(
            _formatNumber(_activeAccountCount),
            'Đang hoạt động',
            const Color(0xFFDDF2E2),
          ),
          _MetricData(
            _formatNumber(_lockedAccountCount),
            'Đã khóa',
            const Color(0xFFFCE1DE),
          ),
          if (!isAllTime)
            _MetricData(
              _formatNumber(_accountsInRange.length),
              'Tài khoản mới trong kỳ',
              const Color(0xFFDFF2F5),
            ),
        ]),
        const SizedBox(height: 9),
        _donutPanel(
          title: 'Tài khoản theo vai trò • toàn hệ thống',
          segments: roles,
        ),
        const SizedBox(height: 9),
        _columnChartPanel(
          title: 'Tài khoản mới theo thời gian',
          subtitle: _trendSubtitle,
          points: _accountCreationTrend,
        ),
        const SizedBox(height: 9),
        _donutPanel(
          title: 'Trạng thái tài khoản • toàn hệ thống',
          segments: [
            _ChartSegment(
              'Đang hoạt động',
              _activeAccountCount,
              const Color(0xFF20A67A),
            ),
            _ChartSegment(
              'Đã khóa',
              _lockedAccountCount,
              const Color(0xFFE56B63),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContent() {
    final questionTypes = _groupCounts<AdminQuestion>(
      _questions,
      (question) => question.questionType,
    );
    final difficulties = _groupCounts<AdminQuestion>(
      _questions,
      (question) =>
          question.difficulty.isEmpty ? 'Chưa phân loại' : question.difficulty,
    );
    final exams = _examsInRange;
    final materials = _materialsInRange;
    final examTypes = _groupCounts<AdminExam>(
      exams,
      (exam) => _examTypeLabel(exam.examType),
    );

    return Column(
      children: [
        _metricGrid([
          _MetricData(
            _formatNumber(_questions.length),
            'Câu hỏi trong kho',
            const Color(0xFFDFF2F5),
          ),
          _MetricData(
            _formatNumber(
              _subjects.fold<int>(
                0,
                (total, subject) => total + subject.topicCount,
              ),
            ),
            'Chuyên đề',
            const Color(0xFFF3E5F5),
          ),
          _MetricData(
            _formatNumber(exams.length),
            _trendRangeDays == 0 ? 'Tổng đề thi' : 'Đề thi mới',
            const Color(0xFFFFF3CF),
          ),
          _MetricData(
            _formatNumber(materials.length),
            _trendRangeDays == 0 ? 'Tổng tài liệu' : 'Tài liệu cập nhật',
            const Color(0xFFDDF2E2),
          ),
        ]),
        const SizedBox(height: 9),
        _barChartPanel(
          title: 'Câu hỏi theo môn • kho hiện tại',
          items: _questionCountsBySubject.take(6).toList(),
        ),
        const SizedBox(height: 9),
        _donutPanel(title: 'Câu hỏi theo loại', segments: questionTypes),
        const SizedBox(height: 9),
        _donutPanel(title: 'Câu hỏi theo độ khó', segments: difficulties),
        const SizedBox(height: 9),
        _donutPanel(title: 'Đề thi theo loại', segments: examTypes),
      ],
    );
  }

  Widget _buildStudy(AdminStatisticsModel summary) {
    final newStudents = _trendRangeDays == 0
        ? _studentAccountCount
        : _studentsInRange.length;
    final examsBySubject = _examCountsBySubject;
    return Column(
      children: [
        _metricGrid([
          _MetricData(
            _formatNumber(summary.totalAttempts),
            'Lượt làm bài',
            const Color(0xFFF3E5F5),
          ),
          _MetricData(
            _formatNumber(newStudents),
            _trendRangeDays == 0 ? 'Tổng học sinh' : 'Học sinh mới',
            const Color(0xFFDFF2F5),
          ),
        ]),
        const SizedBox(height: 9),
        _barChartPanel(
          title: _trendRangeDays == 0
              ? 'Đề thi theo môn • toàn thời gian'
              : 'Đề thi mới theo môn',
          items: examsBySubject.take(6).toList(),
        ),
        const SizedBox(height: 9),
        _emptyPanel(
          'Lượt làm bài hiện là số tích lũy toàn thời gian. Bộ lọc thời gian áp dụng cho học sinh mới và đề thi được tạo; API chưa trả điểm/lượt làm theo ngày hoặc môn.',
          icon: Icons.insights_outlined,
        ),
      ],
    );
  }

  Widget _buildSystem(AdminStatisticsModel summary) {
    final active = _activeAccountCount;
    final locked = _lockedAccountCount;
    final activity = _activitiesInRange
      ..sort(
        (a, b) => (b.time ?? DateTime(0)).compareTo(a.time ?? DateTime(0)),
      );
    final newAccounts = _trendRangeDays == 0
        ? _totalAccountCount
        : _accountsInRange.length;

    return Column(
      children: [
        _panel(
          child: Row(
            children: [
              SizedBox(
                width: 56,
                height: 56,
                child: CustomPaint(
                  painter: _RingPainter(
                    _percentage(active, _totalAccountCount),
                  ),
                  child: Center(
                    child: Text(
                      '${_percentage(active, _totalAccountCount)}%',
                      style: const TextStyle(
                        color: _navy,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Trạng thái tài khoản',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${_formatNumber(active)} đang hoạt động • ${_formatNumber(locked)} đã khóa',
                      style: const TextStyle(color: _muted, fontSize: 9),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 9),
        _metricGrid([
          _MetricData(
            _formatNumber(newAccounts),
            _trendRangeDays == 0 ? 'Tổng tài khoản' : 'Tài khoản mới',
            const Color(0xFFFFF3CF),
          ),
          _MetricData(
            _formatNumber(activity.length),
            'Hoạt động trong kỳ',
            const Color(0xFFDFF2F5),
          ),
          _MetricData(
            _formatNumber(summary.totalAttempts),
            'Lượt làm • lũy kế',
            const Color(0xFFF3E5F5),
          ),
        ]),
        const SizedBox(height: 9),
        _panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _panelTitle('Hoạt động tài khoản quản trị gần đây'),
              const SizedBox(height: 6),
              if (_activityError != null)
                Text(
                  'Không thể tải nhật ký: $_activityError',
                  style: const TextStyle(color: Colors.redAccent, fontSize: 10),
                )
              else if (activity.isEmpty)
                const Text(
                  'Chưa có hoạt động quản trị.',
                  style: TextStyle(color: _muted, fontSize: 10),
                )
              else ...[
                Text(
                  'Hiển thị ${activity.length < 5 ? activity.length : 5} hoạt động mới nhất trong ${_formatNumber(activity.length)} hoạt động của kỳ.',
                  style: const TextStyle(color: _muted, fontSize: 8),
                ),
                const SizedBox(height: 4),
                for (final item in activity.take(5)) _activityRow(item),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _activityRow(AdminActivity activity) {
    final time = activity.time;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.circle, color: _blue, size: 7),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.action.isEmpty
                      ? 'Cập nhật dữ liệu'
                      : activity.action,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  activity.table,
                  style: const TextStyle(color: _muted, fontSize: 8),
                ),
              ],
            ),
          ),
          if (time != null)
            Text(
              _formatDateTime(time),
              style: const TextStyle(color: _muted, fontSize: 8),
            ),
        ],
      ),
    );
  }

  List<_ChartSegment> _groupCounts<T>(
    List<T> values,
    String Function(T) labelOf,
  ) {
    final counts = <String, int>{};
    for (final value in values) {
      final label = labelOf(value).trim();
      final key = label.isEmpty ? 'Chưa phân loại' : label;
      counts.update(key, (count) => count + 1, ifAbsent: () => 1);
    }

    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    const colors = [
      Color(0xFF168EF2),
      Color(0xFF20A67A),
      Color(0xFFF2B544),
      Color(0xFF9B59B6),
      Color(0xFFE56B63),
      Color(0xFF13A7A0),
    ];
    return [
      for (var index = 0; index < sorted.length; index++)
        _ChartSegment(
          sorted[index].key,
          sorted[index].value,
          colors[index % colors.length],
        ),
    ];
  }

  List<_BarItem> get _questionCountsBySubject {
    final counts = <String, int>{};
    for (final question in _questions) {
      final subject = question.subjectName.trim().isNotEmpty
          ? question.subjectName.trim()
          : question.subjectId.trim().isNotEmpty
          ? question.subjectId.trim()
          : 'Chưa phân môn';
      counts.update(subject, (count) => count + 1, ifAbsent: () => 1);
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.map((entry) => _BarItem(entry.key, entry.value)).toList();
  }

  List<_BarItem> get _examCountsBySubject {
    final namesById = {
      for (final subject in _subjects) subject.id: subject.name,
    };
    final counts = <String, int>{};
    for (final exam in _examsInRange) {
      final subjectId = exam.subjectId ?? '';
      final subjectName = namesById[subjectId];
      final label = subjectName?.isNotEmpty == true
          ? subjectName!
          : subjectId.isEmpty
          ? 'Chưa phân môn'
          : subjectId;
      counts.update(label, (count) => count + 1, ifAbsent: () => 1);
    }

    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.map((entry) => _BarItem(entry.key, entry.value)).toList();
  }

  String get _trendSubtitle => _trendRangeDays == 0
      ? 'Trong 7 tháng gần nhất'
      : 'Trong $_trendRangeDays ngày gần nhất';

  List<_ChartPoint> get _accountCreationTrend {
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    final counts = List<int>.filled(7, 0);

    if (_trendRangeDays == 0) {
      final firstMonth = DateTime(today.year, today.month - 6, 1);
      for (final account in _accounts) {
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
        for (var index = 0; index < counts.length; index++)
          _ChartPoint(
            DateTime(
              firstMonth.year,
              firstMonth.month + index,
            ).month.toString().padLeft(2, '0'),
            counts[index],
          ),
      ];
    }

    final start = todayStart.subtract(Duration(days: _trendRangeDays - 1));
    for (final account in _accounts) {
      final created = account.createdDate?.toLocal();
      if (created == null) continue;
      final createdDay = DateTime(created.year, created.month, created.day);
      final daysAgo = createdDay.difference(start).inDays;
      if (daysAgo < 0 || daysAgo >= _trendRangeDays) continue;
      final index = _trendRangeDays == 7
          ? daysAgo
          : (daysAgo * counts.length / _trendRangeDays).floor();
      counts[index]++;
    }

    return [
      for (var index = 0; index < counts.length; index++)
        _ChartPoint(
          _trendRangeDays == 7
              ? _weekdays[start.add(Duration(days: index)).weekday - 1]
              : '${(index * _trendRangeDays + 6) ~/ 7 + 1}-'
                    '${((index + 1) * _trendRangeDays + 6) ~/ 7}',
          counts[index],
        ),
    ];
  }

  String _accountRole(AccountModel account) {
    switch (account.roleId.toUpperCase()) {
      case 'R01':
        return account.schoolId == null ? 'Thí sinh tự do' : 'Học sinh';
      case 'R02':
        return 'Giáo viên';
      case 'R03':
        return 'Trưởng bộ môn';
      case 'R04':
        return 'Quản trị viên';
      default:
        return account.roleName.isEmpty ? 'Khác' : account.roleName;
    }
  }

  String _examTypeLabel(String type) {
    switch (type.toUpperCase()) {
      case 'EXAM':
      case 'DATASET':
        return 'Đề thi';
      case 'PRACTICE':
      case 'REVIEW':
        return 'Đề ôn';
      default:
        return type.isEmpty ? 'Khác' : type;
    }
  }

  int _percentage(int part, int total) =>
      total == 0 ? 0 : (part * 100 / total).round();

  String _formatDateTime(DateTime date) {
    final local = date.toLocal();
    return '${local.day.toString().padLeft(2, '0')}/'
        '${local.month.toString().padLeft(2, '0')} '
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }

  Widget _metricGrid(List<_MetricData> metrics) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - 8) / 2;
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: metrics
              .map(
                (metric) =>
                    SizedBox(width: cardWidth, child: _metricCard(metric)),
              )
              .toList(),
        );
      },
    );
  }

  Widget _dateFilterLabel(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD8DEE8)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.calendar_today_outlined, size: 11, color: _navy),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(color: _navy, fontSize: 9)),
          const SizedBox(width: 3),
          const Icon(Icons.expand_more, size: 12, color: _navy),
        ],
      ),
    );
  }

  Widget _metricCard(_MetricData metric) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: metric.color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            metric.value,
            style: const TextStyle(
              color: _navy,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            metric.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Color(0xFF536273), fontSize: 9),
          ),
        ],
      ),
    );
  }

  Widget _barChartPanel({
    required String title,
    required List<_BarItem> items,
  }) {
    final maxValue = items.fold<int>(
      0,
      (maximum, item) => math.max(maximum, item.value),
    );
    return _panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _panelTitle(title),
          const SizedBox(height: 7),
          if (items.isEmpty)
            const Text(
              'Chưa có dữ liệu để phân tích.',
              style: TextStyle(color: _muted, fontSize: 10),
            )
          else
            for (final item in items)
              _horizontalBar(item.label, item.value, maxValue),
        ],
      ),
    );
  }

  Widget _horizontalBar(String label, int value, int maxValue) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: _navy, fontSize: 9),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: maxValue == 0 ? 0 : value / maxValue,
                minHeight: 7,
                backgroundColor: const Color(0xFFE6EDF5),
                color: _blue,
              ),
            ),
          ),
          const SizedBox(width: 7),
          SizedBox(
            width: 35,
            child: Text(
              _formatNumber(value),
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: _navy,
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _donutPanel({
    required String title,
    required List<_ChartSegment> segments,
  }) {
    final total = segments.fold<int>(0, (sum, segment) => sum + segment.value);
    final visibleSegments = segments
        .where((segment) => segment.value > 0)
        .toList();
    return _panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _panelTitle(title),
          const SizedBox(height: 8),
          if (total == 0)
            const Text(
              'Chưa có dữ liệu để phân tích.',
              style: TextStyle(color: _muted, fontSize: 10),
            )
          else
            Row(
              children: [
                SizedBox(
                  width: 96,
                  height: 96,
                  child: CustomPaint(
                    painter: _DonutPainter(visibleSegments, total),
                    child: Center(
                      child: Text(
                        _formatNumber(total),
                        style: const TextStyle(
                          color: _navy,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      for (final segment in segments)
                        _legendRow(segment, total),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _legendRow(_ChartSegment segment, int total) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: segment.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              segment.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: _navy, fontSize: 9),
            ),
          ),
          Text(
            _formatNumber(segment.value),
            style: const TextStyle(
              color: _navy,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '${_percentage(segment.value, total)}%',
            style: const TextStyle(color: _muted, fontSize: 8),
          ),
        ],
      ),
    );
  }

  Widget _lineChartPanel({
    required String title,
    required String subtitle,
    required List<_ChartPoint> points,
  }) {
    return _panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _panelTitle(title),
          Text(subtitle, style: const TextStyle(color: _muted, fontSize: 8)),
          const SizedBox(height: 6),
          SizedBox(
            height: 94,
            child: CustomPaint(
              painter: _LineChartPainter(
                points.map((point) => point.value).toList(),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final point in points)
                Text(
                  point.label,
                  style: const TextStyle(color: _muted, fontSize: 8),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _columnChartPanel({
    required String title,
    required String subtitle,
    required List<_ChartPoint> points,
  }) {
    final maxValue = points.fold<int>(
      0,
      (maximum, point) => math.max(maximum, point.value),
    );
    return _panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _panelTitle(title),
          Text(subtitle, style: const TextStyle(color: _muted, fontSize: 8)),
          const SizedBox(height: 12),
          SizedBox(
            height: 88,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final point in points)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${point.value}',
                            style: const TextStyle(
                              color: _navy,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: FractionallySizedBox(
                                heightFactor: maxValue == 0
                                    ? 0
                                    : point.value / maxValue,
                                child: Container(
                                  width: 14,
                                  decoration: BoxDecoration(
                                    color: _blue,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            point.label,
                            style: const TextStyle(color: _muted, fontSize: 7),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyPanel(String message, {IconData icon = Icons.info_outline}) {
    return _panel(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _blue, size: 17),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFF536273),
                fontSize: 10,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _panelTitle(String title) => Text(
    title,
    style: const TextStyle(
      color: _navy,
      fontSize: 11,
      fontWeight: FontWeight.bold,
    ),
  );

  Widget _panel({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFFE8EBEF)),
      ),
      child: child,
    );
  }
}

class _ActivityResult {
  const _ActivityResult(this.activities, this.error);

  final List<AdminActivity> activities;
  final String? error;
}

class _MetricData {
  const _MetricData(this.value, this.label, this.color);

  final String value;
  final String label;
  final Color color;
}

class _SchoolStat {
  const _SchoolStat(
    this.school,
    this.students,
    this.teachers,
    this.accounts,
    this.newStudents,
    this.newTeachers,
  );

  final SchoolRecord school;
  final int students;
  final int teachers;
  final int accounts;
  final int newStudents;
  final int newTeachers;
}

class _BarItem {
  const _BarItem(this.label, this.value);

  final String label;
  final int value;
}

class _ChartPoint {
  const _ChartPoint(this.label, this.value);

  final String label;
  final int value;
}

class _ChartSegment {
  const _ChartSegment(this.label, this.value, this.color);

  final String label;
  final int value;
  final Color color;
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter(this.segments, this.total);

  final List<_ChartSegment> segments;
  final int total;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;

    var startAngle = -math.pi / 2;
    for (final segment in segments) {
      final sweepAngle = 2 * math.pi * segment.value / total;
      paint.color = segment.color;
      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.total != total || oldDelegate.segments != segments;
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.percent);

  final int percent;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 5.0;
    final rect = Offset.zero & size;
    final background = Paint()
      ..color = const Color(0xFFE6EDF2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final foreground = Paint()
      ..color = const Color(0xFF20A67A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect.deflate(stroke / 2), 0, 2 * math.pi, false, background);
    canvas.drawArc(
      rect.deflate(stroke / 2),
      -math.pi / 2,
      2 * math.pi * percent / 100,
      false,
      foreground,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.percent != percent;
}

class _LineChartPainter extends CustomPainter {
  const _LineChartPainter(this.values);

  final List<int> values;

  @override
  void paint(Canvas canvas, Size size) {
    const left = 5.0;
    const right = 5.0;
    const top = 8.0;
    const bottom = 8.0;
    final chartWidth = size.width - left - right;
    final chartHeight = size.height - top - bottom;
    final maxValue = values.fold<int>(
      0,
      (maximum, value) => math.max(maximum, value),
    );

    final gridPaint = Paint()
      ..color = const Color(0xFFE8EDF2)
      ..strokeWidth = 1;
    for (var row = 0; row < 3; row++) {
      final y = top + chartHeight * row / 2;
      canvas.drawLine(
        Offset(left, y),
        Offset(size.width - right, y),
        gridPaint,
      );
    }

    if (values.isEmpty) return;
    final points = <Offset>[];
    for (var index = 0; index < values.length; index++) {
      final x = values.length == 1
          ? left + chartWidth / 2
          : left + chartWidth * index / (values.length - 1);
      final normalized = maxValue == 0 ? 0.0 : values[index] / maxValue;
      final y = top + chartHeight * (1 - normalized);
      points.add(Offset(x, y));
    }

    final line = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      line.lineTo(point.dx, point.dy);
    }
    canvas.drawPath(
      line,
      Paint()
        ..color = _blue
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    for (final point in points) {
      canvas.drawCircle(point, 3, Paint()..color = _blue);
      canvas.drawCircle(point, 1.3, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) =>
      oldDelegate.values != values;
}
