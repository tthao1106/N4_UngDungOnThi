
import 'dart:async';
import 'package:flutter/material.dart';

class PhienHoc extends StatefulWidget {
  const PhienHoc({super.key});

  @override
  State<PhienHoc> createState() => PhienHocState();
}

class PhienHocState extends State<PhienHoc> {
  bool _isPaused = false;
  int _remainingSeconds = 25 * 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  // Bắt đầu đếm ngược
  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (_isPaused) return;

        if (_remainingSeconds > 0) {
          setState(() {
            _remainingSeconds--;
          });
        } else {
          timer.cancel();
          _showFinishedDialog();
        }
      },
    );
  }

  // Tạm dừng hoặc tiếp tục
  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
    });
  }

  // Hiển thị thời gian
  String get _formattedTime {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  // Thông báo hoàn thành phiên học
  void _showFinishedDialog() {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Hoàn thành phiên học"),
          content: const Text(
            "Bạn đã hoàn thành 25 phút học tập!",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text("Đóng"),
            ),
          ],
        );
      },
    );
  }

  // Kết thúc phiên học
  void _endSession() {
    final wasPaused = _isPaused;

    setState(() {
      _isPaused = true;
    });

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Kết thúc phiên học"),
          content: const Text(
            "Bạn có chắc chắn muốn kết thúc phiên học không?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                setState(() {
                  _isPaused = wasPaused;
                });
              },
              child: const Text("Hủy"),
            ),
            TextButton(
              onPressed: () {
                _timer?.cancel();
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text(
                "Kết thúc",
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF1F7),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFF007979),
          child: Column(
            children: [
              // Thông tin phía trên
              Padding(
                padding: const EdgeInsets.only(
                  top: 20,
                  left: 16,
                  right: 16,
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "D-256",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "${DateTime.now().day.toString().padLeft(2, '0')}/"
                      "${DateTime.now().month.toString().padLeft(2, '0')}/"
                      "${DateTime.now().year}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 41),
                  ],
                ),
              ),

              // Đồng hồ ở giữa
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formattedTime,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Toán",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Nút Tạm dừng / Tiếp tục
              InkWell(
                onTap: _togglePause,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 25,
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFCECD8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _isPaused
                            ? Icons.play_arrow_rounded
                            : Icons.pause_rounded,
                        color: const Color(0xFF007979),
                        size: 33,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _isPaused ? "Tiếp tục" : "Tạm dừng",
                        style: const TextStyle(
                          color: Color(0xFF007979),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Nút Kết thúc phiên
              InkWell(
                onTap: _endSession,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 25,
                  ),
                  margin: const EdgeInsets.only(
                    bottom: 35,
                  ),
                  child: const Text(
                    "Kết thúc phiên",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
