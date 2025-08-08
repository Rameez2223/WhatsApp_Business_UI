import 'package:flutter/material.dart';

class UiHelper {
  static customButtons(
      {required VoidCallback callback, required String buttonName}) {
    return SizedBox(
      width: 300,
      height: 45,
      child: ElevatedButton(
        onPressed: () {
          callback();
        },
        style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40))),
        child: Text(
          buttonName,
          style: const TextStyle(fontSize: 14, color: Color(0xffffffff)),
        ),
      ),
    );
  }

  static customText(
      {required String text,
      required double height,
      Color? color,
      FontWeight? fontWeight}) {
    return Text(
      text,
      style: TextStyle(
          fontSize: height,
          color: color ?? const Color(0xff5E5E5E),
          fontWeight: fontWeight),
    );
  }

  static otpCode(TextEditingController controller) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xffD9D9D9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(border: InputBorder.none),
        ),
      ),
    );
  }
}
