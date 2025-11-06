import 'package:GuiAssistant/core/constants.dart';
import 'package:GuiAssistant/features/chat_page/presnation/manager/image_cubit/image_cubit_cubit.dart';
import 'package:GuiAssistant/features/chat_page/presnation/views/chat_page.dart';
import 'package:GuiAssistant/features/page_view/preseantion/views/page_view.dart';
import 'package:GuiAssistant/features/splash/presnation/views/splash.dart';
import 'package:GuiAssistant/screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:google_fonts/google_fonts.dart';
import 'features/chat_page/presnation/manager/chat_page_cubit/chat_page_cubit.dart';
import 'features/chat_page_gemeni/presnation/views/chat_page_gemeni.dart';

void main() {
  Gemini.init(apiKey: constants.kGemeniAPiKey2);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ChatPageCubit()),
        BlocProvider(create: (context) => ImageCubit()),
      ],
      child: MaterialApp(
        title: 'Ai Assistant',
        debugShowCheckedModeBanner: false,
        initialRoute: ChatGPTScreen.id,
        routes: {
          ChatGptView.id: (context) => const ChatGptView(),
          SplashView.id: (context) => const SplashView(),
          ChatPageGemeni.id: (context) => const ChatPageGemeni(),
          PageScreen.id: (context) => const PageScreen(),
          ChatGPTScreen.id: (context) => const ChatGPTScreen(),
        },
        theme: ThemeData(
          appBarTheme: const AppBarTheme(backgroundColor: Color(0xff3369FF)),
          fontFamily: GoogleFonts.nunito().fontFamily,
        ),
      ),
    );
  }
}
