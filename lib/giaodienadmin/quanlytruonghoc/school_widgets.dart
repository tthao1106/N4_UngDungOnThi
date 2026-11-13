import 'package:flutter/material.dart';
import 'school_data.dart';

const schoolPageBackground = Color(0xFFF6F4F0);
const schoolPrimaryColor = Color(0xFF072C56);

class SchoolPageHeader extends StatelessWidget {
  const SchoolPageHeader({
    required this.title,
    this.titleFontSize = 20,
    super.key,
  });

  final String title;
  final double titleFontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 18),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back, color: schoolPrimaryColor),
          ),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: schoolPrimaryColor,
                fontWeight: FontWeight.bold,
                fontSize: titleFontSize,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SchoolCard extends StatelessWidget {
  const SchoolCard({required this.school, required this.onTap, super.key});

  final SchoolRecord school;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isActive = school.isActive;
    final background = isActive
        ? const Color(0xFFDFF0DC)
        : const Color(0xFFF8EDED);
    final badgeBackground = isActive
        ? const Color(0xFFD4E8D1)
        : const Color(0xFFF8D7D3);
    final badgeColor = isActive
        ? const Color(0xFF168763)
        : const Color(0xFFC0392B);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 1),
          borderRadius: BorderRadius.circular(10),
          color: background,
        ),
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.school, color: schoolPrimaryColor),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    school.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${school.address} • ${school.teacherCount} GV • '
                    '${school.studentCount} HS',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: badgeBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                school.statusLabel,
                style: TextStyle(
                  color: badgeColor,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SchoolAccountCard extends StatelessWidget {
  const SchoolAccountCard({required this.account, super.key});

  final SchoolAccount account;

  @override
  Widget build(BuildContext context) {
    final initials = account.fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .map((part) => part[0])
        .take(2)
        .join()
        .toUpperCase();

    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFDFF0DC),
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            foregroundColor: schoolPrimaryColor,
            child: Text(initials.isEmpty ? '?' : initials),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account.fullName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  [
                    account.roleLabel,
                    if (account.subjectName.isNotEmpty) account.subjectName,
                    if (account.email.isNotEmpty) account.email,
                  ].join(' • '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Chip(
            label: Text(account.badge),
            backgroundColor: const Color(0xFF97A9EA),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}

class SchoolLoadMessage extends StatelessWidget {
  const SchoolLoadMessage({
    required this.loading,
    required this.error,
    required this.empty,
    this.onRetry,
    super.key,
  });

  final bool loading;
  final String? error;
  final String empty;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Padding(
        padding: EdgeInsets.all(40),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (error != null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(error!, textAlign: TextAlign.center),
            if (onRetry != null)
              TextButton(onPressed: onRetry, child: const Text('Thử lại')),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Center(child: Text(empty, textAlign: TextAlign.center)),
    );
  }
}
