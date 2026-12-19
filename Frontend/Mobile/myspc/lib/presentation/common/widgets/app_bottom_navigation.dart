import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

enum AppNavTab { chats, calls, spc }

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    required this.scale,
    required this.selected,
    this.onChanged,
    super.key,
  });

  final double scale;
  final AppNavTab selected;
  final ValueChanged<AppNavTab>? onChanged;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16 * scale, 0, 16 * scale, 10 * scale),
        child: Container(
          height: 72 * scale,
          padding: EdgeInsets.symmetric(horizontal: 12 * scale),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32 * scale),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.forum_rounded,
                label: 'Chats',
                selected: selected == AppNavTab.chats,
                scale: scale,
                onTap: () => onChanged?.call(AppNavTab.chats),
              ),
              _NavItem(
                icon: Icons.phone_outlined,
                label: 'Calls',
                selected: selected == AppNavTab.calls,
                scale: scale,
                onTap: () => onChanged?.call(AppNavTab.calls),
              ),
              _NavItem(
                icon: Icons.groups_outlined,
                label: 'Spc',
                selected: selected == AppNavTab.spc,
                scale: scale,
                onTap: () => onChanged?.call(AppNavTab.spc),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.scale,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final double scale;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.orange : const Color(0xFF778393);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 25 * scale),
          SizedBox(height: 2 * scale),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12 * scale,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
          SizedBox(height: 4 * scale),
          Container(
            width: 28 * scale,
            height: 3 * scale,
            decoration: BoxDecoration(
              color: selected ? AppColors.orange : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
