import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/views/screens/loading_screen.dart';
import 'package:gofit_fitness_application/views/screens/signup_screen.dart';
import 'package:sizer/sizer.dart';
import '../../Controller/selection_controller.dart';
import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';
import 'forgot_password_screen.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FirebaseAuth auth = FirebaseAuth.instance;
  SelectionController controller = Get.put(SelectionController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
      ),
      body: Column(
        children: [
          Text(
            "Login to your Account",
            style: Theme.of(context).textTheme.headlineMedium,
          ).paddingSymmetric(horizontal: 10.w, vertical: 4.5.h),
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
                hintText: "Email",
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Obx((){
              return TextFormField(
                controller: passwordController,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.blackColor),
                obscureText: controller.isHidden.value?false:true,
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.lock,
                    color: AppColors.grayShade,
                  ).paddingOnly(left: 2.w),
                  suffixIcon:  GestureDetector(
                      onTap: (){
                        controller.isHidden.value = !controller.isHidden.value;
                      },
                      child: Icon(controller.isHidden.value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,color: AppColors.grayShade,)
                  ),
                  hintText: "Password",
                ),
              ).paddingOnly(top: 2.5.h);

            }),
          ),
          ContainerButton(text: "Sign in",
            onButtonTap: () async {
              controller.email.value = emailController.text.trim();
              controller.password.value = passwordController.text.trim();
              if (controller.email.value.isEmpty || controller.password.value.isEmpty) {
                Get.snackbar(
                  "Error",
                  "All fields are required",
                  backgroundColor: AppColors.red,
                  colorText: AppColors.whiteColor,
                );
                return;
              }
              try {
                await auth.signInWithEmailAndPassword(
                  email: controller.email.value,
                  password: controller.password.value,
                );

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LoadingScreen(),
                  ),
                );
              }
              on FirebaseAuthException catch (e) {
                String message = "";

                if (e.code == 'user-not-found') {
                  message = "No user found with this email";
                }

                else if (e.code == 'wrong-password') {
                  message = "Incorrect password";
                }

                else if (e.code == 'invalid-email') {
                  message = "Invalid email format";
                }

                else if (e.code == 'invalid-credential') {
                  message = "Invalid email or password";
                }

                else {
                  message = e.message ?? "Login failed";
                }

                Get.snackbar(
                  "Error",
                  message,
                  backgroundColor: AppColors.red,
                  colorText: AppColors.whiteColor,
                );
              }
            },
          ).paddingOnly(top: 5.h),
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPasswordScreen(),));
            },
            child: Text(
              "Forgot the password?",
              style: TextStyle(
                  color: AppColors.deepPurple,
                  fontSize: 11.sp,
                  fontFamily: "poppins regular",
                  fontWeight: FontWeight.w600),
            ).paddingSymmetric(vertical: 2.5.h),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account?",
                style: TextStyle(
                    color: AppColors.grayShade2,
                    fontSize: 11.sp,
                    fontFamily: "poppins regular",
                    fontWeight: FontWeight.w600),
              ),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupScreen()));

                },
                child: Text(
                  "Sign up",
                  style: TextStyle(
                      color: AppColors.deepPurple,
                      fontSize: 11.sp,
                      fontFamily: "poppins regular",
                      fontWeight: FontWeight.w600),
                ).paddingSymmetric(horizontal: 2.w),
              ),
            ],
          ).paddingSymmetric(vertical: 4.h),
        ],
      ),
    );
  }
}
