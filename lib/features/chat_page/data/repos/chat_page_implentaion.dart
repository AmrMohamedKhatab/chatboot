import 'package:GuiAssistant/features/chat_page/data/repos/chat_page.dart';
import 'package:flutter/material.dart';

class ChatRepoImplentaion implements ChatRepo {
  @override
  scrollToEnd({required ScrollController scrollController}) {
    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      curve: Curves.easeOut,
      duration: const Duration(milliseconds: 2000),
    );
  }
}
