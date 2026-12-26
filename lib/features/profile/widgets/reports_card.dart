import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';

/// Карточка «Мои отчёты»: по нажатию открывает список отчётов.
class ReportsCard extends StatelessWidget {
  const ReportsCard({super.key, required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            formatReportsCount(count),
            textAlign: TextAlign.end,
            style: AppTextStyles.secondary,
          ),
          const SizedBox(height: 2),
          const Text('Мои отчёты', style: AppTextStyles.title),
          const SizedBox(height: 10),
          const Align(
            alignment: Alignment.centerRight,
            child: AppIcon(AppIcons.chevronRight, size: 20),
          ),
        ],
      ),
    );
  }
}
