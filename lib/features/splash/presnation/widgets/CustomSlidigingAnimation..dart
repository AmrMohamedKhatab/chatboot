import 'package:GuiAssistant/core/images.dart';
import 'package:GuiAssistant/core/styels.dart';
import 'package:flutter/material.dart';

class CustomSlidingAnimation extends StatelessWidget {
  final Animation<double> slidingAnimtaion;
  final bool isImage;
  const CustomSlidingAnimation({
    super.key,
    required this.slidingAnimtaion,
    required this.isImage,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: slidingAnimtaion,
      builder: (context, child) {
        return FadeTransition(
            opacity: slidingAnimtaion,
            child: (isImage)
                ? Image.asset(
                    Images.splashImage,
                  )
                : Center(
                    child: Text(
                    'Welcome To Chat Gpt',
                    style: Styles.textStyle14black.copyWith(
                        fontWeight: FontWeight.w500, color: Colors.white),
                  )));
      },
    );
  }
}
