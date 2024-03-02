import 'package:flutter/material.dart';
import 'package:smartbaby/source/constant/image_string.dart';
import 'package:smartbaby/source/constant/sizes.dart';
import 'package:smartbaby/source/constant/text.dart';


class SplashScreen extends StatelessWidget{
  const SplashScreen ({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Stack(
        children: [
         Positioned(
             top:0,
             left:0,
             child: Image(
               image: AssetImage(Splashicone),
             ),
         ),
        Positioned(
          top:80,
          left: tDefaultsize,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(nomApp, style: Theme.of(context).textTheme.headline4,),
            ],
          ),
        ),

      const  Positioned(
          bottom: 40,
          child: Image(image: AssetImage(splashImage)),
         ),
          Positioned(
            bottom: 40,
            right: tDefaultsize,
            child:Container(
              width: 30,
              height:30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Color(0xFFFFE400),
              ) ,
            ),

          )
        ],
      ),
    );
  }
}