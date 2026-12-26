import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/primary_button.dart';

/// Закреплённая внизу экрана кнопка «Добавить отчёт».
class AddReportBar extends StatelessWidget {
  const AddReportBar({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: PrimaryButton(label: 'Добавить отчёт', onPressed: onPressed),
      ),
    );
  }
}
