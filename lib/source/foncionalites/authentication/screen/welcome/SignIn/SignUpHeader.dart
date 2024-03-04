import 'package:flutter/material.dart';

class SignUpHeaderWidget extends StatelessWidget {
  const SignUpHeaderWidget({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle

  });

  final String image, title , subtitle;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(image: AssetImage(image),
            height: size.height * 0.2),
        Text(title,  style: TextStyle(fontWeight: FontWeight.bold,
          fontSize: 20.0,)),
        Text(subtitle,  style: TextStyle(fontSize: 15.0,)),

      ],
    );
  }
}
