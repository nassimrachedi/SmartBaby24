import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smartbaby/source/constant/colors.dart';
import '../../../../../constant/sizes.dart';


class SignUpFormWidget extends StatelessWidget {
  const SignUpFormWidget({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: tFormHeight-10),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              decoration: const InputDecoration(
                label: Text("Full Name "),
                prefixIcon: Icon(Icons.person_outline_rounded, color:color1),
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color:color1),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 2.0 ,color:color1)
                ),
              ),
            ),
            SizedBox(height: tFormHeight-20,),
            TextFormField(
              decoration: const InputDecoration(
                label: Text("E-Mail"),
                prefixIcon: Icon(Icons.person_outline_rounded, color:color1),
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color:color1),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 2.0 ,color: color1)
                ),
              ),
            ),
            SizedBox(height: tFormHeight-20,),
            TextFormField(
              decoration: const InputDecoration(
                label: Text("Phone Number"),
                prefixIcon: Icon(Icons.person_outline_rounded, color:color1),
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color:color1 ),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 2.0 ,color:color1)
                ),
              ),
            ),
            SizedBox(height: tFormHeight-20,),
            TextFormField(
              decoration: const InputDecoration(
                label: Text("Password "),
                prefixIcon: Icon(Icons.person_outline_rounded, color:color1),
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color:color1),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 2.0 ,color: color1)
                ),
              ),
            ),
            SizedBox(height: tFormHeight-10,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: (){},
                  child: Text("SignUp".toUpperCase())
              ),
            )
          ],
        ),
      ),
    );
  }
}