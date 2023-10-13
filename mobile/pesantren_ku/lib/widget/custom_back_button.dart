import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';

class ButtonBack extends StatelessWidget {
  const ButtonBack({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      splashColor: Colors.transparent,
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(
        Icons.keyboard_arrow_left_rounded,
        size: 35,
        color: ConfigColor.colorWhite,
      ),
    );
  }
}

class ButtonBack1 extends StatelessWidget {
  const ButtonBack1({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      splashColor: Colors.transparent,
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(
        Icons.keyboard_arrow_left_rounded,
        size: 35,
        color: ConfigColor.colorBlack,
      ),
    );
  }
}
