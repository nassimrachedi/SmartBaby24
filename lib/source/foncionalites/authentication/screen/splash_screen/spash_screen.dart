import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/state_manager.dart';
import 'package:smartbaby/source/constant/image_string.dart';
import 'package:smartbaby/source/constant/sizes.dart';
import 'package:smartbaby/source/constant/text.dart';
import 'package:smartbaby/source/foncionalites/authentication/controleur/splash_screen_controller.dart';



class SplashScreen extends StatelessWidget{
  SplashScreen ({Key? key}) : super(key: key);
  final splashScreenController =  Get.put(SplashScreenController());

  @override
  Widget build(BuildContext context){
    splashScreenController.startAnimation();
    return Scaffold(
      body: Stack(
        children: [
          Obx(() =>AnimatedPositioned(
               duration: const Duration(milliseconds: 1600),
               top: splashScreenController.animate.value ? 0 : -30,
               left: splashScreenController.animate.value ? 0 : -30,
               child: Image(image: AssetImage(Splashicone),),
            ),
         ),
          Obx(() => AnimatedPositioned(
            duration: const Duration(milliseconds: 1600),
            top:80,
            left: splashScreenController.animate.value ? tDefaultsize: -80,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 1600),
              opacity: splashScreenController.animate.value ? 1 : 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nomApp, style: Theme.of(context).textTheme.headline4,),
                ],
              ),
            ),
          ),
         ),


          Obx(() =>  AnimatedPositioned(
            duration: const Duration(milliseconds: 2400),
            bottom: splashScreenController.animate.value ? 100 : 0,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 2000),
              opacity: splashScreenController.animate.value ? 1 : 0,
              child: Image(image: AssetImage(splashImage)),
              )
             ),
          ),
          Obx(() => AnimatedPositioned(
            duration: const Duration(milliseconds: 2400),
            bottom: splashScreenController.animate.value ? 60 : 0,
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
          )
        ],
      ),
    );
  }


}