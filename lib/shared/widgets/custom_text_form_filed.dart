import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class CustomTextFormFiled extends StatefulWidget {
  const CustomTextFormFiled({
    super.key,
    required this.controller,
    required this.hintText,
    this.isPassword = false,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
  });

  final TextEditingController controller;

  final String hintText;
  final String? labelText;
  final bool isPassword;
  final Icon? prefixIcon;
  final Icon? suffixIcon;

  @override
  State<CustomTextFormFiled> createState() => _CustomTextFormFiledState();
}

class _CustomTextFormFiledState extends State<CustomTextFormFiled> {
  late bool _obscureText;

  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
  }

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorHeight: 20,
      cursorColor: AppColors.primary,
      cursorErrorColor: AppColors.error,
      obscureText: widget.isPassword,
      validator: (v) {
        if(v==null || v.isEmpty){
          return "Please Cheek Your ${widget.hintText}";
        }
        return null;
      },
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.isPassword
            ? GestureDetector(onTap: _toggle, child: widget.suffixIcon)
            : null,
        label: Text(
          widget.labelText ?? "",
          style: TextStyle(
            fontSize: AppSizes.r26,
            color: Colors.white,
            fontWeight: FontWeight.w300,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.r12),
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.r12),
          borderSide: BorderSide(color: Colors.white),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.r12),
          borderSide: BorderSide(color: Colors.red),
        ),
        hintText: widget.hintText,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
