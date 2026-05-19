import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/views/screens/select_gender_screen.dart';
import 'package:gofit_fitness_application/views/screens/signin_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sizer/sizer.dart';
import '../../Controller/selection_controller.dart';
import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final TextEditingController nameController = TextEditingController();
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
            "Create your Account",
            style: Theme.of(context).textTheme.headlineMedium,
          ).paddingSymmetric(horizontal: 10.w, vertical: 5.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: TextFormField(
              controller: nameController,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.blackColor),
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.person,
                  color: AppColors.grayShade,
                ).paddingOnly(left: 2.w),
                hintText: "Name",
              ),
            ),
          ),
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
          ).paddingOnly(top: 2.5.h),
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
                          : Icons.visibility_off_outlined,color: AppColors.grayShade)
                  ),
                  hintText: "Password",
                ),
              ).paddingOnly(top: 2.5.h);

            }),
          ),

          ContainerButton(
            text: "Sign up",
            onButtonTap: () async {
              controller.name.value = nameController.text.trim();
              controller.email.value = emailController.text.trim();
              controller.password.value = passwordController.text.trim();

              if(controller.name.value.isEmpty ||
                  controller.email.value.isEmpty ||
                  controller.password.value.isEmpty) {
                Get.snackbar(
                  "Error",
                  "All fields are required",
                  backgroundColor: AppColors.red,
                  colorText: AppColors.whiteColor,
                );
                return;
              }
              try {
                await auth.createUserWithEmailAndPassword(
                  email: controller.email.value,
                  password: controller.password.value,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SelectGenderScreen(),
                  ),
                );

              } on FirebaseAuthException catch(e) {
                String message = "";

                if(e.code == 'email-already-in-use') {
                  message = "Email already exists";
                }
                else if(e.code == 'invalid-email') {
                  message = "Invalid email format";
                }
                else if(e.code == 'weak-password') {
                  message =
                  "Password should be at least 6 characters";
                }
                else {
                  message = e.message ?? "Signup failed";
                }

                Get.snackbar(
                  "Error",
                  message,
                  backgroundColor: AppColors.red,
                  colorText: AppColors.whiteColor,
                );
              }
            },).paddingOnly(top: 5.h),


          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Already have an account?",
                style: TextStyle(
                    color: AppColors.grayShade,
                    fontSize: 11.sp,
                    fontFamily: "poppins regular",
                    fontWeight: FontWeight.w600),
              ),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>SignInScreen()));

                },
                child: Text(
                  "Sign in",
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
