import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:smartbaby/source/constant/sizes.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/forgot%20password/forgot_password_otp/otp_screen.dart';

import '';
import '../../../../../constant/image_string.dart';
import '../../../../../constant/text.dart';
import '../../welcome/SignIn/FormHeader.dart';

class  ForgetPasswordMailScreen extends StatelessWidget {
  const  ForgetPasswordMailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return 
      SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(tDefaultsize),
              child: Column(
                children: [
                  SizedBox(height: tDefaultsize * 4,),
                  Center(
                    child:
                    FormHeaderWidget (
                      image: forgetPasswordEmail ,
                      title: ForgetPasswordMailTitle ,
                      subtitle: ForgetPasswordMailSubTitle ,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      heightBetween: 40,
                    ),
                  ),
                  const SizedBox(
                    height: tFormHeight,
                  ),
                  Form(
                      child: Column(
                        children: [
                          TextFormField(
                            decoration: InputDecoration(
                              label: Text( ForgetPasswordMailTitle),
                              hintText:  ForgetPasswordMailTitle,
                              prefixIcon: Icon(Icons.mail_outline_rounded),
                              border: OutlineInputBorder(),),
                            ),
                          const SizedBox(
                            height: tFormHeight,
                          ),
                          SizedBox(width: double.infinity ,child: ElevatedButton(onPressed: (){
                            Get.to(() => const OTPScreen());
                          },
                              child: const Text("Next")))
                        ],
                  )
                  )
                ],
              ),
            ),
          )
            ),
      );
  }
}
