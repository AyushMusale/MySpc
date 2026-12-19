import 'package:equatable/equatable.dart';

enum SendFriendRequestStatus { initial }

/// Display-only shell. Fetching is intentionally omitted.
class SendFriendRequestState extends Equatable {
  const SendFriendRequestState({
    this.status = SendFriendRequestStatus.initial,
  });

  final SendFriendRequestStatus status;

  @override
  List<Object?> get props => [status];
}
