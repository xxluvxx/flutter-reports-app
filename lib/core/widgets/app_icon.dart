import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';

abstract final class AppIcons {
  static const wallet = 'assets/icons/wallet.svg';
  static const phone = 'assets/icons/phone.svg';
  static const help = 'assets/icons/help.svg';
  static const logout = 'assets/icons/logout.svg';
  static const chevronRight = 'assets/icons/chevron_right.svg';
  static const chevronLeft = 'assets/icons/chevron_left.svg';
  static const arrowUp = 'assets/icons/arrow_up.svg';
  static const arrowDown = 'assets/icons/arrow_down.svg';
}

class AppIcon extends StatelessWidget {
  const AppIcon(
    this.asset, {
    super.key,
    this.size = 24,
    this.color = AppColors.textPrimary,
  });

  final String asset;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
  }
}
