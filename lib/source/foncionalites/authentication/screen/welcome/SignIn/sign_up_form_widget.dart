import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartbaby/source/constant/colors.dart';
import 'package:smartbaby/source/foncionalites/authentication/controleur/SignUp_controler.dart';
import '../../../../../constant/sizes.dart';


class SignUpFormWidget extends StatelessWidget {
  const SignUpFormWidget({
    super.key,
  });
  @override
  Widget build(BuildContext context) {

    final controller = Get.put(SignUpController());
    final _formKey = GlobalKey<FormState>();
    return Container(
      padding: const EdgeInsets.symmetric(vertical: tFormHeight-25),

      child: Form(
        key: _formKey,
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: controller.FullName,
              decoration: const InputDecoration(
                label: Text("Full Name "),
                prefixIcon: Icon(Icons.person_outline_rounded),
                border: OutlineInputBorder()),
            ),
            SizedBox(height: tFormHeight-20,),
            TextFormField(
              controller: controller.email ,
              decoration: const InputDecoration(
                label: Text("E-Mail"),
                prefixIcon: Icon(Icons.person_outline_rounded),
                 border: OutlineInputBorder()),
            ),
            SizedBox(height: tFormHeight-20,),
            TextFormField(
              controller: controller.phoneNo,
              decoration: const InputDecoration(
                label: Text("Phone Number"),
                prefixIcon: Icon(Icons.person_outline_rounded),
                  border: OutlineInputBorder()),
            ),
            SizedBox(height: tFormHeight-20,),
            TextFormField(
              controller: controller.password,
              decoration: const InputDecoration(
                label: Text("Password "),
                prefixIcon: Icon(Icons.person_outline_rounded),
                 border: OutlineInputBorder()),
            ),
            SizedBox(height: tFormHeight-10,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: (){
                    if(_formKey.currentState!.validate()){
                     SignUpController.instance.registerUser(controller.email.text.trim(),controller.password.text.trim())
                    }
                  },
                  child: Text("SignUp".toUpperCase())
              ),
            )
          ],
        ),
      ),
    );
  }
}