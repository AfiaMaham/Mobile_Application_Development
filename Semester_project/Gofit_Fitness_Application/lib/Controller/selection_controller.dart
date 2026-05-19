import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../helpers/constants.dart';


class SelectionController extends GetxController {
  RxBool remember=false.obs;
  Rx<bool> isHidden = true.obs;
  Rx<bool> isHidden1 = true.obs;
  Rx<bool> darkTheme = false.obs;
   var radioButton = 0.obs;

  RxList<Color> colors = [AppColors.grayShade, AppColors.grayShade].obs;
  RxList<Color> borderColor = [
    AppColors.whiteColor,
    AppColors.whiteColor,
    AppColors.whiteColor,
    AppColors.whiteColor,
    AppColors.whiteColor,
    AppColors.whiteColor
  ].obs;

  List<String> goal = [
    "Cardio Endurance",
    "Core Mobility Stability",
    "Fat Loss",
    "Functional Athletic Training",
    "Muscle Gain",
    "Strength"
  ];
  List<String> activityLevel = [
    "Beginner",
    "Intermediate",
    "Advanced",
  ];
  RxList<Color> activityColor =
      [AppColors.whiteColor, AppColors.whiteColor, AppColors.whiteColor].obs;
  RxList<Color> activityTextColor =
      [AppColors.blackColor, AppColors.blackColor, AppColors.blackColor].obs;
  List<String> notificationSetting = [
    "General Notification",
    "Sound",
    "Vibrate",
    "App Updates",
    "New Service Update",
    "New Tips Available"
  ];
  RxList<bool> selectedNotification = [true, false, false, true, false, false].obs;
  List<String> securitySetting = [
    "Face ID",
    "Remember me","Touch ID"
  ];
  RxList<bool> selectedSecurity = [false, true, true].obs;

  RxString name = ''.obs;
  RxString email = ''.obs;
  RxString password = ''.obs;
  RxString gender = ''.obs;
  RxInt age = 0.obs;
  RxDouble weight = 0.0.obs;
  RxDouble height = 0.0.obs;
  RxBool isDarkMode = false.obs;
  RxString selectedGoalValue = ''.obs;
  RxInt selectedGoalIndex = (-1).obs;
  Future<void> loadUserTheme(String uid) async {
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();

    if (doc.exists) {
      isDarkMode.value = doc["isDarkMode"] ?? false;
    }
  }

}
