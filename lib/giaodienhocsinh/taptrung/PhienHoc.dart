
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class FocusTheme {
  static const mint = Color(0xFFBCE8DA);
  static const green = Color(0xFF398D7C);
  static const blue = Color(0xFFBBDDF7);
  static const lavender = Color(0xFFDCD1F5);
  static const purple = Color(0xFF7563A8);
  static const peach = Color(0xFFFFDEC9);
  static const pink = Color(0xFFF6A5B6);
  static const background = Color(0xFFF7F9FC);
  static const text = Color(0xFF30384B);
  static const muted = Color(0xFF81899A);

  static BoxDecoration card() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFECEEF3)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0B566078),
            blurRadius: 16,
            offset: Offset(0, 5),
          ),
        ],
      );
}

class FocusStore {
  static final ValueNotifier<Map<String, int>> studySeconds =
      ValueNotifier({
    'Toán': 0,
    'Ngữ văn': 0,
    'Tiếng Anh': 0,
  });

  static void add(String subject, int seconds) {
    if (seconds <= 0) return;

    studySeconds.value = {
      ...studySeconds.value,
      subject: (studySeconds.value[subject] ?? 0) + seconds,
    };
  }

  static String format(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final remaining = seconds % 60;

    String two(int value) => value.toString().padLeft(2, '0');

    return '${two(hours)}:${two(minutes)}:${two(remaining)}';
  }
}

class PhienHoc extends StatefulWidget {
  final String subject;
  final int durationMinutes;
  final bool isCountdown;

  const PhienHoc({
    super.key,
    this.subject = 'Toán',
    this.durationMinutes = 25,
    this.isCountdown = true,
  });

  @override
  State<PhienHoc> createState() => PhienHocState();
}

class PhienHocState extends State<PhienHoc>
    with WidgetsBindingObserver {
  Timer? _timer;
  late final int _targetSeconds;

  int _elapsed = 0;
  int _elapsedBeforeRun = 0;
  DateTime? _startedAt;

  bool _paused = false;
  bool _finished = false;
  bool _confirming = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _targetSeconds = widget.durationMinutes * 60;
    _startedAt = DateTime.now();

    _timer = Timer.periodic(
      const Duration(milliseconds: 250),
      (_) => _tick(),
    );
  }

  int _actualElapsed() {
    if (_startedAt == null) return _elapsedBeforeRun;

    return _elapsedBeforeRun +
        DateTime.now().difference(_startedAt!).inSeconds;
  }

  void _tick() {
    if (!mounted || _paused || _finished) return;

    final seconds = _actualElapsed().clamp(0, _targetSeconds);

    if (seconds != _elapsed) {
      setState(() => _elapsed = seconds);
    }

    if (seconds >= _targetSeconds) {
      _complete();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _tick();
    }
  }

  void _togglePause() {
    if (_finished) return;

    setState(() {
      if (_paused) {
        _startedAt = DateTime.now();
        _paused = false;
      } else {
        _elapsedBeforeRun =
            _actualElapsed().clamp(0, _targetSeconds);
        _elapsed = _elapsedBeforeRun;
        _startedAt = null;
        _paused = true;
      }
    });
  }

  Future<void> _complete() async {
    if (_finished || !mounted) return;

    _finished = true;
    _timer?.cancel();
    FocusStore.add(widget.subject, _targetSeconds);

    setState(() {
      _elapsed = _targetSeconds;
      _startedAt = null;
    });

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hoàn thành phiên học! 🎉'),
        content: Text(
          'Bạn đã học ${widget.subject} trong '
          '${widget.durationMinutes} phút.',
        ),
        actions: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: FocusTheme.green,
            ),
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Hoàn tất'),
          ),
        ],
      ),
    );

    if (mounted) Navigator.pop(context);
  }

  Future<bool> _confirmEnd() async {
    if (_finished) return true;
    if (_confirming) return false;

    _confirming = true;
    final wasPaused = _paused;

    if (!wasPaused) {
      _elapsedBeforeRun =
          _actualElapsed().clamp(0, _targetSeconds);
      _elapsed = _elapsedBeforeRun;
      _startedAt = null;
      setState(() => _paused = true);
    }

    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Kết thúc phiên học?'),
        content: Text(
          'Bạn đã học ${FocusStore.format(_elapsed)}.\n'
          'Thời gian đã học sẽ được lưu vào thống kê.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Tiếp tục học'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: FocusTheme.green,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Kết thúc'),
          ),
        ],
      ),
    );

    _confirming = false;

    if (!mounted) return false;

    if (confirmed == true) {
      _finished = true;
      _timer?.cancel();
      FocusStore.add(widget.subject, _elapsed);
      return true;
    }

    if (!wasPaused) {
      setState(() {
        _startedAt = DateTime.now();
        _paused = false;
      });
    }

    return false;
  }

  Future<void> _endSession() async {
    if (await _confirmEnd() && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displaySeconds =
        widget.isCountdown ? _targetSeconds - _elapsed : _elapsed;

    final progress = _targetSeconds == 0
        ? 0.0
        : (_elapsed / _targetSeconds).clamp(0.0, 1.0);

    final date = DateTime.now();
    final dateText =
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';

    return PopScope(
      canPop: _finished,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !_confirming) {
          _endSession();
        }
      },
      child: Scaffold(backgroundColor: StudentTheme.background(context, light: FocusTheme.background),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: _endSession,
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'Phiên tập trung',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: FocusTheme.text,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: FocusTheme.lavender,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  widget.subject,
                  style: const TextStyle(
                    color: FocusTheme.purple,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: 285,
                height: 285,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 13,
                        strokeCap: StrokeCap.round,
                        backgroundColor: FocusTheme.mint,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(
                          FocusTheme.green,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.spa_rounded,
                          color: FocusTheme.green,
                          size: 34,
                        ),
                        const SizedBox(height: 12),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            FocusStore.format(displaySeconds),
                            style: const TextStyle(
                              fontSize: 46,
                              fontWeight: FontWeight.w900,
                              color: FocusTheme.text,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.isCountdown
                              ? 'Đang đếm ngược'
                              : 'Đang đếm giờ',
                          style: const TextStyle(
                            color: FocusTheme.muted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              Text(
                _paused
                    ? 'Đã tạm dừng • Nghỉ một chút nhé'
                    : 'Tập trung vào mục tiêu của bạn',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: FocusTheme.muted,
                  fontSize: 15,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: FilledButton.icon(
                        onPressed: _togglePause,
                        style: FilledButton.styleFrom(
                          backgroundColor: FocusTheme.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        icon: Icon(
                          _paused
                              ? Icons.play_arrow_rounded
                              : Icons.pause_rounded,
                          size: 28,
                        ),
                        label: Text(
                          _paused ? 'Tiếp tục' : 'Tạm dừng',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 13),
                    TextButton(
                      onPressed: _endSession,
                      child: const Text(
                        'Kết thúc phiên',
                        style: TextStyle(
                          color: FocusTheme.purple,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      dateText,
                      style: const TextStyle(
                        color: FocusTheme.muted,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
