import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  final void Function()? onPressed;
  const CustomIconButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: const EdgeInsets.all(15),
      icon: const Icon(
        Icons.image,
        color: Colors.white,
      ),
      onPressed: onPressed,
      iconSize: 18,
      style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Colors.grey[500])),
    );
  }
}
