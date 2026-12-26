import 'package:material_ui/material_ui.dart';

import 'data/reports_scope.dart';
import 'widgets/add_report_bar.dart';
import 'widgets/add_report_sheet.dart';
import 'widgets/reports_header.dart';
import 'widgets/reports_list.dart';
import 'widgets/result_card.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = ReportsScope.of(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ReportsHeader(onBack: () => Navigator.of(context).maybePop()),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ResultCard(totalDelta: store.totalDelta),
                    const SizedBox(height: 12),
                    ReportsList(reports: store.reports),
                  ],
                ),
              ),
            ),
            AddReportBar(onPressed: () => AddReportSheet.show(context)),
          ],
        ),
      ),
    );
  }
}
