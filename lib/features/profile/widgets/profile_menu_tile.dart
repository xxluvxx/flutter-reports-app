import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/rounded_box.dart';

class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    super.key,
    required this.icon,
    required this.title,
    required this.hasChevron,
    required this.onTap,
  });

  final String icon;
  final String title;
  final bool hasChevron;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 20, 16),
        child: Row(
          children: [
            RoundedBox(
              size: 40,
              radius: 12,
              color: AppColors.iconBox,
              child: AppIcon(icon),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.title,
              ),
            ),
            if (hasChevron) ...[
              const SizedBox(width: 16),
              const AppIcon(AppIcons.chevronRight, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}
