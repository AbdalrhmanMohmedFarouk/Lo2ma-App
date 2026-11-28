import 'package:api/core/constans/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/auth/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/custom_text.dart';
import 'package:api/shared/widgets/custom_text_form_filed.dart';
import 'package:api/shared/widgets/hungry_text.dart';
import 'package:flutter/material.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> formKey=GlobalKey<FormState>();
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(height: AppSizes.h100),
                HungryText(),
                CustomText(
                  text: "Welcome Back, Discover The Fast Food",
                  color: AppColors.white,
                  size: 13,
                  weight: FontWeight.w500,
                ),
                SizedBox(height: AppSizes.h40),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.r15),
                  child: Column(
                    children: [
                      CustomTextFormFiled(
                        controller: emailController,
                        // labelText: "Email",
                        hintText: "Enter Your Email",
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      SizedBox(height: AppSizes.h20),
                      CustomTextFormFiled(
                        controller: passwordController,
                        // labelText: "Password",
                        hintText: "Enter Your Password",
                        isPassword: true,
                        prefixIcon: Icon(Icons.lock_outlined),
                        suffixIcon: Icon(Icons.visibility_outlined),
                      ),
                      SizedBox(height: AppSizes.h30),
                      CustomElevatedButton(text: "Login",onPressed: (){
                        if(formKey.currentState!.validate()){
                          print('done login');
                        }
                      },)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
