const _months = [
  'января',
  'февраля',
  'марта',
  'апреля',
  'мая',
  'июня',
  'июля',
  'августа',
  'сентября',
  'октября',
  'ноября',
  'декабря',
];

/// 20 мая
String formatDayMonth(DateTime date) =>
    '${date.day} ${_months[date.month - 1]}';

/// 68.5 -> «68,5», 62.0 -> «62»
String formatNumber(double value) {
  final text = value.toStringAsFixed(1);
  final trimmed = text.endsWith('.0')
      ? text.substring(0, text.length - 2)
      : text;
  return trimmed == '-0' ? '0' : trimmed.replaceAll('.', ',');
}

/// То же, но с явным плюсом: «+1,4», «-1,4», «0»
String formatSigned(double value) {
  final text = formatNumber(value);
  return text == '0' || text.startsWith('-') ? text : '+$text';
}

/// 1 отчёт, 2 отчёта, 12 отчётов
String formatReportsCount(int count) {
  final mod10 = count % 10;
  final mod100 = count % 100;
  final isTeen = mod100 >= 11 && mod100 <= 14;

  if (mod10 == 1 && !isTeen) return '$count отчёт';
  if (mod10 >= 2 && mod10 <= 4 && !isTeen) return '$count отчёта';
  return '$count отчётов';
}

/// Принимает и запятую, и точку. Возвращает null, если это не положительное число.
double? parseNumber(String input) {
  final value = double.tryParse(input.trim().replaceAll(',', '.'));
  return value != null && value.isFinite && value > 0 ? value : null;
}
