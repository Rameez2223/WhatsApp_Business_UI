import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp_business/screens/MainScreens/Navbar/mainbar.dart';
import 'package:whatsapp_business/screens/MainScreens/chatScreen.dart';
import '../widgets/uihelper.dart';
import 'dart:io';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController nameControllar = TextEditingController();

  File? pickerImage;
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
                    text: 'Profile info',
                    height: 20,
                    color: const Color(0xff00A884),
                    fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 60,
            ),
            Center(
              child: UiHelper.customText(
                  text: 'Please provide your name and an optional',
                  height: 15,
                  fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 5,
            ),
            Center(
              child: UiHelper.customText(
                  text: 'profile photo',
                  height: 15,
                  fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 40,
            ),
            GestureDetector(
                onTap: (() => _bottomDrawer(context)),
                child: pickerImage == null
                    ? const CircleAvatar(
                        backgroundColor: Color(0XFFD9D9D9),
                        radius: 60,
                        child: Center(
                            child: Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.grey,
                        )))
                    : CircleAvatar(
                        radius: 60,
                        backgroundImage: FileImage(pickerImage!),
                      )),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                children: [
                  Expanded(
                      child: TextField(
                    controller: nameControllar,
                    decoration: const InputDecoration(
                      hintText: 'Type your name here',
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff05AA82)),
                      ),
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xff00A884))),
                    ),
                  )),
                  const SizedBox(
                    width: 5,
                  ),
                  Icon(
                    Icons.sentiment_satisfied_sharp,
                    size: 30,
                    color: Colors.grey.shade400,
                  )
                ],
              ),
            )
          ],
        ),
      ),
      floatingActionButton: UiHelper.customButtons(
          callback: () {
            Navigator.push(context,
                MaterialPageRoute(builder: ((context) => const MainBar())));
          },
          buttonName: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  _bottomDrawer(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: ((context) {
          return Container(
            height: 150,
            width: double.infinity,
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20))),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                        onPressed: () {
                          _pickImage(ImageSource.camera);
                        },
                        icon: const Icon(
                          Icons.camera_alt_outlined,
                          size: 54,
                          color: Colors.grey,
                        )),
                    IconButton(
                        onPressed: () {
                          _pickImage(ImageSource.gallery);
                        },
                        icon: const Icon(
                          Icons.image,
                          size: 54,
                          color: Colors.grey,
                        )),
                  ],
                )
              ],
            ),
          );
        }));
  }

  _pickImage(ImageSource imageSource) async {
    try {
      final photo = await ImagePicker().pickImage(source: imageSource);
      if (photo == null) return;
      final temp = File(photo.path);
      setState(() {
        pickerImage = temp;
      });
    } catch (ex) {
      return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(ex.toString()),
        backgroundColor: const Color(0xff05AA82),
      ));
    }
  }
}
