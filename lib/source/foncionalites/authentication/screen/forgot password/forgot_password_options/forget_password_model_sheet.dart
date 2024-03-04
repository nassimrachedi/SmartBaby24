import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/forgot%20password/forgot_password_mail/forget_password_mail.dart';

import '../../../../../constant/sizes.dart';
import '../../../../../constant/text.dart';
import '../forgot_password_phone/forgot_password_phone.dart';
import 'forgetPassword_btn_widget.dart';

class ForgetPasswordScreen{
 static Future<dynamic> buildShowModalBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      builder: ( context)=>
          Container(
            padding: EdgeInsets.all(tDefaultsize),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Make Selection!",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                Text("Select one of the options given below to reset your password",
                  style: Theme.of(context).textTheme.bodyLarge,),
                const SizedBox(height: 20,),
                ForgetPasswordWidget(
                  btnIcon: Icons.mail_outline_rounded,
                  title: ForgetPasswordMailTitle  ,
                  subTitle: ForgetPasswordMailSubTitle,
                  onTap: () {
                    Navigator.pop(context);
                    Get.to(()=> const ForgetPasswordMailScreen());
                  },

                ),
                const SizedBox(height: 20),
                ForgetPasswordWidget(
                  btnIcon: Icons.mobile_friendly_rounded,
                  title: ForgetPasswordPhoneTitle ,
                  subTitle: ForgetPasswordPhoneSubTitle,
                  onTap: () {
                     Navigator.pop(context);
                     Get.to(()=> const ForgetPasswordPhoneScreen());
          },

                ),
              ],
            ),
          ),
    );
  }


}