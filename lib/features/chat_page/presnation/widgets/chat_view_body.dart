import 'package:GuiAssistant/features/chat_page/presnation/manager/chat_page_cubit/chat_page_cubit.dart';
import 'package:GuiAssistant/features/chat_page/presnation/widgets/custom_text_field.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:intl/intl.dart';
import 'package:redacted/redacted.dart';
import '../../../../core/constants.dart';
import '../../../../core/speech_to_text.dart';
import '../../data/models/message_model.dart';
import '../manager/chat_page_cubit/chat_page_state.dart';
import 'custom_button_vadilate.dart';
import 'custom_floating_action_button.dart';
import 'custom_message.dart';

class ChatviewGptBody extends StatefulWidget {
  const ChatviewGptBody({super.key});

  @override
  State<ChatviewGptBody> createState() => _ChatviewGptBodyState();
}

class _ChatviewGptBodyState extends State<ChatviewGptBody> {
  final ScrollController _scrollController = ScrollController();

  GlobalKey<FormState> formState =
      GlobalKey<FormState>(); //global key to ensure user enter the input
  final TextEditingController _userMessage =
      TextEditingController(); // to store the value of the user

  final model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: constants.kGemeniAPiKey); // open model and take api key
  final List<Message> _messages = []; // list of messages
  Future<void> sendMessage() async {
    final message = _userMessage.text;
    _userMessage.clear();
    setState(() {
      _messages
          .add(Message(isUser: true, message: message, date: DateTime.now()));
    });
    /*********** take the response from the gemeni model ************ */
    final content = [Content.text(message)];
    final response = await model.generateContent(content);
    /*********************** */
    setState(() {
      _messages.add(Message(
          isUser: false, message: response.text ?? "", date: DateTime.now()));
    });
    BlocProvider.of<ChatPageCubit>(context).sendMessage();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _userMessage.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
              controller: _scrollController,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return BlocBuilder<ChatPageCubit, ChatPageState>(
                  builder: (context, state) {
                    if (state is ChatPageLoading) {
                      return Messages(
                        isUser: message.isUser,
                        message: message.message,
                        date: DateFormat('HH:MM').format(message.date),
                      ).redacted(
                          context: context,
                          redact: true,
                          configuration: RedactedConfiguration(
                            animationDuration:
                                const Duration(milliseconds: 1000),
                          ));
                    } else {
                      return Messages(
                        isUser: message.isUser,
                        message: message.message,
                        date: DateFormat('HH:MM').format(message.date),
                      );
                    }
                  },
                );
              }),
        ),
        FadeInDown(
            duration: const Duration(milliseconds: 1600),
            child: CustomFloatingActionButton(
                scrollController: _scrollController)),
        BounceInDown(
          duration: const Duration(milliseconds: 1600),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
            child: Form(
              key: formState,
              child: Row(
                children: [
                  Expanded(child: CustomTextField(userMessage: _userMessage)),
                  MicroPhone(textToSpeechController: _userMessage),
                  Padding(
                      padding: const EdgeInsets.only(bottom: 5, left: 6),
                      child: BlocBuilder<ChatPageCubit, ChatPageState>(
                          builder: (context, state) {
                        if (state is ChatPageLoading) {
                          return Container();
                        } else {
                          return CustonButtonVaildate(
                            globalKey: formState,
                            sendMessage: sendMessage,
                          );
                        }
                      }))
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
