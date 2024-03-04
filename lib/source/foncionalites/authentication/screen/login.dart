
import 'package:flutter/material.dart';
import 'package:smartbaby/source/constant/image_string.dart';
import 'dart:ffi';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:smartbaby/constant/image_string.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/welcome/LoginFormWidget.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/welcome/SignIn/signup.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/welcome/loginHeader.dart';
class LoginScreen extends StatelessWidget{
  const LoginScreen ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(

      child:  Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LoginHeaderWidget(
                  size: size,
                ),
                const  LoginForm(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text("OR"),
                    const SizedBox(height: 10,),

                      SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        icon: const Image(image: AssetImage(googleIcon),width: 20.0,),
                        onPressed: (){},
                        label: Text("Sign In with google"))
                    ),
                    const SizedBox(height: 20,),
                    TextButton( onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpScreen()), // Replace YourLoginScreen with the actual class name for your login screen
                      );
                    },
                        child: const Text.rich(
                          TextSpan(
                            text: "Already have an account ? ",

                            children: const [
                              TextSpan(
                                text: "sign up",
                                style:  TextStyle(color: Colors.blue),
                              )
                            ]
                          ),

                        ),
                    ),
                  ],
                ),


              ],
            ),
          ),
        ),
      ),
  );
  }
}



