import 'dart:async';
import 'package:flutter/material.dart';
import 'package:whatsapp_business/screens/welcomeScreen.dart';
import 'package:whatsapp_business/widgets/uihelper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: ((context) => const WelcomeScreen())));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset('assets/images/logo.png')),
          const SizedBox(
            height: 20,
          ),
          UiHelper.customText(
              text: 'WhatsApp',
              height: 22,
              color: const Color(0xff000000),
              fontWeight: FontWeight.bold)
        ],
      ),
    );
  }
}
