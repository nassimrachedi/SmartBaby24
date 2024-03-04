import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:smartbaby/source/foncionalites/authentication/screen/splash_screen/spash_screen.dart';
import 'package:smartbaby/source/outils/Theme/theme.dart';



void main() => runApp(const App());

class App extends StatelessWidget {
  const App({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: appTheme.lightTheme,
      darkTheme: appTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.leftToRightWithFade,
      transitionDuration: const Duration(milliseconds: 500),
      home: SplashScreen(),
    );
  }
}
