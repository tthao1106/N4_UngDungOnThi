import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';

// Bộ widget dùng chung cho giao diện Giáo viên + Trưởng bộ môn.

const kBg = Color(0xFFABE2FF);
const kScaffold = Color(0xFFF8FAFC);
const kInk = Color(0xFF0F172A);
const kMuted = Color(0xFF64748B);
const kBlue = Color(0xFF2563EB);
const kBlueSoft = Color(0xFFDBEAFE);
const kBorder = Color(0xFFE2E8F0);
const kGreen = Color(0xFF16A34A);
const kAmber = Color(0xFFF59E0B);
const kRed = Color(0xFFDC2626);
const kGrey = Color(0xFF6B7280);

final ThemeData kLightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorSchemeSeed: kBlue,
  scaffoldBackgroundColor: kScaffold,
);

TextStyle tsTitle([double size = 18]) =>
    TextStyle(color: kInk, fontSize: size, fontFamily: 'Inter', fontWeight: FontWeight.w700);
TextStyle tsBody([double size = 13, FontWeight w = FontWeight.w600, Color c = kInk]) =>
    TextStyle(color: c, fontSize: size, fontFamily: 'Inter', fontWeight: w);
TextStyle tsMuted([double size = 12]) =>
    TextStyle(color: kMuted, fontSize: size, fontFamily: 'Inter', fontWeight: FontWeight.w400);

class ScreenShell extends StatelessWidget {
  final String title;
  final bool showBack;
  final List<Widget> actions;
  final Widget body;
  final Widget? bottom;
  final Widget? fab;
  final EdgeInsets? padding;
  const ScreenShell({
    super.key,
    required this.title,
    required this.body,
    this.showBack = false,
    this.actions = const [],
    this.bottom,
    this.fab,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: kLightTheme,
      child: Scaffold(
      backgroundColor: kScaffold,
      body: Column(children: [
        Container(
          color: Colors.white,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(children: [
                if (showBack)
                  InkWell(
                    onTap: () => Navigator.maybePop(context),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Text('←', style: tsTitle(20)),
                    ),
                  ),
                Expanded(child: Text(title, style: tsTitle(), overflow: TextOverflow.ellipsis)),
                ...actions,
              ]),
            ),
          ),
        ),
        Expanded(
          child: Stack(children: [
            Container(width: double.infinity, color: kBg, child: body),
            if (fab != null) Positioned(right: 16, bottom: 16, child: fab!),
          ]),
        ),
        if (bottom != null) bottom!,
      ]),
    ));
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color color;
  const AppCard({super.key, required this.child, this.onTap, this.padding = const EdgeInsets.all(12), this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    final box = Container(
      width: double.infinity,
      padding: padding,
      decoration: ShapeDecoration(
        color: color,
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: kBorder),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: child,
    );
    return onTap == null ? box : InkWell(borderRadius: BorderRadius.circular(12), onTap: onTap, child: box);
  }
}

class Pill extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;
  const Pill(this.text, {super.key, this.bg = kBlueSoft, this.fg = kBlue});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
        child: Text(text, style: tsBody(11, FontWeight.w600, fg)),
      );
}

String statusLabel(String? s) => switch (s) {
      'DRAFT' => 'Nháp',
      'PENDING' => 'Chờ duyệt',
      'APPROVED' => 'Đã duyệt',
      'REJECTED' => 'Từ chối',
      'HIDDEN' => 'Đã gỡ',
      _ => s ?? '',
    };

Color statusColor(String? s) => switch (s) {
      'PENDING' => kAmber,
      'APPROVED' => kGreen,
      'REJECTED' => kRed,
      _ => kGrey,
    };

Widget statusPill(String? s) => Pill(statusLabel(s), bg: statusColor(s), fg: Colors.white);
Widget difficultyPill(String? d) => Pill(d ?? 'Chưa phân loại');

String timeAgo(dynamic iso) {
  final t = iso == null ? null : DateTime.tryParse(iso.toString());
  if (t == null) return '';
  final d = DateTime.now().difference(t);
  if (d.inMinutes < 1) return 'Vừa xong';
  if (d.inMinutes < 60) return '${d.inMinutes} phút trước';
  if (d.inHours < 24) return '${d.inHours} giờ trước';
  if (d.inHours < 48) return 'Hôm qua';
  return '${t.day.toString().padLeft(2, '0')}/${t.month.toString().padLeft(2, '0')}/${t.year}';
}

String fmtDate(dynamic iso) {
  final t = iso == null ? null : DateTime.tryParse(iso.toString());
  if (t == null) return '';
  return '${t.day.toString().padLeft(2, '0')}/${t.month.toString().padLeft(2, '0')}/${t.year}';
}

class StoreView<T> extends StatelessWidget {
  final T Function() loader;
  final Widget Function(BuildContext context, T data, Future<void> Function() reload) builder;
  const StoreView({super.key, required this.loader, required this.builder});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
        valueListenable: QuanLyStore.revision,
        builder: (context, _, __) => builder(context, loader(), () async {}),
      );
}

class EmptyNote extends StatelessWidget {
  final String text;
  const EmptyNote(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Center(child: Text(text, style: tsMuted(13), textAlign: TextAlign.center)),
      );
}

