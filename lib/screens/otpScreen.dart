import 'package:flutter/material.dart';
import 'package:whatsapp_business/screens/loginScreen.dart';
import 'package:whatsapp_business/screens/profileScreen.dart';
import 'package:whatsapp_business/widgets/uihelper.dart';

class OtpScreen extends StatefulWidget {
  String phoneNumber;
  OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  TextEditingController otp1con = TextEditingController();
  TextEditingController otp2con = TextEditingController();
  TextEditingController otp3con = TextEditingController();
  TextEditingController otp4con = TextEditingController();
  TextEditingController otp5con = TextEditingController();
  TextEditingController otp6con = TextEditingController();
  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            Center(
              child: UiHelper.customText(
                  text: 'Verifying your number',
                  height: 20,
                  color: const Color(0xff00A884),
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 60,
            ),
            Center(
              child: UiHelper.customText(
                  text: 'You’ve tried to register +92${widget.phoneNumber}',
                  height: 15,
                  fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 5,
            ),
            Center(
              child: UiHelper.customText(
                  text: 'recently. Wait before requesting an sms or a call',
                  height: 15,
                  fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: UiHelper.customText(
                      text: 'with your code.',
                      height: 16,
                      fontWeight: FontWeight.w400),
                ),
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ButtonStyle(
                      padding: MaterialStateProperty.all(EdgeInsets.zero),
                      minimumSize: MaterialStateProperty.all(const Size(0, 0)),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: UiHelper.customText(
                        text: ' Wrong number?',
                        height: 16,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff00A884)))
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  UiHelper.otpCode(otp1con),
                  UiHelper.otpCode(otp2con),
                  UiHelper.otpCode(otp3con),
                  UiHelper.otpCode(otp4con),
                  UiHelper.otpCode(otp5con),
                  UiHelper.otpCode(otp6con),
                ],
              ),
            ),
            const SizedBox(
              height: 70,
            ),
            UiHelper.customText(
                text: 'Didn’t receive code?',
                height: 16,
                color: const Color(0xff00A884))
          ],
        ),
      ),
      floatingActionButton: UiHelper.customButtons(
          callback: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: ((context) => const ProfileScreen())));
          },
          buttonName: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
