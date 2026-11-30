import 'package:flutter/material.dart';

class CustomTextProduct extends StatelessWidget {
  const CustomTextProduct({super.key, required this.text, required this.fontSize, required this.color});
    final String text;
    final double fontSize;
    final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: "Roboto",
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
}
