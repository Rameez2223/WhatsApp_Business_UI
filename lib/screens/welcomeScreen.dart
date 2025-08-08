import 'package:flutter/material.dart';
import 'package:whatsapp_business/screens/loginScreen.dart';
import 'package:whatsapp_business/widgets/uihelper.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset('assets/images/background.png')),
          const SizedBox(
            height: 30,
          ),
          UiHelper.customText(
              text: 'Welcome to WhatsApp',
              height: 24,
              color: const Color(0xff000000)),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.customText(
                text: 'Read out',
                height: 14,
              ),
              UiHelper.customText(
                  text: ' Privacy Policy.',
                  height: 14,
                  color: const Color(0xff0C42CC)),
              UiHelper.customText(
                text: ' Tap "Agree and continue"',
                height: 14,
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.customText(
                text: '  to accept the',
                height: 14,
              ),
              UiHelper.customText(
                  text: ' Teams of Service.',
                  height: 14,
                  color: const Color(0xff0C42CC)),
            ],
          )
        ],
      ),
      floatingActionButton: UiHelper.customButtons(
          callback: () {
            Navigator.push(context,
                MaterialPageRoute(builder: ((context) => const LoginScreen())));
          },
          buttonName: 'Agree and continue'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
