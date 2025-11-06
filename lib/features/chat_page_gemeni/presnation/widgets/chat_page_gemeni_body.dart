import 'dart:io';
import 'dart:typed_data';
import 'package:animate_do/animate_do.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:image_picker/image_picker.dart';
import 'package:svg_flutter/svg_flutter.dart';
import '../../../../core/speech_to_text.dart';

class ChatPageGemeniBody extends StatefulWidget {
  const ChatPageGemeniBody({super.key});

  @override
  State<ChatPageGemeniBody> createState() => _ChatPageGemeniBodyState();
}

class _ChatPageGemeniBodyState extends State<ChatPageGemeniBody> {
  TextEditingController textEditingController = TextEditingController();

  final Gemini gemini = Gemini.instance;
  ChatUser currentUser = ChatUser(
    id: '0',
    firstName: 'omar',
  );

  ChatUser gemeniUser = ChatUser(
    id: '1',
    firstName: 'gemeni',
    profileImage: 'assets/chat-gpt.png',
  );
  List<ChatMessage> messages = [];

  @override
  Widget build(BuildContext context) {
    return BuildUI();
  }

  Widget BuildUI() {
    return BounceInDown(
      duration: const Duration(milliseconds: 1600),
      child: DashChat(
          messageOptions: MessageOptions(
            showCurrentUserAvatar: true,
            avatarBuilder: (p0, onPressAvatar, onLongPressAvatar) {
              if (p0 == currentUser) {
                return Padding(
                  padding: const EdgeInsets.only(left: 4, right: 3),
                  child: Image.asset(
                    width: 20,
                    height: 20,
                    fit: BoxFit.cover,
                    'assets/user.jpg',
                  ),
                );
              } else {
                return Padding(
                  padding: const EdgeInsets.only(left: 3, right: 4),
                  child: SvgPicture.asset(
                    'assets/65e571eeb9254-Google-Gemini.svg',
                    fit: BoxFit.cover,
                    width: 20,
                    height: 20,
                  ),
                );
              }
            },
            currentUserContainerColor: Colors.blue[800],
          ),
          inputOptions: InputOptions(
              inputMaxLines: 6,
              textController: textEditingController,
              sendButtonBuilder: (send) {
                return Container(
                  margin: const EdgeInsets.only(left: 5),
                  alignment: Alignment.center,
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: const Color(0xff3369FF)),
                  child: IconButton(
                      onPressed: send,
                      icon: const Icon(
                        size: 18,
                        Icons.send,
                        color: Colors.white,
                      )),
                );
              },
              cursorStyle: const CursorStyle(color: Color(0xff3369FF)),
              trailing: [
                MicroPhone(
                  textToSpeechController: textEditingController,
                ),
                const SizedBox(
                  width: 2,
                ),
                Container(
                  alignment: Alignment.center,
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: const Color(0xff3369FF)),
                  child: IconButton(
                      onPressed: sendMediaMessage,
                      icon: const Icon(
                        size: 18,
                        Icons.image,
                        color: Colors.white,
                      )),
                )
              ]),
          currentUser: currentUser,
          onSend: sendMessage,
          messages: messages),
    );
  }

  void sendMediaMessage() async {
    ImagePicker imagePicker = ImagePicker();
    XFile? file = await imagePicker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      ChatMessage message = ChatMessage(
        user: currentUser,
        createdAt: DateTime.now(),
        text: textEditingController.text,
        medias: [
          ChatMedia(url: file.path, fileName: "", type: MediaType.image)
        ],
      );
      sendMessage(message);
    }
  }

  sendMessage(ChatMessage chatMessage) {
    setState(() {
      messages.insert(0, chatMessage);
    });
    try {
      String question = chatMessage.text;
      List<Uint8List>? images;
      if (chatMessage.medias?.isNotEmpty ?? false) {
        images = [
          File(chatMessage.medias!.first.url).readAsBytesSync(),
        ];
      }
      gemini.streamGenerateContent(question, images: images).listen((event) {
        ChatMessage? lastMessage = messages.firstOrNull;
        if (lastMessage != null && lastMessage.user == gemeniUser) {
          lastMessage = messages.removeAt(0);
          String response = event.content?.parts?.fold(
                  "", (previous, current) => "$previous ${current.text}") ??
              "";
          lastMessage.text += response;
          setState(() {
            messages.insert(0, lastMessage!);
          });
        } else {
          String response = event.content?.parts?.fold(
                  "", (previous, current) => "$previous ${current.text}") ??
              "";
          ChatMessage message = ChatMessage(
            user: gemeniUser,
            createdAt: DateTime.now(),
            text: response,
          );
          setState(() {
            messages.insert(0, message);
          });
        }
      });
    } catch (e) {
      print(e);
    }
  }
}
