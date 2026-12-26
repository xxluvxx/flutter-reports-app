import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Оранжевая карточка «Цели» с узором из линий на фоне.
class GoalsCard extends StatelessWidget {
  const GoalsCard({super.key, required this.onSetGoals});

  final VoidCallback onSetGoals;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.orange,
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: Color(0x14011F41),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            Positioned.fill(
              child: SvgPicture.asset(
                'assets/images/topography.svg',
                fit: BoxFit.cover,
                excludeFromSemantics: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Цели',
                    style: AppTextStyles.title.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  // Перенос строки как в макете, на узком экране текст
                  // перенесётся сам.
                  Text(
                    'Уточните свою суточную норму\nКБЖУ с куратором курса.',
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: onSetGoals,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.orangeDark,
                      foregroundColor: Colors.white,
                      textStyle: AppTextStyles.button,
                      minimumSize: const Size(0, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.standard,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Задать цели'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
