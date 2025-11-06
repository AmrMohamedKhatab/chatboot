import 'package:GuiAssistant/features/splash/presnation/widgets/splash_view_body.dart';
import 'package:flutter/material.dart';

class SplashView extends StatelessWidget {
  static const id = 'SplashView';
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xff3369FF),
      body: SplashViewBody(),
    );
  }
}
