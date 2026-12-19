import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../common/widgets/app_bottom_navigation.dart';
import '../../common/widgets/app_header.dart';
import '../bloc/send_friend_request_bloc.dart';
import '../bloc/send_friend_request_state.dart';
import '../models/friend_person.dart';
import '../widgets/friend_search_bar.dart';
import '../widgets/incoming_requests_section.dart';
import '../widgets/people_you_may_know_section.dart';

/// Static screen only. BlocConsumer is the future integration boundary.
class SendFriendRequestPage extends StatelessWidget {
  const SendFriendRequestPage({super.key});

  static const _incoming = [
    FriendPerson(
      name: 'Priya Sharma',
      username: 'priyasharma',
      initials: 'PS',
      avatarColor: Color(0xFF6F927D),
      online: true,
    ),
    FriendPerson(
      name: 'Rohan Mehta',
      username: 'rohanmehta',
      initials: 'RM',
      avatarColor: Color(0xFF426D81),
      online: true,
    ),
  ];

  static const _suggestions = [
    FriendPerson(
      name: 'Arjun Verma',
      username: 'arjunverma',
      initials: 'AV',
      avatarColor: Color(0xFF614B3B),
    ),
    FriendPerson(
      name: 'Ananya Iyer',
      username: 'ananyaiyer',
      initials: 'AI',
      avatarColor: Color(0xFF9B7A72),
    ),
    FriendPerson(
      name: 'Kabir Singh',
      username: 'kabirsingh',
      initials: 'KS',
      avatarColor: Color(0xFF827364),
    ),
    FriendPerson(
      name: 'Neha Patel',
      username: 'nehapatel',
      initials: 'NP',
      avatarColor: Color(0xFF8A6B4E),
    ),
    FriendPerson(
      name: 'Vivek Nair',
      username: 'viveknair',
      initials: 'VN',
      avatarColor: Color(0xFF4A5A6A),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SendFriendRequestBloc, SendFriendRequestState>(
      listener: (context, state) {
        // Reserved for one-time effects; no business logic is implemented here.
      },
      builder: (context, state) => LayoutBuilder(
        builder: (context, constraints) {
          final scale =
              (constraints.maxWidth / 390).clamp(0.82, 1.12).toDouble();
          final compact = constraints.maxHeight < 700;

          return Scaffold(
            backgroundColor: AppColors.cream,
            bottomNavigationBar: AppBottomNavigation(
              scale: scale,
              selected: AppNavTab.chats,
              onChanged: (tab) {
                if (tab == AppNavTab.chats) {
                  context.go(AppConstants.homeRoute);
                }
              },
            ),
            body: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  20 * scale,
                  compact ? 14 * scale : 20 * scale,
                  20 * scale,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppHeader(
                      scale: scale,
                      variant: AppHeaderVariant.friends,
                    ),
                    SizedBox(height: compact ? 16 * scale : 22 * scale),
                    Text(
                      'Send Friend Request',
                      style: TextStyle(
                        color: const Color(0xFF132238),
                        fontSize: 26 * scale,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                      ),
                    ),
                    SizedBox(height: 4 * scale),
                    Text(
                      'Connect with people and build your circle.',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 14 * scale,
                      ),
                    ),
                    SizedBox(height: 16 * scale),
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.only(bottom: 12 * scale),
                        children: [
                          IncomingRequestsSection(
                            requests: _incoming,
                            scale: scale,
                          ),
                          SizedBox(height: 16 * scale),
                          FriendSearchBar(scale: scale),
                          SizedBox(height: 18 * scale),
                          PeopleYouMayKnowSection(
                            people: _suggestions,
                            scale: scale,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
