import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class CustomTextFiled extends StatelessWidget {
  const CustomTextFiled({super.key, required this.searchController});
final TextEditingController searchController;
  @override
  Widget build(BuildContext context) {
    return  Material(
      borderRadius: BorderRadius.circular(AppSizes.r30),
      elevation: 10,
      shadowColor: Colors.grey,
      child: TextField(
        controller: searchController,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.fromLTRB(
            AppSizes.w25,
            AppSizes.h18,
            AppSizes.w28,
            AppSizes.h14,
          ),
          prefixIcon: Icon(
            Icons.search_outlined,
            size: AppSizes.r28,
            color: const Color(0xFF3C2F2F),
          ),
          hint: Text(
            "Search",
            style: TextStyle(
              fontFamily: "Roboto",
              fontSize: AppSizes.f18,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF3C2F2F),
            ),
          ),
          enabled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.r8),
            borderSide: const BorderSide(color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.r8),
            borderSide: const BorderSide(color: Colors.white),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.r8),
            borderSide: BorderSide(color: AppColors.error),
          ),
        ),
      ),
    );
  }
}