void toast(BuildContext context, String msg, {bool error = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(msg), backgroundColor: error ? kRed : kInk));
}

Future<bool> confirm(BuildContext context, String title, String message, {String ok = 'Đồng ý'}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (c) => Theme(
      data: kLightTheme,
      child: AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Huỷ')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(ok)),
        ],
      ),
    ),
  );
  return r ?? false;
}

class SearchBox extends StatefulWidget {
  final String hint;
  final ValueChanged<String> onChanged;
  const SearchBox({super.key, required this.hint, required this.onChanged});
  @override
  State<SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<SearchBox> {
  Timer? _t;
  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: kBorder),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(children: [
          const Icon(Icons.search, size: 18, color: kMuted),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              style: tsBody(14, FontWeight.w400),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: tsMuted(14),
                border: InputBorder.none,
              ),
              onChanged: (v) {
                _t?.cancel();
                _t = Timer(const Duration(milliseconds: 350), () => widget.onChanged(v.trim()));
              },
            ),
          ),
        ]),
      );
}

class ChipBar extends StatelessWidget {
  final List<MapEntry<String?, String>> options;
  final String? value;
  final ValueChanged<String?> onChanged;
  const ChipBar({super.key, required this.options, required this.value, required this.onChanged});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: [
          for (final o in options)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => onChanged(o.key),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: value == o.key ? kBlue : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: value == o.key ? kBlue : kBorder),
                  ),
                  child: Text(o.value, style: tsBody(12, FontWeight.w600, value == o.key ? Colors.white : kMuted)),
                ),
              ),
            ),
        ]),
      );
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final Color color;
  final bool outlined;
  const PrimaryButton(this.text, {super.key, this.onTap, this.color = kBlue, this.outlined = false});
  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Opacity(
          opacity: onTap == null ? 0.5 : 1,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: outlined ? Colors.white : color,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color),
            ),
            child: Text(text, style: tsBody(14, FontWeight.w600, outlined ? color : Colors.white)),
          ),
        ),
      );
}


String plain(String s) => s
    .replaceAll(r'$', '')
    .replaceAll(r'\left', '')
    .replaceAll(r'\right', '')
    .replaceAll(r'\,', ' ')
    .replaceAll('\n', ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

/// Hiển thị văn bản có công thức LaTeX dạng $...$ (đề Toán). Văn bản thường vẫn hiển thị bình thường.
class MathText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  const MathText(this.text, {super.key, this.style});

  @override
  Widget build(BuildContext context) {
    final st = style ?? tsBody(14, FontWeight.w400);
    final lines = text.split('\n');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [for (final line in lines) _line(line, st)],
    );
  }

  Widget _line(String line, TextStyle st) {
    if (!line.contains(r'$')) return Text(line, style: st);
    final parts = line.split(r'$');
    final children = <Widget>[];
    for (var i = 0; i < parts.length; i++) {
      final seg = parts[i];
      if (seg.isEmpty) continue;
      final isMath = i.isOdd && i < parts.length - 1;
      if (isMath) {
        children.add(SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Math.tex(seg.trim(), textStyle: st, onErrorFallback: (_) => Text(seg, style: st)),
        ));
      } else {
        children.add(Text(seg, style: st));
      }
    }
    return Wrap(crossAxisAlignment: WrapCrossAlignment.center, children: children);
  }
}

/// Ảnh minh hoạ trong đề
class NetImage extends StatelessWidget {
  final String path;
  const NetImage(this.path, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: kBorder)),
        child: Image.network(
          ApiService.resolveUri(path).toString(),
          height: 200,
          fit: BoxFit.contain,
          loadingBuilder: (c, child, p) => p == null ? child : const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
          errorBuilder: (c, e, s) => SizedBox(height: 60, child: Center(child: Text('Không tải được ảnh', style: tsMuted(12)))),
        ),
      );
}

class DuLieuGate extends StatefulWidget {
  final Widget child;
  const DuLieuGate({super.key, required this.child});
  @override
  State<DuLieuGate> createState() => _DuLieuGateState();
}

class _DuLieuGateState extends State<DuLieuGate> {
  @override
  void initState() {
    super.initState();
    QuanLyStore.taiDuLieu();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: QuanLyStore.revision,
      builder: (context, _, __) {
        switch (QuanLyStore.trangThaiTai) {
          case TrangThaiTai.xong:
            return widget.child;
          case TrangThaiTai.loi:
            return Scaffold(
              backgroundColor: kBg,
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: AppCard(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.cloud_off, color: kMuted, size: 36),
                      const SizedBox(height: 8),
                      Text(QuanLyStore.loiTai ?? 'Lỗi tải dữ liệu', textAlign: TextAlign.center, style: tsBody(13, FontWeight.w500)),
                      const SizedBox(height: 12),
                      ElevatedButton(onPressed: () => QuanLyStore.taiDuLieu(ep: true), child: const Text('Thử lại')),
                    ]),
                  ),
                ),
              ),
            );
          default:
            return Scaffold(
              backgroundColor: kBg,
              body: Center(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 12),
                  Text('Đang tải dữ liệu từ máy chủ...', style: tsBody(13, FontWeight.w500)),
                ]),
              ),
            );
        }
      },
    );
  }
}
