import 'package:flutter/material.dart';
import 'package:smartbaby/source/constant/colors.dart';
import 'package:smartbaby/source/constant/text.dart';
import 'package:smartbaby/source/constant/sizes.dart';
import 'package:smartbaby/source/model/on_boarding_model.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    required this.model,
  });

  final OnBoardingModel model;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.all(tDefaultsize),
      color: model.bgColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image(image: AssetImage(model.image) , height: size.height * 0.5,),
          Column(
            children: [
              Text(model.title,
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w500,
                color: Colors.black,
                letterSpacing: 1.2,
                height: 1.5,
              ),
                textAlign: TextAlign.center,
              ),
              Text(model.subTitle, textAlign: TextAlign.center,),
            ],
          ),
          Text(model.counterText, style: Theme.of(context).textTheme.headline6,),
          SizedBox(height: 100,),
        ],
      ),
    );
  }
}
