import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/welcome/welcomescreen.dart';
import '../screen/choose_role/choose_your_role.dart';
import '../screen/login.dart';
import '../screen/on_boarding/on_boarding_screen.dart';
import '../screen/welcome/SignIn/signup.dart';


class SplashScreenController extends GetxController{
  static SplashScreenController get find => Get.find();
  RxBool animate= false.obs ;

  Future startAnimation() async{
    await Future.delayed(Duration(milliseconds: 500 ));
    animate.value = true;
    await Future.delayed(Duration(milliseconds: 5000 ));
    Get.to(OnBoardingScreen());
  }
}