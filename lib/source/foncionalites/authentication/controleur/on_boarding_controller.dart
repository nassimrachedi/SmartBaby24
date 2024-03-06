import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:liquid_swipe/PageHelpers/LiquidController.dart';

import '../../../constant/colors.dart';
import '../../../constant/image_string.dart';
import '../../../constant/text.dart';
import '../../../model/on_boarding_model.dart';
import '../screen/choose_role/choose_your_role.dart';
import '../screen/on_boarding/on_boarding_page_widget.dart';



class OnBoardingController extends GetxController{
  final controller = LiquidController();
  RxInt currentPage= 0.obs;
  final pages = [
    OnBoardingPage(
      model: OnBoardingModel(
        image: OnBordingImage1,
        title: tOnBoardingTitle1,
        subTitle: tOnBoardingSubTitle1,
        counterText: tOnBoardingCounter1,
        bgColor: OnboardingColor1,

      ),
    ),
    OnBoardingPage(
      model: OnBoardingModel(
        image: OnBordingImage2,
        title: tOnBoardingTitle2,
        subTitle: tOnBoardingSubTitle2,
        counterText: tOnBoardingCounter2,
        bgColor: OnboardingColor2,

      ),
    ),
    OnBoardingPage(
      model: OnBoardingModel(
        image: OnBordingImage3,
        title: tOnBoardingTitle3,
        subTitle: tOnBoardingSubTitle3,
        counterText: tOnBoardingCounter3,
        bgColor: OnboardingColor3,

      ),
    ),
  ];


     Skip()=> controller.jumpToPage(page: 2) ;
     animateToNextSlide(){
       int nextpage = controller.currentPage + 1;
       controller.animateToPage(page: nextpage);
     }
     onPageChangedCallback( int activePageIndex) => currentPage.value = activePageIndex;






}