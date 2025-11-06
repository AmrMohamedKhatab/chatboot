import 'package:GuiAssistant/features/page_view/preseantion/widgets/page_view_body.dart';
import 'package:flutter/material.dart';

class PageScreen extends StatelessWidget {
  static String id = 'PageScreen';
  const PageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: PageView(
          scrollDirection: Axis.horizontal,
          children: const [
            PageViewBody(
              title: 'You Gemeni Assistant',
              fontSizeTitle: 26,
              textButton: 'Gemeni',
            ),
            PageViewBody(
              title: 'You ChatGpt Assistant',
              fontSizeTitle: 24,
              textButton: 'ChatGpt',
            ),
          ],
        ));
  }
}
