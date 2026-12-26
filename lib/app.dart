import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/profile/profile_screen.dart';
import 'features/reports/data/reports_scope.dart';
import 'features/reports/data/reports_store.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _reports = ReportsStore();

  @override
  void dispose() {
    _reports.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Scope стоит выше MaterialApp, чтобы отчёты были доступны на всех экранах.
    return ReportsScope(
      store: _reports,
      child: MaterialApp(
        title: 'Мои отчёты',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const ProfileScreen(),
      ),
    );
  }
}
