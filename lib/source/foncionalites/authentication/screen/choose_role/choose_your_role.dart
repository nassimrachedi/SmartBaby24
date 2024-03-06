import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:smartbaby/source/constant/colors.dart';
import 'package:smartbaby/source/constant/sizes.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/login.dart';

import '../../../../constant/image_string.dart';
import '../../../../constant/text.dart';


class ChooseYourRole extends StatelessWidget {
  const ChooseYourRole({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(tDefaultsize),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image(image: AssetImage(ImageDeGarde) , height: height* 0.6,),
            Column(
              children: [
                Text(tChooseRoleText , style: Theme.of(context).textTheme.headline3?.copyWith(
                    fontWeight: FontWeight.bold),),
                Text("Are you", style: Theme.of(context).textTheme.bodyText1?.copyWith(
                  fontWeight: FontWeight.normal),
                  textAlign: TextAlign.center,),
              ],
            ),
            Row(
              children: [
                Expanded(child: OutlinedButton
                  (onPressed: () => Get.to(() =>const LoginScreen()),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(),
                      foregroundColor: Colors.pink,
                      side: BorderSide(color: Colors.pink ),
                      padding: EdgeInsets.symmetric(vertical: tButtonHeight),
                    ),
                    child: Text("Parent"))),
                SizedBox(width: 10.0,),


                Expanded(child: OutlinedButton(
                    onPressed: () => Get.to(() =>const LoginScreen()),
                    style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(),
                    foregroundColor: Colors.blue,
                    side: BorderSide(color: Colors.blue),
                     padding: EdgeInsets.symmetric(vertical: tButtonHeight),
                     ),
                     child: Text("Doctor")
                )
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
