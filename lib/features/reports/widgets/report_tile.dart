import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../models/report.dart';
import 'trend_badge.dart';

/// Строка отчёта: стрелка, дата с весом и замеры.
class ReportTile extends StatelessWidget {
  const ReportTile({super.key, required this.report});

  final Report report;

  @override
  Widget build(BuildContext context) {
    final isGain = report.weightDelta > 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          TrendBadge(isGain: isGain),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatDayMonth(report.date).toUpperCase(),
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: _FitLine(
                        child: Row(
                          children: [
                            Text(
                              formatNumber(report.weight),
                              style: AppTextStyles.bodyMedium,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              formatSigned(report.weightDelta),
                              style: AppTextStyles.body.copyWith(
                                color: isGain ? AppColors.red : AppColors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 5,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _Measure(label: 'т', value: report.waist),
                          const SizedBox(width: 6),
                          _Measure(label: 'б', value: report.hips),
                          const SizedBox(width: 6),
                          _Measure(label: 'н', value: report.leg),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Measure extends StatelessWidget {
  const _Measure({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: _FitLine(
        child: Text('$label ${formatNumber(value)}', style: AppTextStyles.body),
      ),
    );
  }
}

/// Ужимает содержимое, если оно не помещается (узкий экран, крупный шрифт).
class _FitLine extends StatelessWidget {
  const _FitLine({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: child,
    );
  }
}
