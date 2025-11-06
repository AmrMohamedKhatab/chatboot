import 'package:GuiAssistant/features/chat_page/data/repos/chat_page_implentaion.dart';
import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final ScrollController scrollController;
  const CustomFloatingActionButton({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: const EdgeInsets.only(right: 5, bottom: 3),
        child: FloatingActionButton(
          onPressed: () {
            ChatRepoImplentaion()
                .scrollToEnd(scrollController: scrollController);
          },
          backgroundColor: const Color(0xff3369FF),
          shape: const CircleBorder(),
          child: const Icon(
            Icons.arrow_downward,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
