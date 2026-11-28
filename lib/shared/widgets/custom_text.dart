import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    required this.color,
    required this.size,
    required this.weight,
    this.fontFamily
  });
  final String? fontFamily ;
  final String text;
  final Color color;
  final double size;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    return Text(

      text,
      style: TextStyle(fontFamily:fontFamily ,fontSize: size.sp, fontWeight: weight, color: color),
    );
  }
}
