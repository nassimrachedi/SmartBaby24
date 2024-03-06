import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:smartbaby/source/constant/colors.dart';
import 'package:smartbaby/source/constant/image_string.dart';
import 'package:smartbaby/source/constant/text.dart';
import 'package:smartbaby/source/model/on_boarding_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../controleur/on_boarding_controller.dart';
import '../choose_role/choose_your_role.dart';
import 'on_boarding_page_widget.dart';


class OnBoardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
  final obcontroller = OnBoardingController();
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          LiquidSwipe(
            pages: obcontroller.pages,
            liquidController: obcontroller.controller,
            slideIconWidget:Icon(Icons.arrow_back_ios) ,
            enableSideReveal: true,
            onPageChangeCallback: obcontroller.onPageChangedCallback,
          ),

          Positioned(
              bottom: 60.0,
              child: OutlinedButton(
                onPressed: () => obcontroller.animateToNextSlide(),
                  style: ElevatedButton.styleFrom(
                    side: const BorderSide(color: Colors.black26),
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(20.0),
                    backgroundColor : Colors.white,
                   ),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Color(0xff272727), shape: BoxShape.circle ),
                  child: Icon(Icons.arrow_forward_ios),
                  ),
              ),
          ),
          Positioned(
              top: 50,
              right: 20,
              child: TextButton(
                onPressed: () => Get.to(() =>const ChooseYourRole()), // modifyight pour l'insant akken mais ar tcluiqduidh af skip akemyawi ar la page de login
                child: const Text("Skip", style: TextStyle(color: Colors.black),),
          ),
          ),
          Obx(
              ()=> Positioned(
              bottom: 10,
                child:AnimatedSmoothIndicator(
                  count: 3,
                  activeIndex: obcontroller.currentPage.value,
                  effect: const WormEffect(
                    activeDotColor: Color(0xff272727),
                    dotHeight: 5.0,
                  ) ,
                )
            ),
          )
        ],
      ),
    );
  }


}
