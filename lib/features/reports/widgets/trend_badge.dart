import 'package:flutter/widgets.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/rounded_box.dart';

/// Красная стрелка вверх, если вес вырос, иначе зелёная вниз.
class TrendBadge extends StatelessWidget {
  const TrendBadge({super.key, required this.isGain});

  final bool isGain;

  @override
  Widget build(BuildContext context) {
    return RoundedBox(
      size: 24,
      radius: 7,
      color: isGain ? AppColors.redLight : AppColors.greenLight,
      child: AppIcon(
        isGain ? AppIcons.arrowUp : AppIcons.arrowDown,
        size: 16,
        color: isGain ? AppColors.red : AppColors.green,
      ),
    );
  }
}
