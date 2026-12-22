import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/auth/view/login_view.dart';
import 'package:api/features/auth/widgets/custom_elevated_button_auth.dart';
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
        backgroundColor: AppColors.white,
        body: Center(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(height: AppSizes.h122),
                HungryText(isSignUp: true),
                SizedBox(height: AppSizes.h122),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(AppSizes.r22),
                      ),
                      color: AppColors.primary,
                    ),
                    child: Padding(
                      padding:  EdgeInsets.all(AppSizes.r12),
                      child: Column(
                        children: [
                          SizedBox(height: AppSizes.h30),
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
                          CustomElevatedButtonAuth(
                            frontColor: AppColors.white,
                            backColor: AppColors.primary,
                            text: "Sing Up",
                            onPressed: () {
                              if (formKey.currentState!.validate()) {}
                            },
                          ),
                          SizedBox(height: AppSizes.h20),
                          CustomElevatedButtonAuth(
                            text: "Go To Login ?",
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return LoginView();
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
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
