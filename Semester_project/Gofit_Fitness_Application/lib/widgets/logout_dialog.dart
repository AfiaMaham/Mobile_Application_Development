import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gofit_fitness_application/Controller/page_view_controller.dart';
import 'package:gofit_fitness_application/helpers/constants.dart';
import 'package:gofit_fitness_application/views/screens/welcome_screen.dart';
import 'package:gofit_fitness_application/widgets/containerButton.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
class LogoutDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
      return Dialog(
        child: Container(
          width: 80.w,
          height: 19.h,
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(10)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Logout",
              style: Theme.of(context).textTheme.headlineMedium,),
              Text("Are you sure you want to logout?",
                style: Theme.of(context).textTheme.bodyMedium,).paddingSymmetric(vertical: 1.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: (){
                      Get.back();
                    },
                    child: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.deepPurple,
                        ),
                        borderRadius: BorderRadius.circular(15)
                      ),
                      child: Text("Cancel",
                        style: TextStyle(
                          fontSize: 12.sp,
                            color: Theme.of(context).colorScheme.onPrimary),),
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                      PageViewController pageController = Get.put(PageViewController());
                      pageController.activeIndex.value = 0;
                      Get.offAll(() => WelcomeScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.deepPurple,
                        border: Border.all(
                          color: AppColors.deepPurple,
                        ),
                        borderRadius: BorderRadius.circular(15)
                      ),
                      child: Text("Logout",
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.whiteColor),),
                    ),
                  ),
                ],
              ).paddingOnly(bottom: 2.h,top: 1.h),
            ],
          ),
        ),
      );
  }
}