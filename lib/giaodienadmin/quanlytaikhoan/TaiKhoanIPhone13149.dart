import 'package:flutter/material.dart';

import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardMenuMoRong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131415.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131422.dart';

import 'package:ungdungonthi/models/admin/account_model.dart';
import 'package:ungdungonthi/services/admin_account_service.dart';

const Color _blue = Color(0xFF144497);
const Color _navy = Color(0xFF072C56);
const Color _background = Color(0xFFF6F4F0);

class TaiKhoanIPhone13149 extends StatefulWidget {
  const TaiKhoanIPhone13149({super.key});

  @override
  State<TaiKhoanIPhone13149> createState() => _TaiKhoanIPhone13149State();
}

class _TaiKhoanIPhone13149State extends State<TaiKhoanIPhone13149> {
  final TextEditingController _searchController = TextEditingController();

  List<AccountModel> _accounts = [];

  bool _isLoading = true;
  String? _errorMessage;

  int _selectedTab = 0;
  String _keyword = '';

  final List<String> _tabs = [
    'Tất cả',
    'Giáo viên',
    'Học sinh',
    'Thí sinh tự do',
    'Quản trị viên',
  ];

  @override
  void initState() {
    super.initState();
    _loadAccounts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Lấy toàn bộ tài khoản từ API
  Future<void> _loadAccounts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final data = await AdminAccountService.getAccounts();

      if (!mounted) return;

      setState(() {
        _accounts = data;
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

  // Lọc tài khoản theo tab
  List<AccountModel> get _filteredAccounts {
    List<AccountModel> result = _accounts;

    switch (_selectedTab) {
      case 1:
        result = result
    .where((a) => a.roleId == 'R02' || a.roleId == 'R03')
    .toList();
        break;

      case 2:
        result = result
            .where((a) => a.roleId == 'R01' && a.schoolId != null)
            .toList();
        break;

      case 3:
        result = result
            .where((a) => a.roleId == 'R01' && a.schoolId == null)
            .toList();
        break;

      case 4:
        result = result.where((a) => a.roleId == 'R04').toList();
        break;
    }

    // Tìm theo tên, email, trường và chức vụ
    if (_keyword.trim().isNotEmpty) {
      final keyword = _keyword.trim().toLowerCase();

      result = result.where((a) {
        return a.fullName.toLowerCase().contains(keyword) ||
            a.email.toLowerCase().contains(keyword) ||
            (a.schoolName ?? '').toLowerCase().contains(keyword) ||
            a.roleName.toLowerCase().contains(keyword);
      }).toList();
    }

    return result;
  }

  // Nhãn hiển thị trên thẻ
  String _getRoleLabel(AccountModel account) {
    if (account.roleId == 'R01') {
      return account.schoolId == null ? 'TSTD' : 'HS';
    }

    if (account.roleId == 'R02') return 'GV';
    if (account.roleId == 'R03') return 'TBM';
    if (account.roleId == 'R04') return 'QTV';
    return account.roleName;
  }

  // Dòng mô tả bên dưới tên
  String _getSubtitle(AccountModel account) {
    if (account.roleId == 'R01' && account.schoolId == null) {
      return 'Thí sinh tự do';
    }

    if (account.schoolName != null && account.schoolName!.isNotEmpty) {
      return account.schoolName!;
    }

    return account.roleName;
  }

  // Màu nền thẻ theo nhóm tài khoản
  Color _getCardColor(AccountModel account) {
    if (account.roleId == 'R02') {
      return const Color(0xFFF8EDED);
    }

    if (account.roleId == 'R01' && account.schoolId != null) {
      return const Color(0xFFDAF2F0);
    }

    if (account.roleId == 'R01') {
      return const Color(0xFFF8F5ED);
    }

    return const Color(0xFFF1F2D3);
  }

  void _selectTab(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  void _openAccountDetail(AccountModel account) async {
  final result = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => TaiKhoanIPhone131422(
        account: account,
      ),
    ),
  );

  if (result == true && mounted) {
    _loadAccounts();
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: RefreshIndicator(
                onRefresh: _loadAccounts,
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 20),
                  children: [
                    _buildTabs(),
                    _buildSearchBox(),
                    _buildAccountList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: _blue,
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TaiKhoanIPhone131415()),
          );

          if (result == true && mounted) {
            _loadAccounts();
          }
        },
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 25, 20, 18),
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DashboardMenuMoRong(),
                ),
              );
            },
            child: const Padding(
              padding: EdgeInsets.only(right: 15),
              child: Icon(Icons.arrow_back_ios_new, color: _navy, size: 23),
            ),
          ),

          const Expanded(
            child: Text(
              'Quản lý tài khoản',
              style: TextStyle(
                color: _navy,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          IconButton(
            tooltip: 'Tải lại',
            onPressed: _loadAccounts,
            icon: const Icon(Icons.refresh, color: _navy),
          ),
        ],
      ),
    );
  }

  // Các tab phân loại tài khoản
  Widget _buildTabs() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 5, 15, 12),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: List.generate(_tabs.length, (index) {
          final isSelected = _selectedTab == index;

          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => _selectTab(index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF0D99FF) : Colors.white,
                border: Border.all(
                  color: isSelected ? const Color(0xFF0D99FF) : Colors.black,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                _tabs[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : _navy,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // Ô tìm kiếm
  Widget _buildSearchBox() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 15),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black26),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey, size: 22),

          const SizedBox(width: 10),

          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _keyword = value;
                });
              },
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              decoration: const InputDecoration(
                hintText: 'Tìm theo tên, trường, chức vụ...',
                hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),

          if (_keyword.isNotEmpty)
            IconButton(
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _keyword = '';
                });
              },
              icon: const Icon(Icons.close, size: 18, color: Colors.grey),
            ),
        ],
      ),
    );
  }

  // Danh sách tài khoản
  Widget _buildAccountList() {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.only(top: 70),
        child: Center(child: CircularProgressIndicator(color: _blue)),
      );
    }

    if (_errorMessage != null) {
      return Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 40),
            const SizedBox(height: 10),
            Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loadAccounts,
              child: const Text('Thử lại'),
            ),
          ],
        ),
      );
    }

    final accounts = _filteredAccounts;

    if (accounts.isEmpty) {
      return const Padding(
        padding: EdgeInsets.only(top: 65),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.people_outline, color: Colors.grey, size: 50),
              SizedBox(height: 10),
              Text(
                'Không tìm thấy tài khoản',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '${accounts.length} tài khoản',
              style: const TextStyle(
                color: _navy,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        ...accounts.map(_buildAccountCard),
      ],
    );
  }

  // Một thẻ tài khoản
  Widget _buildAccountCard(AccountModel account) {
    return InkWell(
      onTap: () => _openAccountDetail(account),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: const EdgeInsets.fromLTRB(15, 0, 15, 8),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: _getCardColor(account),
          border: Border.all(color: Colors.black26),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            _buildAvatar(account),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.fullName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    _getSubtitle(account),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black87, fontSize: 12),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    account.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black54, fontSize: 11),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Container(
              constraints: const BoxConstraints(minWidth: 42),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF97A9EA),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                _getRoleLabel(account),
                style: const TextStyle(
                  color: Color(0xFF011D56),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(width: 5),

            const Icon(Icons.chevron_right, color: _navy, size: 22),
          ],
        ),
      ),
    );
  }

  // Avatar
  Widget _buildAvatar(AccountModel account) {
    if (account.avatar != null && account.avatar!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          account.avatar!,
          width: 45,
          height: 45,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _defaultAvatar(account);
          },
        ),
      );
    }

    return _defaultAvatar(account);
  }

  Widget _defaultAvatar(AccountModel account) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: const Color(0xFFDCE5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          account.fullName.isNotEmpty ? account.fullName[0].toUpperCase() : '?',
          style: const TextStyle(
            color: _navy,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
