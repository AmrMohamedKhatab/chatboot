import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../../../core/images.dart';
import '../../../../core/styels.dart';
import '../widgets/chat_view_body.dart';

class ChatGptView extends StatelessWidget {
  static const id = 'ChatView';
  const ChatGptView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Chat GPT',
          style: Styles.textStyle19boldBlack.copyWith(
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Image.asset(
              Images.ChatGptImage,
              color: Colors.white,
              fit: BoxFit.cover,
              height: 20,
              width: 20,
            ),
          )
        ],
      ),
      body: const ChatviewGptBody(),
    );
  }
}
