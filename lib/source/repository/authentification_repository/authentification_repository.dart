import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/welcome/welcomescreen.dart';
import 'package:smartbaby/source/foncionalites/dashboard/dashboard.dart';
import 'package:smartbaby/source/repository/authentification_repository/exceptions/signup_email_password_failure.dart';

class authenticationRepository extends GetxController{
  static authenticationRepository get instance => Get.find();

  final _auth = FirebaseAuth.instance;
  late final Rx<User?> firebaseUser;

  @override
  void onReady(){
    firebaseUser =Rx<User?> (_auth.currentUser);
    firebaseUser.bindStream(_auth.userChanges());
    ever(firebaseUser, _setInitialScreen);
    

  }

  _setInitialScreen(User? user) {
    user == null ? Get.offAll(()=> const WelcomeScreen()): Get.offAll(()=> const Dashboard());
  }


  void createUserWithEmailAndmotdepasse(String email, String password) async{
    try{
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      firebaseUser.value != null? Get.offAll(()=>const Dashboard()) : Get.to(()=> WelcomeScreen());
    } on FirebaseAuthException catch(e){
final ex = SignUpWithEmailANdpasswordfailure.code(e.code);
print('firebase auth exception - ${ex.message} ');
throw ex;
    } catch(_){
      const ex = SignUpWithEmailANdpasswordfailure();
      print('Exception - ${ex.message} ');
      throw ex;
    }
  }
  Future<void> logout() async => await _auth.signOut();
}

