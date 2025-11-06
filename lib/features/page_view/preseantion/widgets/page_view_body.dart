import 'package:GuiAssistant/features/chat_page/presnation/views/chat_page.dart';
import 'package:GuiAssistant/features/page_view/preseantion/widgets/custom_button.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../../../core/images.dart';
import '../../../../core/styels.dart';
import '../../../chat_page_gemeni/presnation/views/chat_page_gemeni.dart';

class PageViewBody extends StatelessWidget {
  final String title;
  final double fontSizeTitle;
  final String textButton;
  const PageViewBody({
    super.key,
    required this.title,
    required this.fontSizeTitle,
    required this.textButton,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Column(
          children: [
            BounceInDown(
              duration: const Duration(milliseconds: 1200),
              child: Padding(
                padding: const EdgeInsets.only(left: 0, right: 0, top: 79),
                child: Text(
                  title,
                  style: Styles.textStyle23boldBlack.copyWith(
                      color: const Color(0xff3369FF),
                      fontSize: fontSizeTitle,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            BounceInUp(
              duration: const Duration(milliseconds: 1200),
              child: Padding(
                padding: const EdgeInsets.only(left: 57, right: 47, top: 14),
                child: Text.rich(TextSpan(
                    style: Styles.textStyle15Grey.copyWith(fontSize: 18),
                    children: const [
                      TextSpan(
                        text: 'Using this software,you can ask you ',
                      ),
                      TextSpan(
                        text: 'questions and receive articles using ',
                      ),
                      TextSpan(
                        text: 'artificial intelligence assistant',
                      ),
                    ])),
              ),
            ),
            ZoomIn(
              duration: const Duration(milliseconds: 1400),
              curve: Curves.linearToEaseOut,
              child: Padding(
                padding: const EdgeInsets.only(top: 84, left: 28, right: 27),
                child: Image.asset(
                  Images.geminiPageView,
                  fit: BoxFit.cover,
                  width: 300,
                  height: 300,
                ),
              ),
            ),

            Padding(
                padding: const EdgeInsets.only(
                    left: 21, right: 21, top: 130, bottom: 34),
                child: SlideInUp(
                  duration: const Duration(milliseconds: 1200),
                  child: CustomButton(
                    textButton: textButton,
                    onPressed: () {
                      if (textButton == 'Gemeni') {
                        Navigator.of(context).pushNamed(ChatPageGemeni.id);
                      } else {
                        Navigator.of(context).pushNamed(ChatGptView.id);
                      }
                    },
                  ),
                )),
            //130 t 21 left and right bottom => 34
          ],
        ),
      ],
    );
  }
}
