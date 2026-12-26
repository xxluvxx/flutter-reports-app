import 'package:flutter_test/flutter_test.dart';
import 'package:reports_app/core/utils/formatters.dart';

void main() {
  test('склонение отчётов', () {
    expect(formatReportsCount(0), '0 отчётов');
    expect(formatReportsCount(1), '1 отчёт');
    expect(formatReportsCount(3), '3 отчёта');
    expect(formatReportsCount(12), '12 отчётов');
    expect(formatReportsCount(21), '21 отчёт');
    expect(formatReportsCount(112), '112 отчётов');
  });

  test('числа', () {
    expect(formatNumber(68.5), '68,5');
    expect(formatNumber(62), '62');
    expect(formatSigned(1.4), '+1,4');
    expect(formatSigned(-1.4), '-1,4');
    expect(formatSigned(-0.01), '0');
  });

  test('ввод чисел', () {
    expect(parseNumber('67,5'), 67.5);
    expect(parseNumber('67.5'), 67.5);
    expect(parseNumber(''), isNull);
    expect(parseNumber('0'), isNull);
    expect(parseNumber('1,2,3'), isNull);
  });
}
