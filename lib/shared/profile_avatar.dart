import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ungdungonthi/api/api_service.dart';

String? resolveProfileAvatarUrl(String? avatar) {
  final value = avatar?.trim() ?? '';
  if (value.isEmpty) return null;

  final uri = Uri.tryParse(value);
  if (uri != null && uri.hasScheme) return value;
  return ApiService.resolveUri(value).toString();
}

class ProfileAvatarPicker extends StatefulWidget {
  const ProfileAvatarPicker({
    required this.avatarUrl,
    required this.onUploaded,
    this.radius = 48,
    super.key,
  });

  final String? avatarUrl;
  final ValueChanged<String> onUploaded;
  final double radius;

  @override
  State<ProfileAvatarPicker> createState() => _ProfileAvatarPickerState();
}

class _ProfileAvatarPickerState extends State<ProfileAvatarPicker> {
  final ImagePicker _picker = ImagePicker();
  bool _uploading = false;

  Future<void> _pickImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Chọn từ thư viện ảnh'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Chụp ảnh bằng camera'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;

    setState(() => _uploading = true);
    try {
      final image = await _picker.pickImage(
        source: source,
        imageQuality: 82,
        maxWidth: 1024,
        maxHeight: 1024,
      );
      if (image == null) return;

      final response = await ApiService.uploadFile(
        '/api/Admin/profile/avatar',
        await image.readAsBytes(),
        image.name,
      );
      if (response is! Map) {
        throw const FormatException('API không trả về ảnh đại diện.');
      }

      final result = Map<String, dynamic>.from(response);
      final avatar = result['avatar'] ?? result['Avatar'];
      if (avatar is! String || avatar.trim().isEmpty) {
        throw const FormatException('API không trả về đường dẫn ảnh hợp lệ.');
      }

      widget.onUploaded(avatar);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã cập nhật ảnh đại diện.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Không thể cập nhật ảnh đại diện: '
              '${error.toString().replaceFirst('Exception: ', '')}',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = resolveProfileAvatarUrl(widget.avatarUrl);
    final diameter = widget.radius * 2;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              InkWell(
                onTap: _uploading ? null : _pickImage,
                customBorder: const CircleBorder(),
                child: SizedBox(
                  width: diameter,
                  height: diameter,
                  child: ClipOval(
                    child: imageUrl == null
                        ? _fallback()
                        : Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => _fallback(),
                          ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: const Color(0xFF17449E),
                  child: Icon(
                    _uploading
                        ? Icons.hourglass_top_rounded
                        : Icons.camera_alt_rounded,
                    color: Colors.white,
                    size: 17,
                  ),
                ),
              ),
            ],
          ),
          TextButton.icon(
            onPressed: _uploading ? null : _pickImage,
            icon: const Icon(Icons.add_a_photo_outlined),
            label: const Text('Thêm / đổi ảnh đại diện'),
          ),
        ],
      ),
    );
  }

  Widget _fallback() => ColoredBox(
    color: const Color(0xFFDCECFB),
    child: Icon(
      Icons.person_rounded,
      size: widget.radius,
      color: const Color(0xFF5B91B9),
    ),
  );
}
