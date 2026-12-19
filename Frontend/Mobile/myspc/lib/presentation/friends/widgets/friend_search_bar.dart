import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class FriendSearchBar extends StatelessWidget {
  const FriendSearchBar({required this.scale, super.key});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 48 * scale,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by username or name',
                hintStyle: TextStyle(fontSize: 15 * scale),
                prefixIcon: Icon(Icons.search_rounded, size: 24 * scale),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28 * scale),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28 * scale),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 10 * scale),
        Container(
          width: 44 * scale,
          height: 44 * scale,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14 * scale),
          ),
          child: Icon(
            Icons.tune_rounded,
            color: AppColors.muted,
            size: 22 * scale,
          ),
        ),
      ],
    );
  }
}
