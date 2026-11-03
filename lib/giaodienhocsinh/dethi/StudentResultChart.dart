
import 'package:flutter/material.dart';

class StudentResultChart extends StatelessWidget {
  final List<int> correctCounts;
  final List<int> incorrectCounts;

  const StudentResultChart({
    super.key,
    this.correctCounts = const [0, 0, 0, 0],
    this.incorrectCounts = const [0, 0, 0, 0],
  }) : assert(correctCounts.length == 4),
       assert(incorrectCounts.length == 4);

  static const categories = [
    'Nhận biết',
    'Thông hiểu',
    'Vận dụng',
    'Vận dụng cao',
  ];

  @override
  Widget build(BuildContext context) {
    final maxValue = [
      ...correctCounts,
      ...incorrectCounts,
      1,
    ].reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 190,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(4, (index) {
          return Expanded(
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
                            _countLabel(correctCounts[index]),
                            const SizedBox(width: 4),
                            _countLabel(incorrectCounts[index]),
                          ],
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          height: 92,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _bar(
                                correctCounts[index],
                                maxValue,
                                const Color(0xFF21D19F),
                              ),
                              const SizedBox(width: 4),
                              _bar(
                                incorrectCounts[index],
                                maxValue,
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
                      categories[index],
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
          );
        }),
      ),
    );
  }

  Widget _countLabel(int value) {
    return Flexible(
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
  }

  Widget _bar(int value, int maxValue, Color color) {
    return Container(
      width: 19,
      height: value == 0 ? 0 : value / maxValue * 92,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(6),
        ),
      ),
    );
  }
}
