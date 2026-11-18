import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT04XacNhanGui.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_draft.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_widgets.dart';

class ThongBaoHT03ChonTruongNhan extends StatefulWidget {
  const ThongBaoHT03ChonTruongNhan({super.key});
  @override
  ThongBaoHT03ChonTruongNhanState createState() =>
      ThongBaoHT03ChonTruongNhanState();
}

class ThongBaoHT03ChonTruongNhanState
    extends State<ThongBaoHT03ChonTruongNhan> {
  List<Map<String, dynamic>> _schools = [];
  bool _loading = true;
  String? _error;
  Set<String>? _selectedIds = ThongBaoDraft.schoolIds?.toSet();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _loadSchools();
  }

  // GET /api/Admin/schools (chỉ lấy trường đang hoạt động)
  Future<void> _loadSchools() async {
    if (!_loading || _error != null) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final data = await ApiService.get('/api/Admin/schools') as List;
      if (!mounted) return;
      setState(() {
        _schools = data
            .cast<Map<String, dynamic>>()
            .where((e) => e['status'] == 1)
            .toList();
        final availableIds = _schools
            .map((school) => '${school['schoolId']}')
            .toSet();
        _selectedIds?.removeWhere((id) => !availableIds.contains(id));
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  int get _scopeCount => _selectedIds == null
      ? _schools.length
      : _selectedIds!.length;

  void _toggleSchool(String schoolId) {
    setState(() {
      final selected = _selectedIds == null
          ? _schools.map((school) => '${school['schoolId']}').toSet()
          : {..._selectedIds!};
      if (!selected.add(schoolId)) {
        selected.remove(schoolId);
      }
      _selectedIds = selected.length == _schools.length ? null : selected;
    });
  }

  void _confirm() {
    if (_loading || _error != null || _schools.isEmpty) return;
    if (_selectedIds != null && _selectedIds!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng chọn ít nhất một trường hoặc chọn tất cả.'),
        ),
      );
      return;
    }
    final selectedSchools = _selectedIds == null
        ? _schools
        : _schools
              .where((school) =>
                  _selectedIds!.contains('${school['schoolId']}'))
              .toList();
    if (_selectedIds != null && selectedSchools.length != _selectedIds!.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Có trường đã chọn không còn hoạt động.')),
      );
      return;
    }

    ThongBaoDraft.schoolIds = _selectedIds?.toList();
    ThongBaoDraft.schoolName = _selectedIds == null
        ? 'Tất cả trường'
        : selectedSchools.length == 1
        ? '${selectedSchools.first['schoolName']}'
        : '${selectedSchools.length} trường';
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ThongBaoHT04XacNhanGui()),
    );
  }

  Widget _tick(bool on, {double left = 15}) {
    return Container(
      margin: EdgeInsets.only(left: left, right: 10),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        border: Border.all(color: kBlue, width: 1.5),
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
      ),
      child: on
          ? const Icon(Icons.check, color: kBlue, size: 18)
          : null,
    );
  }

  Widget _schoolRow(Map<String, dynamic> s) {
    final id = '${s['schoolId']}';
    final address = (s['address'] ?? '').toString();
    final label = address.isEmpty
        ? '${s['schoolName']}'
        : '${s['schoolName']} • $address';
    return InkWell(
      onTap: () => _toggleSchool(id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.only(top: 15, bottom: 15, right: 8),
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 1),
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Row(
          children: [
            _tick(_selectedIds == null || _selectedIds!.contains(id)),
            Expanded(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.black, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shown = _schools
        .where(
          (s) => '${s['schoolName']}'.toLowerCase().contains(
            _query.trim().toLowerCase(),
          ),
        )
        .toList();
    return ThongBaoPage(
      title: 'Chọn trường nhận thông báo',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ô tìm kiếm trường
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1),
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 15, right: 8),
                    child: Text('🔍', style: TextStyle(fontSize: 14)),
                  ),
                  Expanded(
                    child: TextField(
                      onChanged: (v) => setState(() => _query = v),
                      style: const TextStyle(color: Colors.black, fontSize: 14),
                      decoration: const InputDecoration(
                        hintText: 'Tìm kiếm trường...',
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 13),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Chọn tất cả
            InkWell(
              onTap: () => setState(() => _selectedIds = null),
              child: Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 16),
                child: Row(
                  children: [
                    _tick(_selectedIds == null, left: 0),
                    Text(
                      'Chọn tất cả (${_schools.length} trường)',
                      style: const TextStyle(
                        color: kNavy,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_loading) const Center(child: CircularProgressIndicator()),
            if (_error != null) ...[
              Text('Không tải được danh sách trường: $_error'),
              TextButton(
                onPressed: _loadSchools,
                child: const Text('Thử tải lại'),
              ),
            ],
            if (!_loading && _error == null && _schools.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text('Chưa có trường học đang hoạt động.'),
              ),
            ...shown.map(_schoolRow),
            if (!_loading &&
                _error == null &&
                _schools.isNotEmpty &&
                shown.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text('Không tìm thấy trường phù hợp.'),
              ),
            const SizedBox(height: 4),
            ThongBaoButton(
                text: _scopeCount == 0
                    ? 'Chọn trường nhận thông báo'
                    : 'Xác nhận ($_scopeCount trường)',
                onTap: _loading ||
                        _error != null ||
                        _schools.isEmpty ||
                        (_selectedIds != null && _selectedIds!.isEmpty)
                  ? null
                  : _confirm,
            ),
          ],
        ),
      ),
    );
  }
}
