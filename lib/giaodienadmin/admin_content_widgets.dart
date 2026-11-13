import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

const adminNavy = Color(0xFF072C56);
const adminBlue = Color(0xFF0D99FF);
const adminBackground = Color(0xFFF6F4F0);

class AdminMathText extends StatelessWidget {
  const AdminMathText(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.overflow = TextOverflow.clip,
    this.selectable = false,
  });

  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow overflow;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = DefaultTextStyle.of(context).style.merge(style);
    final spans = <InlineSpan>[];
    final mathMatches = RegExp(
      r'(\${1,2})(.+?)\1',
      dotAll: true,
    ).allMatches(text);
    var cursor = 0;

    for (final match in mathMatches) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }

      final delimiter = match.group(1)!;
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Math.tex(
              match.group(2)!.trim(),
              mathStyle: delimiter.length == 2
                  ? MathStyle.display
                  : MathStyle.text,
              textStyle: effectiveStyle,
            ),
          ),
        ),
      );
      cursor = match.end;
    }

    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }

    final span = TextSpan(style: effectiveStyle, children: spans);
    if (selectable) {
      return SelectableText.rich(
        span,
        maxLines: maxLines,
        style: effectiveStyle,
      );
    }
    return Text.rich(
      span,
      maxLines: maxLines,
      overflow: overflow,
      style: effectiveStyle,
    );
  }
}

Widget adminPageHeader(
  BuildContext context,
  String title, {
  bool showBack = true,
}) {
  return Padding(
    padding: const EdgeInsets.only(left: 12, bottom: 17),
    child: Row(
      children: [
        if (showBack)
          InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => Navigator.maybePop(context),
            child: const SizedBox(
              width: 35,
              height: 35,
              child: Icon(Icons.arrow_back_ios_new, color: adminNavy, size: 24),
            ),
          ),
        if (showBack) const SizedBox(width: 18),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: adminNavy,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget adminLoading() => const Padding(
  padding: EdgeInsets.all(28),
  child: Center(child: CircularProgressIndicator()),
);

Widget adminLoadError(String message, VoidCallback onRetry) => Center(
  child: Padding(
    padding: const EdgeInsets.all(24),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.cloud_off_outlined, size: 36, color: Colors.blueGrey),
        const SizedBox(height: 10),
        Text(message, textAlign: TextAlign.center),
        const SizedBox(height: 8),
        TextButton(onPressed: onRetry, child: const Text('Thử tải lại')),
      ],
    ),
  ),
);

Widget adminEmpty(String message) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 38, horizontal: 18),
  child: Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.inbox_outlined, size: 38, color: Colors.blueGrey),
        const SizedBox(height: 10),
        Text(message, textAlign: TextAlign.center),
      ],
    ),
  ),
);

void showAdminError(BuildContext context, Object error) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text('Thao tác thất bại: $error')));
}

String formatAdminDate(DateTime? date) {
  if (date == null) return 'Chưa có ngày cập nhật';
  final local = date.toLocal();
  final day = local.day.toString().padLeft(2, '0');
  final month = local.month.toString().padLeft(2, '0');
  return '$day/$month/${local.year}';
}
