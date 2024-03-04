import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smartbaby/source/constant/sizes.dart';

import '../../../../constant/text.dart';
import '../forgot password/forgot_password_options/forgetPassword_btn_widget.dart';
import '../forgot password/forgot_password_options/forget_password_model_sheet.dart';


class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person_outline_outlined),
                  labelText: "E-mail",
                  hintText: "E-mail",
                  border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10,),
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.fingerprint),
                labelText: "Password",
                hintText: "Password",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(onPressed: null,
                    icon: Icon(Icons.remove_red_eye_sharp)),
              ),
            ),

            const SizedBox(height: 10,),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  ForgetPasswordScreen.buildShowModalBottomSheet(context);
                },
                child: const Text("Forget Password ?"),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: () {},
                  child: Text("Login".toUpperCase()
                  )
              ),
            ),
          ],
        ),
      ),
    );
  }
}