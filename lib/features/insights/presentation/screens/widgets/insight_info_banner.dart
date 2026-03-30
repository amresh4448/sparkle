import 'package:flutter/material.dart';
import 'package:sparkle/theme/text_style.dart';

class InsightInfoBanner extends StatelessWidget {
  const InsightInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF0E4),
        borderRadius: const BorderRadius.only(
          topLeft:     Radius.zero,
          topRight:    Radius.zero,
          bottomLeft:  Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        border: Border.all(
          color: const Color(0xFFF4A261).withOpacity(0.4),
          width: 0.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 3,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFF4A261),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'For informational purposes only. Not medical advice. Always consult your doctor.',
              style: AppTextStyles.bodyBold2.copyWith(
                fontSize: 12,
                color: const Color(0xFFC47A3A),
              ),
            ),
          ),
          const Icon(
            Icons.info_outline,
            size: 16,
            color: Color(0xFFF4A261),
          ),
        ],
      ),
    );
  }
}
