import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:smartbaby/source/constant/sizes.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/welcome/SignIn/sign_up_form_widget.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/welcome/loginHeader.dart';
import '../../../../../constant/image_string.dart';
import '../../../../../constant/text.dart';
import 'SignUpHeader.dart';


class SignUpScreen  extends StatelessWidget {
  const SignUpScreen ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return  SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(tDefaultsize),
            child: Column(
              children: [
                const SignUpHeaderWidget(
                  image: SignInScreenImage,
                  title: SignUpTitle,
                  subtitle: SignUpSubTitle,
                ),
                SignUpFormWidget(),
                Column(
                  children: [
                    const Text("OR"),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        icon: const Image(image: AssetImage(googleIcon),width: 20.0,),
                        onPressed: (){},
                        label: Text("Sign In with google".toUpperCase()),
                      ),
                    ),
                    TextButton(onPressed: (){},
                        child:  Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: "Already have an account ? "),
                                TextSpan(text: "Login"),
                              ]
                        ),
                    ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

