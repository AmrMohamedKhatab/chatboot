import 'package:GuiAssistant/features/page_view/preseantion/views/page_view.dart';
import 'package:GuiAssistant/features/splash/presnation/widgets/CustomSlidigingAnimation..dart';
import 'package:flutter/material.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> slidingAnimtaionLogo;
  late Animation<double> slidingTextAnimation;

  //animation controller 0 1Evaluation<double
  @override
  void initState() {
    super.initState();
    initSlidingAnimation();
    navigateToHome();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomSlidingAnimation(
            isImage: true, slidingAnimtaion: slidingAnimtaionLogo),
        const SizedBox(
          height: 10,
        ),
        CustomSlidingAnimation(
          isImage: false,
          slidingAnimtaion: slidingTextAnimation,
        )
      ],
    );
  }

  void navigateToHome() {
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.of(context).pushReplacementNamed(PageScreen.id);
    });
  }

  void initSlidingAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    slidingAnimtaionLogo =
        Tween<double>(begin: 0, end: 5).animate(animationController);
    slidingTextAnimation =
        Tween<double>(begin: 0, end: 2).animate(animationController);
    animationController.forward();
  }
}
