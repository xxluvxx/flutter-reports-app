/// Один отчёт: вес и замеры на дату.
class Report {
  const Report({
    required this.date,
    required this.weight,
    required this.weightDelta,
    required this.waist,
    required this.hips,
    required this.leg,
  });

  final DateTime date;

  /// Вес, кг.
  final double weight;

  /// Изменение веса относительно предыдущего отчёта, кг.
  final double weightDelta;

  /// Талия, бёдра и нога, см: «т», «б» и «н» в списке.
  final double waist;
  final double hips;
  final double leg;
}
