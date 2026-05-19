import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/category_retrival.dart';
import 'package:gofit_fitness_application/Controller/theme_controller.dart';
import 'package:gofit_fitness_application/views/screens/select_goal_screen.dart';
import 'package:gofit_fitness_application/widgets/logout_dialog.dart';
import 'package:sizer/sizer.dart';
import '../../Controller/selection_controller.dart';
import '../../helpers/constants.dart';
import '../screens/notification_setting_screen.dart';
import '../screens/security_screen.dart';

class ProfileLayout extends StatelessWidget {
  SelectionController controller = Get.put(SelectionController());
  CategoryRetrival categoryController = Get.find();
  final themeController = Get.find<ThemeController>();
  final user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Row(
            children: [
              SizedBox(
                height: 3.5.h,
                width: 8.w,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.deepPurple,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset(
                    "assets/images/dumb-bell_icon.png",
                  ),
                ),
              ),
              Text(
                "Profile",
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 18.sp),
              ).paddingSymmetric(horizontal: 5.w),

            ],
          ).paddingOnly(top: 7.h),
          CircleAvatar(
            radius: 45.sp,
            backgroundColor: AppColors.deepPurple,
            child: Text(
              FirebaseAuth.instance.currentUser?.email?[0]
                  .toUpperCase() ?? "U",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ).paddingOnly(top: 5.h),
          Obx(() {
            return Text(
              categoryController.userName.value,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 17.sp, fontWeight: FontWeight.w600),
            );
          }).paddingSymmetric(vertical: 1.h),

          Divider(
            thickness: 0.2,
          ),
          GestureDetector(
            onTap: () async {
              try {
                DocumentSnapshot userDoc =
                    await FirebaseFirestore.instance
                    .collection("users")
                    .doc(user?.uid)
                    .get();

                controller.name.value = userDoc["name"];
                controller.email.value = userDoc["email"];
                controller.age.value = userDoc["age"];
                controller.gender.value = userDoc["gender"];
                controller.height.value = userDoc["height"];
                controller.weight.value = userDoc["weight"];

                Navigator.push(context,
                    MaterialPageRoute(
                        builder: (context) => SelectGoalScreen()));
              } catch (e) {
                print("ERROR: $e");
              }

            },
            child: Row(
              children: [
                Icon(
                  Icons.person_2_outlined,
                ),
                Text(
                  "Change Goal",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13.sp),
                ).paddingSymmetric(horizontal: 5.w)
              ],
            ).paddingSymmetric(horizontal: 2.w, vertical: 1.h),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => NotificationSettingScreen()));
            },
            child: Row(
              children: [
                Icon(
                  Icons.notifications_none,
                ),
                Text(
                  "Notifications",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13.sp),
                ).paddingSymmetric(horizontal: 5.w)
              ],
            ).paddingSymmetric(horizontal: 2.w, vertical: 1.h),
          ),
          GestureDetector(
            onTap: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => SecurityScreen()));
            },
            child: Row(
              children: [
                Icon(
                  Icons.security,
                ),
                Text(
                  "Security",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13.sp),
                ).paddingSymmetric(horizontal: 5.w)
              ],
            ).paddingSymmetric(horizontal: 2.w, vertical: 1.h),
          ),
          Row(
            children: [
              Icon(
                Icons.help_center_outlined,
              ),
              Text(
                "Help",
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13.sp),
              ).paddingSymmetric(horizontal: 5.w)
            ],
          ).paddingSymmetric(horizontal: 2.w, vertical: 1.h),
          Row(
            children: [
              Icon(
                Icons.visibility_outlined,

              ),
              Text(
                "Dark Theme",
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13.sp),
              ).paddingSymmetric(horizontal: 4.w),
              SizedBox(
                width: 13.w,
                height: 4.5.h,
                child: FittedBox(
                  fit: BoxFit.fill,
                  child:Obx((){
                    return Switch(
                      value: themeController.isDark.value,
                      onChanged: (value) async {
                        themeController.isDark.value = value;

                        await FirebaseFirestore.instance
                            .collection("users")
                            .doc(FirebaseAuth.instance.currentUser!.uid)
                            .update({
                          "isDarkMode": value,
                        });
                      },
                    );

                  }),
                ),
              ).paddingOnly(left: 30.w),
            ],
          ).paddingSymmetric(horizontal: 2.w, vertical: 1.h),
          GestureDetector(
            onTap: () async {
              Get.dialog(
                LogoutDialog(),
              );
            },
            child: Row(
              children: [
                Icon(
                  Icons.logout_outlined,
                  color: AppColors.red,
                ),
                Text(
                  "Logout",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.red,fontSize: 13.sp),
                ).paddingSymmetric(horizontal: 5.w)
              ],
            ).paddingSymmetric(horizontal: 2.w, vertical: 1.h),
          ),

        ],
      ).paddingSymmetric(horizontal: 5.w),
    );
  }
}
