import 'package:flutter/material.dart';

import '../../../../core/styels.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required TextEditingController userMessage,
  }) : _userMessage = userMessage;

  final TextEditingController _userMessage;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.isEmpty || value == '') {
          return 'Enter message';
        }
        return null;
      },
      controller: _userMessage,
      cursorColor: const Color(0xff3369FF),
      decoration: InputDecoration(
        fillColor: Colors.grey[100],
        filled: true,
        hintText: 'Write a message...',
        contentPadding: const EdgeInsets.only(left: 20),
        hintStyle: Styles.textStyle15Grey
            .copyWith(fontSize: 15, color: Colors.grey.shade500),
        enabledBorder: outlineInputBorder(foucsBorder: false),
        focusedBorder: outlineInputBorder(foucsBorder: true),
        focusedErrorBorder: outlineInputBorder(foucsBorder: false),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }
}

OutlineInputBorder outlineInputBorder({required bool foucsBorder}) {
  return OutlineInputBorder(
    borderSide: (foucsBorder) ? BorderSide.none : BorderSide.none,
    borderRadius: BorderRadius.circular(30),
  );
}
