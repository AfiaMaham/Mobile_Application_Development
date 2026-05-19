import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/category_retrival.dart';

import 'package:sizer/sizer.dart';

import '../Controller/selection_controller.dart';
import '../Controller/workout_controller.dart';
import '../helpers/constants.dart';
import '../views/screens/workout_activity.dart';
class HomeWorkoutLevels extends StatelessWidget {
  final String name;
  final String time;
  final String level;
  final String pic;
  final String categoryId;
  final String levelId;
  HomeWorkoutLevels({
    required this.name,
    required this.time,
    required this.level,
    required this.pic,
    required this.categoryId,
    required this.levelId,
});
  SelectionController controller = Get.put(SelectionController());
  WorkoutController workoutController = Get.put(WorkoutController());
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        print("CARD CLICKED");
        try{
        CategoryRetrival categoryController = Get.find();
        await categoryController.loadExercises(
          levelId,
          categoryId,
        );
        print("NAVIGATING");
        workoutController.selectedWorkoutName.value = name;
        workoutController.selectedWorkoutLevel.value = level;
        workoutController.selectedWorkoutTime.value = time;
      //   if (context.mounted) {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //       builder: (context) => WorkoutActivity(),
      //     ),
      //   );
      // }
        Get.to(() => WorkoutActivity());
        } catch(e){
          print("ONTAP ERROR: $e");
        }
      },
      child: SizedBox(
          height: 22.h,
          width: double.infinity,
          child: Stack(
        fit: StackFit.expand,
        children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(25.sp),
          child: Image.asset(pic,fit: BoxFit.cover,),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name,style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 17.sp,
                fontWeight: FontWeight.w600
            ),),
            Row(children: [
              Text("$time"+" minutes",style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w400
              ),),
              VerticalDivider(),
              Text(level,style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w400
              ),),


            ],),
          ],).paddingSymmetric(horizontal: 6.w,vertical: 1.5.h),
      ],)),
    );
  }
}
