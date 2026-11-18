import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu04ThemTaiLieu.dart';

class _PdfPreview extends StatefulWidget {
  const _PdfPreview({required this.bytes});

  final Uint8List bytes;

  @override
  State<_PdfPreview> createState() => _PdfPreviewState();
}

class _PdfPreviewState extends State<_PdfPreview> {
  late final PdfControllerPinch _controller;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _controller = PdfControllerPinch(
      document: PdfDocument.openData(widget.bytes),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final error = _loadError;
    if (error != null) {
      return Center(child: Text('Không đọc được PDF: $error'));
    }
    return PdfViewPinch(
      controller: _controller,
      onDocumentError: (error) {
        if (mounted) setState(() => _loadError = error);
      },
    );
  }
}

class TaiLieu05ChiTietTaiLieu extends StatefulWidget {
  const TaiLieu05ChiTietTaiLieu({super.key});

  @override
  State<TaiLieu05ChiTietTaiLieu> createState() =>
      _TaiLieu05ChiTietTaiLieuState();
}

class _TaiLieu05ChiTietTaiLieuState extends State<TaiLieu05ChiTietTaiLieu> {
  bool _working = false;
  Future<Uint8List>? _previewBytes;

  @override
  void initState() {
    super.initState();
    _previewBytes = _loadPreview(AdminContentDraft.material);
  }

  Future<Uint8List>? _loadPreview(AdminMaterial? material) {
    if (material == null ||
        !const {
          'pdf',
          'txt',
          'png',
          'jpg',
          'jpeg',
        }.contains(material.fileExtension)) {
      return null;
    }
    return AdminContentRepository.materialBytes(material);
  }

  Future<void> _edit() async {
    final materialId = AdminContentDraft.material?.id;
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const TaiLieu04ThemTaiLieu()),
    );
    if (saved != true || !mounted || materialId == null) return;
    try {
      final materials = await AdminContentRepository.materials();
      final updated = materials.where((item) => item.id == materialId);
      if (updated.isNotEmpty) {
        AdminContentDraft.material = updated.first;
        _previewBytes = _loadPreview(updated.first);
        setState(() {});
      }
    } catch (error) {
      if (mounted) showAdminError(context, error);
    }
  }

  Future<void> _delete(AdminMaterial material) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa tài liệu?'),
        content: Text('Bạn có chắc muốn xóa “${material.name}”?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    setState(() => _working = true);
    try {
      await AdminContentRepository.deleteMaterial(material.id);
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) showAdminError(context, error);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _openExternal(AdminMaterial material) async {
    try {
      final opened = await launchUrl(
        AdminContentRepository.materialUri(material.filePath),
        mode: LaunchMode.externalApplication,
      );
      if (!opened && mounted) {
        showAdminError(
          context,
          Exception('Không mở được tệp bằng ứng dụng khác.'),
        );
      }
    } catch (error) {
      if (mounted) showAdminError(context, error);
    }
  }

  Widget _previewArea(AdminMaterial material) {
    final extension = material.fileExtension;
    final supportsInlinePreview = const {
      'pdf',
      'txt',
      'png',
      'jpg',
      'jpeg',
    }.contains(extension);
    if (!supportsInlinePreview) {
      return Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Định dạng này cần ứng dụng hỗ trợ để đọc.',
                style: TextStyle(color: adminNavy),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _working ? null : () => _openExternal(material),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Mở bằng ứng dụng khác'),
              ),
            ],
          ),
        ),
      );
    }

    final previewBytes = _previewBytes;
    if (previewBytes == null) {
      return adminEmpty('Không tìm thấy tệp tài liệu.');
    }
    return FutureBuilder<Uint8List>(
      future: previewBytes,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const SizedBox(
            height: 280,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          final error = snapshot.error;
          final message = error is ApiException && error.statusCode == 404
              ? 'Không tìm thấy tệp trên máy chủ. Hãy tải tệp lên lại.'
              : 'Không tải được nội dung tài liệu: $error';
          return adminLoadError(
            message,
            () => setState(
              () => _previewBytes = _loadPreview(AdminContentDraft.material),
            ),
          );
        }
        final bytes = snapshot.data;
        if (bytes == null || bytes.isEmpty) {
          return adminEmpty('Tệp tài liệu không có nội dung.');
        }

        return switch (extension) {
          'pdf' => SizedBox(
            height: 620,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: _PdfPreview(bytes: bytes),
            ),
          ),
          'txt' => Container(
            constraints: const BoxConstraints(maxHeight: 480),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: SingleChildScrollView(
              child: SelectableText(
                utf8.decode(bytes, allowMalformed: true),
                style: const TextStyle(color: adminNavy, height: 1.5),
              ),
            ),
          ),
          _ => SizedBox(
            height: 480,
            child: InteractiveViewer(
              child: Image.memory(
                bytes,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Text('Không thể hiển thị ảnh trong tệp này.'),
                ),
              ),
            ),
          ),
        };
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final material = AdminContentDraft.material;
    if (material == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chi tiết tài liệu')),
        body: adminEmpty('Không tìm thấy tài liệu đã chọn.'),
      );
    }
    return Scaffold(
      backgroundColor: adminBackground,
      appBar: AppBar(
        backgroundColor: adminBackground,
        title: const Text('Chi tiết tài liệu'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: const Color(0xFFD9F0F4),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Icon(
                  material.fileType == 'PDF'
                      ? Icons.picture_as_pdf_outlined
                      : material.fileType == 'Video'
                      ? Icons.play_circle_outline
                      : Icons.description_outlined,
                  size: 48,
                  color: adminNavy,
                ),
                const SizedBox(height: 8),
                Text(
                  material.fileType,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: adminNavy),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            material.name,
            style: const TextStyle(
              color: adminNavy,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Nội dung tài liệu',
            style: TextStyle(
              color: adminNavy,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _previewArea(material),
          const SizedBox(height: 12),
          _row('Mô tả', material.description),
          _row('Định dạng', material.fileType),
          _row(
            'Tệp',
            Uri.decodeComponent(
              material.filePath.replaceAll('\\', '/').split('/').last,
            ),
          ),
          _row(
            'Phạm vi',
            material.scopeType == 'SCHOOL' ? 'Theo trường' : 'Dùng chung',
          ),
          if (material.scopeType == 'SCHOOL')
            _row('Trường', material.schoolName),
          _row('Cập nhật', formatAdminDate(material.updatedDate)),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _working ? null : _edit,
            style: FilledButton.styleFrom(backgroundColor: adminBlue),
            child: const Text('Chỉnh sửa'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _working ? null : () => _delete(material),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Xóa tài liệu'),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 105,
          child: Text(label, style: const TextStyle(color: Colors.black54)),
        ),
        Expanded(child: Text(value.isEmpty ? '—' : value)),
      ],
    ),
  );
}
