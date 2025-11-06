import 'package:GuiAssistant/core/styels.dart';
import 'package:GuiAssistant/features/chat_page_gemeni/presnation/widgets/chat_page_gemeni_body.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

class ChatPageGemeni extends StatelessWidget {
  static const id = 'ChatPageGemeni';
  const ChatPageGemeni({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Gemeni Chat',
          style: Styles.textStyle19boldBlack.copyWith(
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: SvgPicture.asset(
              'assets/65e571eeb9254-Google-Gemini.svg',
              fit: BoxFit.cover,
              width: 20,
              height: 20,
            ),
          )
        ],
      ),
      body: const ChatPageGemeniBody(),
    );
  }
}
