import 'package:flutter/material.dart';

/// Static presentation data used until the friends API is connected.
class FriendPerson {
  const FriendPerson({
    required this.name,
    required this.username,
    required this.initials,
    required this.avatarColor,
    this.online = false,
  });

  final String name;
  final String username;
  final String initials;
  final Color avatarColor;
  final bool online;
}
