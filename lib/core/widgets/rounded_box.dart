import 'package:flutter/widgets.dart';

/// Цветной квадрат со скруглением и содержимым по центру:
/// подложка для иконок, эмодзи и стрелок.
class RoundedBox extends StatelessWidget {
  const RoundedBox({
    super.key,
    required this.size,
    required this.radius,
    required this.color,
    required this.child,
  });

  final double size;
  final double radius;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}
