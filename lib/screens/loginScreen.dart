import 'package:flutter/material.dart';
import 'package:whatsapp_business/widgets/uihelper.dart';
import 'otpScreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController numberControllar = TextEditingController();
  String selectedCountry = 'Pakistan';
  List<String> countries = ['Pakistan', 'India', 'America', 'China'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            Center(
                child: UiHelper.customText(
                    text: 'Enter your phone number',
                    height: 20,
                    color: const Color(0xff00A884),
                    fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 60,
            ),
            Center(
              child: UiHelper.customText(
                  text: 'WhatsApp will need to verify your phone',
                  height: 18,
                  fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 5,
            ),
            Center(
              child: UiHelper.customText(
                  text: 'number. Carrier charges may apply.',
                  height: 18,
                  fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 5,
            ),
            Center(
              child: UiHelper.customText(
                  text: 'What’s my number?',
                  height: 18,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff00A884)),
            ),
            const SizedBox(
              height: 60,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 75),
              child: DropdownButtonFormField(
                  items: countries.map((String country) {
                    return DropdownMenuItem(
                      value: country,
                      child: Text(
                        country,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCountry = (value)!;
                    });
                  },
                  value: selectedCountry,
                  decoration: const InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff00A884))),
                    focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff00A884))),
                  )),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 75),
              child: Row(
                children: [
                  const SizedBox(
                    width: 40,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          hintText: '+92',
                          border: UnderlineInputBorder(
                              borderSide: BorderSide(
                            color: Color(0xff00A884),
                          )),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff00A884))),
                          enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: Color(0xff00A884)))),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: TextField(
                      controller: numberControllar,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          border: UnderlineInputBorder(
                              borderSide: BorderSide(
                            color: Color(0xff00A884),
                          )),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff00A884))),
                          enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: Color(0xff00A884)))),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
      floatingActionButton: UiHelper.customButtons(
          callback: () {
            login(numberControllar.text.toString());
          },
          buttonName: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  login(String phoneNumber) {
    if (phoneNumber == '') {
      return ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Please  enter your phone number',
          textAlign: TextAlign.center,
        ),
        backgroundColor: Color.fromARGB(255, 244, 21, 5),
      ));
    } else {
      Navigator.push(context,
          MaterialPageRoute(builder: ((context) =>  OtpScreen(phoneNumber: phoneNumber ))));
    }
  }
}
