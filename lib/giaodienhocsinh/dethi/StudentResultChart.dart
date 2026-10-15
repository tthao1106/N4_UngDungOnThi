import 'package:flutter/material.dart';

class StudentResultChart extends StatelessWidget {
  const StudentResultChart({super.key});

  static const _categories = [
    _ResultCategory('Nhận biết', 18, 2),
    _ResultCategory('Thông hiểu', 15, 5),
    _ResultCategory('Vận dụng', 7, 2),
    _ResultCategory('Vận dụng cao', 2, 1),
  ];

  @override
  Widget build(BuildContext context) {
    const maxBarHeight = 92.0;
    const maxValue = 18;

    return SizedBox(
      height: 192,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final category in _categories)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _countLabel(category.correct),
                              const SizedBox(width: 4),
                              _countLabel(category.incorrect),
                            ],
                          ),
                          const SizedBox(height: 6),
                          SizedBox(
                            height: maxBarHeight,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _bar(
                                  category.correct / maxValue * maxBarHeight,
                                  const Color(0xFF21D19F),
                                ),
                                const SizedBox(width: 4),
                                _bar(
                                  category.incorrect / maxValue * maxBarHeight,
                                  const Color(0xFFEB6466),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 34,
                      child: Text(
                        category.label,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF5B6472),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _countLabel(int value) => Flexible(
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        '$value',
        style: const TextStyle(
          color: Color(0xFF5B6472),
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );

  Widget _bar(double height, Color color) => Container(
    width: 19,
    height: height.clamp(6, 92).toDouble(),
    decoration: BoxDecoration(
      color: color,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
    ),
  );
}

class _ResultCategory {
  const _ResultCategory(this.label, this.correct, this.incorrect);

  final String label;
  final int correct;
  final int incorrect;
}
