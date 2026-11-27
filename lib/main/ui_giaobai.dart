import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

class AsyncView<T> extends StatefulWidget {
  final Future<T> Function() loader;
  final Widget Function(
    BuildContext context,
    T data,
    Future<void> Function() reload,
  )
  builder;
  const AsyncView({super.key, required this.loader, required this.builder});

  @override
  State<AsyncView<T>> createState() => AsyncViewState<T>();
}

class AsyncViewState<T> extends State<AsyncView<T>> {
  T? _data;
  String? _loi;
  bool _dang = true;

  @override
  void initState() {
    super.initState();
    reload();
  }

  Future<void> reload() async {
    if (_data == null) setState(() => _dang = true);
    try {
      final d = await widget.loader();
      if (!mounted) return;
      setState(() {
        _data = d;
        _loi = null;
        _dang = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loi = e is LoiNghiepVu
            ? e.message
            : '$e'.replaceFirst('Exception: ', '');
        _dang = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_dang && _data == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_data == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _loi ?? 'Không tải được dữ liệu.',
                style: tsMuted(13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: 160,
                child: PrimaryButton('Thử lại', onTap: reload),
              ),
            ],
          ),
        ),
      );
    }
    return widget.builder(context, _data as T, reload);
  }
}

InputDecoration oNhap([String? hint]) => InputDecoration(
  hintText: hint,
  isDense: true,
  filled: true,
  fillColor: Colors.white,
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
);

Widget nhan(String text) => Padding(
  padding: const EdgeInsets.fromLTRB(0, 12, 0, 6),
  child: Text(text, style: tsBody(12, FontWeight.w700, kMuted)),
);
