import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/primary_button.dart';
import '../data/reports_scope.dart';
import 'number_field.dart';

/// Нижняя шторка с формой нового отчёта.
class AddReportSheet extends StatefulWidget {
  const AddReportSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => const AddReportSheet(),
  );

  @override
  State<AddReportSheet> createState() => _AddReportSheetState();
}

class _AddReportSheetState extends State<AddReportSheet> {
  final _formKey = GlobalKey<FormState>();
  final _weight = TextEditingController();
  final _waist = TextEditingController();
  final _hips = TextEditingController();
  final _leg = TextEditingController();

  @override
  void dispose() {
    _weight.dispose();
    _waist.dispose();
    _hips.dispose();
    _leg.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    ReportsScope.of(context).add(
      weight: parseNumber(_weight.text)!,
      waist: parseNumber(_waist.text)!,
      hips: parseNumber(_hips.text)!,
      leg: parseNumber(_leg.text)!,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    // Поднимает форму над клавиатурой.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 24 + keyboard),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Новый отчёт', style: AppTextStyles.heading),
            const SizedBox(height: 16),
            NumberField(label: 'Вес, кг', controller: _weight, autofocus: true),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: NumberField(label: 'Талия, см', controller: _waist),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: NumberField(label: 'Бёдра, см', controller: _hips),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: NumberField(label: 'Нога, см', controller: _leg),
                ),
              ],
            ),
            const SizedBox(height: 20),
            PrimaryButton(label: 'Сохранить', onPressed: _save),
          ],
        ),
      ),
    );
  }
}
