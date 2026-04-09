import 'dart:async';
import 'package:flutter/material.dart';
import 'package:think_ai/screens/sign_in.dart';
import 'package:think_ai/widgets/image_utils.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(
      Duration(seconds: 6),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignIn()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageUtils.backgroundImage),
            fit: BoxFit.fill,
          ),
        ),
        child: Center(
          child: Image(
            image: AssetImage(ImageUtils.splashAi),
            height: 250,
            width: 200,
          ),
        ),
      ),
    );
  }
}