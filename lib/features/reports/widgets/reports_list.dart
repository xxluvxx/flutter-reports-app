import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_card.dart';
import '../models/report.dart';
import 'report_tile.dart';

/// Все отчёты в одной карточке с разделителями.
class ReportsList extends StatelessWidget {
  const ReportsList({super.key, required this.reports});

  final List<Report> reports;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          for (final (index, report) in reports.indexed) ...[
            if (index > 0)
              const Divider(height: 1, thickness: 1, color: AppColors.divider),
            ReportTile(report: report),
          ],
        ],
      ),
    );
  }
}
