import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Hungry?",
              style: TextStyle(
                fontFamily: "LuckiestGuy",
                fontSize: AppSizes.f50,
                fontWeight: FontWeight.w400,
                color: AppColors.primary,
              ),
            ),
            SizedBox(
              height: AppSizes.h60,
              width: AppSizes.w60,
              child: CircleAvatar(
                radius: AppSizes.r90,
                backgroundColor: Colors.transparent,
                child: Image.asset("assets/images/image 1.png"),

              ),
            ),
          ],
        ),
        Text(
          "Hello, Rich Sonic",
          style: TextStyle(
            fontFamily: "Poppins",
            fontSize: AppSizes.f18,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6A6A6A),
          ),
        ),

      ],
    );
  }
}
