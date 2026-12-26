import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reports_app/app.dart';
import 'package:reports_app/features/profile/widgets/reports_card.dart';
import 'package:reports_app/features/reports/reports_screen.dart';
import 'package:reports_app/features/reports/widgets/report_tile.dart';

void setScreen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> openReports(WidgetTester tester) async {
  await tester.pumpWidget(const App());
  await tester.tap(find.byType(ReportsCard));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('«Мои отчёты» открывает список, «Назад» возвращает в профиль', (
    tester,
  ) async {
    setScreen(tester, const Size(375, 812));
    await openReports(tester);

    expect(find.byType(ReportsScreen), findsOneWidget);
    expect(find.text('-15 кг'), findsOneWidget);
    expect(find.byType(ReportTile), findsNWidgets(12));

    await tester.tap(find.byTooltip('Назад'));
    await tester.pumpAndSettle();

    expect(find.byType(ReportsScreen), findsNothing);
    expect(find.text('Алёна Водонаева'), findsOneWidget);
  });

  testWidgets('новый отчёт попадает в список и меняет счётчики', (
    tester,
  ) async {
    setScreen(tester, const Size(375, 812));
    await openReports(tester);

    await tester.tap(find.text('Добавить отчёт'));
    await tester.pumpAndSettle();

    // Пустая форма не сохраняется.
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(find.text('Введите число'), findsNWidgets(4));

    final fields = find.byType(TextFormField);
    for (final (index, value) in ['67,5', '77', '96', '61.5'].indexed) {
      await tester.enterText(fields.at(index), value);
    }
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();

    expect(find.byType(ReportTile), findsNWidgets(13));
    expect(find.text('67,5'), findsOneWidget);
    expect(find.text('-1'), findsOneWidget);
    expect(find.text('-16 кг'), findsOneWidget);

    await tester.tap(find.byTooltip('Назад'));
    await tester.pumpAndSettle();
    expect(find.text('13 отчётов'), findsOneWidget);
  });

  testWidgets('вёрстка не ломается на узком экране с крупным шрифтом', (
    tester,
  ) async {
    setScreen(tester, const Size(320, 568));
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const App());
    await tester.ensureVisible(find.byType(ReportsCard));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ReportsCard));
    await tester.pumpAndSettle();

    // Переполнение (overflow) само роняет тест.
    expect(find.byType(ReportsScreen), findsOneWidget);
  });
}
