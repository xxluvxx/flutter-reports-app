import '../models/report.dart';

/// Вес на старте курса: от него считается «Результат за всё время».
const mockStartWeight = 83.5;

/// Демо-данные из макета. Замените на ответ своего API.
final mockReports = List<Report>.generate(
  12,
  (index) => Report(
    date: DateTime(2026, 5, 20),
    weight: 68.5,
    // В макете второй и четвёртый отчёты с набором веса.
    weightDelta: index == 1 || index == 3 ? 1.4 : -1.4,
    waist: 77.5,
    hips: 96.5,
    leg: 62,
  ),
);
