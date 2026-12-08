import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class CustomRow extends StatelessWidget {
  const CustomRow({
    super.key,
    required this.text,
    this.price,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.anotherText,
  });

  final String text;
  final String? price;
  final String? anotherText;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.w8),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              color: color ?? Color(0xFF7D7D7D),
              fontSize: fontSize ?? AppSizes.f18,
              fontFamily: "Roboto",
              fontWeight: fontWeight ?? FontWeight.w400,
            ),
          ),
          Text(
            anotherText ??
                "\$"
                    "$price",
            style: TextStyle(
              color: color ?? Color(0xFF7D7D7D),
              fontSize: fontSize ?? AppSizes.f18,
              fontWeight: fontWeight ?? FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
