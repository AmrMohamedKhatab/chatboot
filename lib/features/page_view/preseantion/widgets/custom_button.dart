import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../../../core/images.dart';
import '../../../../core/styels.dart';

class CustomButton extends StatelessWidget {
  final void Function()? onPressed;
  final String textButton;
  const CustomButton(
      {super.key, required this.onPressed, required this.textButton});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.only(left: 126.5, top: 15, bottom: 15),
        color: const Color(0xff3369FF),
        onPressed: onPressed,
        child: Row(
          children: [
            const SizedBox(
              width: 20,
            ),
            Text(
              textButton,
              style: Styles.textStyle19boldBlack.copyWith(color: Colors.white),
            ),
            Padding(
                padding: const EdgeInsets.only(left: 82.5),
                child: SvgPicture.asset(Images.arrowRight)),
          ],
        ));
  }
}
