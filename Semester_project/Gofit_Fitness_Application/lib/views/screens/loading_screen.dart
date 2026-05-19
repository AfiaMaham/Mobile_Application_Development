import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/helpers/constants.dart';

import '../../Controller/category_retrival.dart';
import '../../Controller/layout_controller.dart';
import '../../Controller/theme_controller.dart';
import 'bottom_bar_navigation.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      DocumentSnapshot userDoc =
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .get();

      String goal = userDoc["goal"] ?? "";
      String userName = userDoc["name"] ?? "";
      bool isDark = userDoc["isDarkMode"] ?? false;

      CategoryRetrival categoryController = Get.put(CategoryRetrival());
      ThemeController themeController = Get.put(ThemeController());
      categoryController.userName.value = userName;
      themeController.setTheme(isDark);
      await categoryController.loadProgram(goal);
      await categoryController.loadHomeData();
      LayoutController layoutController = Get.put(LayoutController());
      layoutController.selected.value = 0;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BottomBarNavigation(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(
          color: AppColors.deepPurple,
        ),
      ),
    );
  }
}