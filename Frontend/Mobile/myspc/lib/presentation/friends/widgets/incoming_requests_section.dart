import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../models/friend_person.dart';
import 'incoming_request_tile.dart';

class IncomingRequestsSection extends StatelessWidget {
  const IncomingRequestsSection({
    required this.requests,
    required this.scale,
    super.key,
  });

  final List<FriendPerson> requests;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16 * scale, 14 * scale, 16 * scale, 12 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22 * scale),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Incoming Requests',
                style: TextStyle(
                  color: AppColors.orange,
                  fontSize: 15 * scale,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 8 * scale),
              Container(
                width: 22 * scale,
                height: 22 * scale,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFE4D0),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${requests.length}',
                  style: TextStyle(
                    color: AppColors.orange,
                    fontSize: 12 * scale,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Hide',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 13 * scale,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 4 * scale),
              Icon(
                Icons.visibility_off_outlined,
                size: 16 * scale,
                color: AppColors.muted,
              ),
            ],
          ),
          SizedBox(height: 4 * scale),
          ...requests.map(
            (person) => IncomingRequestTile(person: person, scale: scale),
          ),
          SizedBox(height: 4 * scale),
          Text(
            'View All (${requests.length})  >',
            style: TextStyle(
              color: AppColors.orange,
              fontSize: 13 * scale,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
