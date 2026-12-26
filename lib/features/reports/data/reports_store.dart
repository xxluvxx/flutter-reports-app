import 'package:flutter/foundation.dart';

import '../models/report.dart';
import 'mock_reports.dart';

/// Хранит отчёты в памяти, новые сверху.
class ReportsStore extends ChangeNotifier {
  ReportsStore({List<Report>? reports, this.startWeight = mockStartWeight})
    : _reports = [...reports ?? mockReports];

  final double startWeight;
  final List<Report> _reports;

  List<Report> get reports => List.unmodifiable(_reports);

  double get _currentWeight =>
      _reports.isEmpty ? startWeight : _reports.first.weight;

  /// Изменение веса с начала курса, кг.
  double get totalDelta => _currentWeight - startWeight;

  void add({
    required double weight,
    required double waist,
    required double hips,
    required double leg,
  }) {
    final report = Report(
      date: DateTime.now(),
      weight: weight,
      weightDelta: weight - _currentWeight,
      waist: waist,
      hips: hips,
      leg: leg,
    );
    _reports.insert(0, report);
    notifyListeners();
  }
}
