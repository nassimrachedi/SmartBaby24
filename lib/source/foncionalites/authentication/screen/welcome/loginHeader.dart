import 'package:flutter/material.dart';

import '../../../../constant/image_string.dart';

class LoginHeaderWidget extends StatelessWidget {
  const LoginHeaderWidget({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(image: AssetImage(tWelcomeScreenImage),
            height: size.height * 0.3),
        Text("bienvenue sur la page de login "),
        Text("login sub titre"),

      ],
    );
  }
}
