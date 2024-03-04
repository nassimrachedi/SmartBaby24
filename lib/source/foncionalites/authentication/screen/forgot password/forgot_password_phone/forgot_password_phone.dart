import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:smartbaby/source/constant/sizes.dart';

import '';
import '../../../../../constant/image_string.dart';
import '../../../../../constant/text.dart';
import '../../welcome/SignIn/FormHeader.dart';

class  ForgetPasswordPhoneScreen extends StatelessWidget {
  const  ForgetPasswordPhoneScreen({super.key});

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
                        image: forgetPasswordPhone ,
                        title: ForgetPasswordPhoneTitle ,
                        subtitle: ForgetPasswordPhoneSubTitle ,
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
                                  label: Text( ForgetPasswordPhoneTitle),
                                  hintText:  ForgetPasswordPhoneTitle,
                                  prefixIcon: Icon(Icons.mobile_friendly_rounded),
                                  border: OutlineInputBorder()),
                            ),
                            const SizedBox(
                              height: tFormHeight,
                            ),
                            SizedBox(width: double.infinity ,child: ElevatedButton(onPressed: (){}, child: const Text("Next")))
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
