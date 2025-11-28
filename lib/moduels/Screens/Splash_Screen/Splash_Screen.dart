import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:news/moduels/Screens/Home_Screen/Home_Screen.dart';
import 'package:news/main.dart';
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: ZoomIn(
              duration: Duration(seconds: 3),
              child: Center(child: Image.asset('assets/images/splash_Img1.png')))),
          FadeInUp(
              delay: Duration(seconds: 2),
              onFinish: (direction) {
                Future.delayed(Duration(seconds: 3));
                Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => HomeScreen()));
    }, child: Center(child: Image.asset('assets/images/splash_Img2.png',width: 214,))),
        ],
      ),
    );
  }
}
