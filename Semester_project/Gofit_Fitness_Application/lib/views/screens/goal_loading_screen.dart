import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/helpers/constants.dart';
import '../../Controller/category_retrival.dart';
import '../../Controller/layout_controller.dart';
import '../../Controller/selection_controller.dart';
import '../../views/screens/bottom_bar_navigation.dart';

class GoalLoadingScreen extends StatefulWidget {
  const GoalLoadingScreen({super.key});

  @override
  State<GoalLoadingScreen> createState() => _GoalLoadingScreenState();
}

class _GoalLoadingScreenState extends State<GoalLoadingScreen> {

  final SelectionController controller = Get.find();
  final CategoryRetrival categoryController = Get.find();

  @override
  void initState() {
    super.initState();
    saveAndLoadData();
  }

  Future<void> saveAndLoadData() async {
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .set({
        "name": controller.name.value,
        "email": controller.email.value,
        "gender": controller.gender.value,
        "age": controller.age.value,
        "weight": controller.weight.value,
        "height": controller.height.value,
        "goal": controller.selectedGoalValue.value,
        "isDarkMode": controller.isDarkMode.value,
        "createdAt": FieldValue.serverTimestamp(),
      });

      await categoryController.loadProgram(
        controller.selectedGoalValue.value,
      );

      await categoryController.loadHomeData();

      LayoutController layoutController = Get.put(LayoutController());
      layoutController.selected.value = 0;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => BottomBarNavigation(),
        ),
            (route) => false,
      );

    } catch (e) {

      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      Navigator.pop(context);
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