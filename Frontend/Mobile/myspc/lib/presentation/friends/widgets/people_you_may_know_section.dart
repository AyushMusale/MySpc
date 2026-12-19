import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../models/friend_person.dart';
import 'person_suggestion_tile.dart';

class PeopleYouMayKnowSection extends StatelessWidget {
  const PeopleYouMayKnowSection({
    required this.people,
    required this.scale,
    super.key,
  });

  final List<FriendPerson> people;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'People You May Know',
              style: TextStyle(
                color: const Color(0xFF132238),
                fontSize: 16 * scale,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(width: 6 * scale),
            Icon(
              Icons.auto_awesome,
              size: 16 * scale,
              color: AppColors.orange,
            ),
          ],
        ),
        SizedBox(height: 10 * scale),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22 * scale),
          ),
          child: Column(
            children: [
              for (var i = 0; i < people.length; i++) ...[
                PersonSuggestionTile(person: people[i], scale: scale),
                if (i != people.length - 1)
                  Divider(
                    height: 1,
                    indent: 16 * scale,
                    endIndent: 16 * scale,
                    color: AppColors.border,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
