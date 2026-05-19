import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:sizer/sizer.dart';

import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';

class ForgotPasswordScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        toolbarHeight: 10.h,
        leading: GestureDetector(
          onTap: (){
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back,
            size: 20.sp,
          ),
        ),
        title: Text(
          "Forgot Password",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 16.sp),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: TextFormField(
              controller: emailController,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.blackColor),
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.email,
                  color: AppColors.grayShade,
                ).paddingOnly(left: 2.w),
                hintText: "Enter your Email",
              ),
            ),
          ),
          ContainerButton(
            text: "Continue",
            width: 90.w,
            onButtonTap: () async {
              String email = emailController.text.trim();
              if (email.isEmpty) {
                Get.snackbar(
                  "Error",
                  "Please enter your email",
                  backgroundColor: AppColors.red,
                  colorText: AppColors.whiteColor,
                );
                return;
              }
              try {
                await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

                Get.defaultDialog(
                  title: "Email Sent",
                  titleStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 16.sp,fontWeight: FontWeight.w300),
                  middleText:
                  "Password reset link has been sent to your email.",
                  middleTextStyle: Theme.of(context).textTheme.bodyMedium,
                  textConfirm: "OK",
                  confirmTextColor: AppColors.whiteColor,
                  buttonColor: AppColors.deepPurple,
                  onConfirm: () {
                    Get.back();
                    Navigator.pop(context);
                  },
                );
              } on FirebaseAuthException catch (e) {
                String message = "";
                if (e.code == 'user-not-found') {
                  message = "No user found with this email";
                }
                else if (e.code == 'invalid-email') {
                  message = "Invalid email format";
                }
                else {
                  message = e.message ?? "Something went wrong";
                }
                Get.snackbar(
                  "Error",
                  message,
                  backgroundColor: AppColors.red,
                  colorText: AppColors.whiteColor,
                );
              }
            },
          ).paddingOnly(top: 4.h),
        ],
      ),
    );
  }
}
