import 'package:api/core/constans/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/auth/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/custom_text.dart';
import 'package:api/shared/widgets/custom_text_form_filed.dart';
import 'package:api/shared/widgets/hungry_text.dart';
import 'package:flutter/material.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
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
                SizedBox(height: AppSizes.h40),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.r15),
                  child: Column(
                    children: [
                      CustomTextFormFiled(
                        controller: nameController,
                        // labelText: "Password",
                        hintText: "Enter Your Name",
                        prefixIcon: Icon(Icons.person),
                      ),
                      SizedBox(height: AppSizes.h20),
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
                      SizedBox(height: AppSizes.h20),
                      CustomTextFormFiled(
                        controller: confirmPasswordController,
                        // labelText: "Password",
                        hintText: "Enter Your Password",
                        isPassword: true,
                        prefixIcon: Icon(Icons.lock_outlined),
                        suffixIcon: Icon(Icons.visibility_outlined),
                      ),
                      SizedBox(height: AppSizes.h30),
                      CustomElevatedButton(text: "Sing Up",onPressed: (){
                        if(formKey.currentState!.validate()){
                          print("done sing up");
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
