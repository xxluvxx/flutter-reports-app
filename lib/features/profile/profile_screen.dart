import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_text_styles.dart';
import '../reports/data/reports_scope.dart';
import '../reports/reports_screen.dart';
import 'widgets/goals_card.dart';
import 'widgets/profile_menu.dart';
import 'widgets/reports_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _openReports(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const ReportsScreen()));
  }

  void _showStub(BuildContext context, String section) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('«$section» пока в разработке')));
  }

  @override
  Widget build(BuildContext context) {
    final reportsCount = ReportsScope.of(context).reports.length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Алёна Водонаева', style: AppTextStyles.heading),
              const SizedBox(height: 28),
              GoalsCard(onSetGoals: () => _showStub(context, 'Цели')),
              const SizedBox(height: 12),
              ReportsCard(
                count: reportsCount,
                onTap: () => _openReports(context),
              ),
              const SizedBox(height: 12),
              ProfileMenu(onSelected: (title) => _showStub(context, title)),
              const SizedBox(height: 12),
              const Text(
                'Версия лично моя, это пиздец',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
