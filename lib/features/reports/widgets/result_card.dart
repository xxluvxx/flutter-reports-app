import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/rounded_box.dart';

/// Карточка «Результат за всё время».
class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.totalDelta});

  final double totalDelta;

  @override
  Widget build(BuildContext context) {
    final isGain = totalDelta > 0;

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'РЕЗУЛЬТАТ ЗА ВСЁ ВРЕМЯ',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 4),
                Text(
                  '${formatSigned(totalDelta)} кг',
                  style: AppTextStyles.heading.copyWith(
                    color: isGain ? AppColors.red : AppColors.green,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          RoundedBox(
            size: 40,
            radius: 12,
            color: AppColors.emojiBox,
            child: Text(
              isGain ? '💪' : '🤩',
              style: const TextStyle(fontSize: 20, height: 1),
            ),
          ),
        ],
      ),
    );
  }
}
