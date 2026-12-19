import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../common/widgets/user_avatar.dart';
import '../models/friend_person.dart';

class IncomingRequestTile extends StatelessWidget {
  const IncomingRequestTile({
    required this.person,
    required this.scale,
    super.key,
  });

  final FriendPerson person;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10 * scale),
      child: Row(
        children: [
          UserAvatar(
            initials: person.initials,
            color: person.avatarColor,
            radius: 22 * scale,
            online: person.online,
          ),
          SizedBox(width: 10 * scale),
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
                    fontSize: 15 * scale,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '@${person.username}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 12 * scale,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8 * scale),
          _OutlineAction(label: 'Decline', scale: scale),
          SizedBox(width: 8 * scale),
          _FilledAction(label: 'Accept', scale: scale),
        ],
      ),
    );
  }
}

class _OutlineAction extends StatelessWidget {
  const _OutlineAction({required this.label, required this.scale});

  final String label;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34 * scale,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF132238),
          side: const BorderSide(color: AppColors.border),
          padding: EdgeInsets.symmetric(horizontal: 12 * scale),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18 * scale),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 12 * scale, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _FilledAction extends StatelessWidget {
  const _FilledAction({required this.label, required this.scale});

  final String label;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34 * scale,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.symmetric(horizontal: 14 * scale),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18 * scale),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 12 * scale, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
