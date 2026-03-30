
import 'package:flutter/material.dart';
import 'package:sparkle/theme/text_style.dart';

enum BadgeType { today, soon, info }

class SparkleBadge extends StatelessWidget {
  final String label;
  final BadgeType type;

  const SparkleBadge({
    super.key,
    required this.label,
    this.type = BadgeType.info,
  });

  @override
  Widget build(BuildContext context) {
    final colors = switch (type) {
      BadgeType.today => (bg: const Color(0x331F7F73), text: const Color(0xFF4ECAB8)),
      BadgeType.soon  => (bg: const Color(0x26F4A261), text: const Color(0xFFF4A261)),
      BadgeType.info  => (bg: Colors.white12,           text: Colors.white54),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colors.bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: AppTextStyles.bodyBold2.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: colors.text,
        ),
      ),
    );
  }
}