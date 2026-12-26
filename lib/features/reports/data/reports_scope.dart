import 'package:flutter/widgets.dart';

import 'reports_store.dart';

/// Даёт экранам доступ к [ReportsStore] и перестраивает их при изменениях.
class ReportsScope extends InheritedNotifier<ReportsStore> {
  const ReportsScope({
    super.key,
    required ReportsStore store,
    required super.child,
  }) : super(notifier: store);

  static ReportsStore of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ReportsScope>()!.notifier!;
}
