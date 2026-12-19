import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../common/widgets/user_avatar.dart';
import '../models/friend_person.dart';

class PersonSuggestionTile extends StatelessWidget {
  const PersonSuggestionTile({
    required this.person,
    required this.scale,
    super.key,
  });

  final FriendPerson person;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 12 * scale),
      child: Row(
        children: [
          UserAvatar(
            initials: person.initials,
            color: person.avatarColor,
            radius: 22 * scale,
          ),
          SizedBox(width: 12 * scale),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: const Color(0xFF132238),
                    fontSize: 16 * scale,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '@${person.username}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 13 * scale,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 34 * scale,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.orange,
                side: const BorderSide(color: AppColors.orange),
                padding: EdgeInsets.symmetric(horizontal: 14 * scale),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18 * scale),
                ),
              ),
              child: Text(
                'Add Friend',
                style: TextStyle(
                  fontSize: 12 * scale,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
