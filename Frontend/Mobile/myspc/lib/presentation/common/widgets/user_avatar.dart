import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    required this.initials,
    required this.color,
    required this.radius,
    this.online,
    this.group = false,
    super.key,
  });

  final String initials;
  final Color color;
  final double radius;
  final bool? online;
  final bool group;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: color,
          child: group
              ? Icon(Icons.groups_rounded, color: AppColors.orange, size: radius)
              : Text(
                  initials,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: radius * 0.55,
                    fontWeight: FontWeight.w700,
                  ),
                ),
        ),
        if (online != null)
          Positioned(
            right: -1,
            bottom: -1,
            child: Container(
              width: radius * 0.52,
              height: radius * 0.52,
              decoration: BoxDecoration(
                color: online!
                    ? const Color(0xFF00C853)
                    : const Color(0xFFB8BEC5),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}
