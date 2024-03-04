import 'package:flutter/material.dart';

class FormHeaderWidget extends StatelessWidget {
  const FormHeaderWidget({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.heightBetween,

  });

  final String image, title , subtitle;
  final CrossAxisAlignment crossAxisAlignment ;
  final double? heightBetween ;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
          Image(
            image: AssetImage(image),
            height: size.height * 0.2,
          ),
        SizedBox(height: 20,),
        Text(title,  style: TextStyle(fontWeight: FontWeight.bold,
          fontSize: 20.0,),
          textAlign: TextAlign.center,
        ),
        Text(subtitle,  style: TextStyle(fontSize: 15.0,
        ),
          textAlign: TextAlign.center,
        ),

      ],
    );
  }
}
