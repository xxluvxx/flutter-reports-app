import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_icon.dart';

/// Шапка экрана: кнопка «Назад» и заголовок по центру.
class ReportsHeader extends StatelessWidget {
  const ReportsHeader({super.key, required this.onBack});

  final VoidCallback onBack;

  static const _buttonSize = 32.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      child: Row(
        children: [
          Tooltip(
            message: 'Назад',
            child: Material(
              color: AppColors.backButton,
              borderRadius: BorderRadius.circular(10),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onBack,
                child: const SizedBox.square(
                  dimension: _buttonSize,
                  child: Center(child: AppIcon(AppIcons.chevronLeft, size: 18)),
                ),
              ),
            ),
          ),
          const Expanded(
            child: Text(
              'Мои отчёты',
              textAlign: TextAlign.center,
              style: AppTextStyles.title,
            ),
          ),
          // Уравновешивает кнопку слева, чтобы заголовок стоял по центру.
          const SizedBox(width: _buttonSize),
        ],
      ),
    );
  }
}
