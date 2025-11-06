import 'package:flutter/material.dart';

class Message {
  final isUser;
  final message;
  final date;

  const Message({
    required this.isUser,
    required this.message,
    required this.date,
  });
}
