import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'myspc_logo.dart';

enum AppHeaderVariant { home, friends }

class AppHeader extends StatelessWidget {
  const AppHeader({
    required this.scale,
    this.variant = AppHeaderVariant.home,
    this.onPrimaryAction,
    this.onSecondaryAction,
    super.key,
  });

  final double scale;
  final AppHeaderVariant variant;
  final VoidCallback? onPrimaryAction;
  final VoidCallback? onSecondaryAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (variant == AppHeaderVariant.friends)
          MyspcLogo(size: scale < 1 ? LogoSize.small : LogoSize.medium)
        else
          Text(
            'MySpc',
            style: TextStyle(
              color: AppColors.orange,
              fontSize: 27 * scale,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
        const Spacer(),
        if (variant == AppHeaderVariant.home) ...[
          GestureDetector(
            onTap: onPrimaryAction,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  Icons.groups_outlined,
                  size: 28 * scale,
                  color: const Color(0xFF132238),
                ),
                Positioned(
                  right: -1,
                  top: -3,
                  child: Container(
                    width: 12 * scale,
                    height: 12 * scale,
                    decoration: const BoxDecoration(
                      color: AppColors.orange,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 17 * scale),
          GestureDetector(
            onTap: onSecondaryAction,
            child: Icon(
              Icons.more_vert,
              size: 27 * scale,
              color: const Color(0xFF132238),
            ),
          ),
        ] else
          GestureDetector(
            onTap: onPrimaryAction,
            child: Icon(
              Icons.notifications_none_rounded,
              size: 28 * scale,
              color: const Color(0xFF132238),
            ),
          ),
      ],
    );
  }
}
