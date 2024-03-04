import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smartbaby/source/constant/sizes.dart';
import 'package:smartbaby/source/constant/text.dart';

class OTPScreen extends StatelessWidget {
  const OTPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(tDefaultsize),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(OtpTitle, style: GoogleFonts.montserrat(
              fontWeight: FontWeight.bold,
              fontSize: 80,
            )),
            Text(OtpSubTitle , style: Theme.of(context).textTheme.headline6,),
            const SizedBox(height: 40,),
            Text(OtpMessage + "admin@gmail.com", textAlign: TextAlign.center,),
            const SizedBox(height: 20,),
            OtpTextField(
              numberOfFields: 6,
              fillColor: Colors.black.withOpacity(0.1),
              filled: true,
              onSubmit: (code) {print("OTP is => $code");
                                },
            ),
            const SizedBox(height: 20,),
            SizedBox(width: double.infinity ,child: ElevatedButton(onPressed: (){}, child: const Text("Next"))),
          ],
        ),
      ),
    );
  }
}
