import 'package:bloc/bloc.dart';
import 'send_friend_request_state.dart';

/// Display-only shell. Event handling is intentionally omitted.
class SendFriendRequestBloc extends Cubit<SendFriendRequestState> {
  SendFriendRequestBloc() : super(const SendFriendRequestState());
}
