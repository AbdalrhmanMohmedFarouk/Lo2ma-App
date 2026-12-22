import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';


class CustomElevatedButtonAuth extends StatelessWidget {
  const CustomElevatedButtonAuth({super.key, required this.text, this.onPressed,  this.backColor=Colors.white,  this.frontColor=Colors.black});
  final String text;
  final Function()? onPressed;
  final Color backColor;
  final Color frontColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backColor,
        foregroundColor: frontColor,
        side: BorderSide(
          color: frontColor
        ),
        minimumSize: Size(
          AppSizes.h360,
          AppSizes.w45,
        ),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.r12),
        ),
        textStyle:  TextStyle(
          fontSize: AppSizes.f18,
          fontWeight: FontWeight.w600,
        ),
      ),
      onPressed: () {},
      child:  Text(text),
    );
  }
}
