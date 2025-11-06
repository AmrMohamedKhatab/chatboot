import 'package:flutter/material.dart';

class CustonButtonVaildate extends StatelessWidget {
  final GlobalKey<FormState> globalKey;
  final Function() sendMessage;

  const CustonButtonVaildate(
      {super.key, required this.globalKey, required this.sendMessage});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: const EdgeInsets.all(15),
      iconSize: 18,
      style: const ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Color(0xff3369FF))),
      icon: const Icon(
        Icons.send,
        color: Colors.white,
      ),
      onPressed: () {
        if (globalKey.currentState!.validate()) {
          sendMessage();
        }
      },
    );
  }
}
