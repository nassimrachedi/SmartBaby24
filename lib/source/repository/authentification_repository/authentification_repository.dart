import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/welcome/welcomescreen.dart';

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
    } on FirebaseAuthException catch(e){

    } catch(_){}
  }
  Future<void> logout() async => await _auth.signOut();
}

