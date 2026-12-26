import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';
import 'profile_menu_tile.dart';

/// Список пунктов профиля в одной карточке.
class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key, required this.onSelected});

  final ValueChanged<String> onSelected;

  static const _items = [
    (icon: AppIcons.wallet, title: 'Оплата продлений', hasChevron: true),
    (
      icon: AppIcons.phone,
      title: 'Подтвердить номер телефона',
      hasChevron: true,
    ),
    (icon: AppIcons.help, title: 'Помощь', hasChevron: false),
    (icon: AppIcons.logout, title: 'Выйти из аккаунта', hasChevron: false),
  ];

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          for (final (index, item) in _items.indexed) ...[
            if (index > 0)
              const Divider(height: 1, thickness: 1, color: AppColors.divider),
            ProfileMenuTile(
              icon: item.icon,
              title: item.title,
              hasChevron: item.hasChevron,
              onTap: () => onSelected(item.title),
            ),
          ],
        ],
      ),
    );
  }
}
