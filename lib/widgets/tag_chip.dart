import 'package:flutter/material.dart';

enum TagTone { neutral, positive, warning }

class TagChip extends StatelessWidget {
  final String label;
  final TagTone tone;
  const TagChip(this.label, {super.key, this.tone = TagTone.neutral});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    switch (tone) {
      case TagTone.positive:
        bg = const Color(0xFFE6F6EA);
        fg = const Color(0xFF16A34A);
        break;
      case TagTone.warning:
        bg = const Color(0xFFFFF4E5);
        fg = const Color(0xFFB45309);
        break;
      case TagTone.neutral:
      default:
        bg = const Color(0xFFEFF5F3);
        fg = const Color(0xFF3F7F70);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
    );
  }
}