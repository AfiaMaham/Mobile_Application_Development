import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/category_retrival.dart';
import 'package:sizer/sizer.dart';

import '../../Controller/activity_controller.dart';
import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';
import 'congratulation_screen.dart';

class ExercisingCountdown extends StatefulWidget {
  @override
  State<ExercisingCountdown> createState() => _ExercisingCountdownState();
}

class _ExercisingCountdownState extends State<ExercisingCountdown> {
  bool _isTransitioning = false;
  CategoryRetrival categoryController = Get.find();
  CountDownController _controller = CountDownController();
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.start();
    });
  }
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //      _controller.start();
  //      activityController.nextExercise();
  //   });
    // ever(activityController.currentIndex, (_) {
    //   _controller.restart(duration: activityController.activityPeriod[activityController.currentIndex.value]);
    //   print("Current Index Changed: ${activityController.currentIndex.value}");
    // });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx((){
        if (categoryController.exercises.isEmpty) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        int index = categoryController.currentExerciseIndex.value;
        if (index >= categoryController.exercises.length) {
          return Center(
            child: Text("No Exercise Found"),
          );
        }
        var exercise = categoryController.exercises[index];
        return  Column(children: [
          SizedBox(
            height: 35.h,
            width: double.infinity,
            child: Image.asset(
              exercise["gif"] ?? exercise["img"],
              fit: BoxFit.cover,
            ),
          ),
          Text(exercise["name"] ?? "",style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w600,
          ),).paddingOnly(top: 3.h),
          CircularCountDownTimer(
            duration:  int.parse(exercise["time"].toString()),
            initialDuration: 1,
            controller: _controller,
            width: 40.w,
            height: 15.h,
            ringColor: Theme.of(context).colorScheme.secondary,
            fillColor: AppColors.deepPurple,
            strokeWidth: 4.w,
            strokeCap: StrokeCap.round,
            textStyle: TextStyle(
              fontSize: 35.sp,
              fontWeight: FontWeight.bold,
            ),
            textFormat: CountdownTextFormat.S,
            isReverse: false,
            isReverseAnimation: false,
            isTimerTextShown: true,
            autoStart: false,
            onComplete: () async{
              if (_isTransitioning) return;

              _isTransitioning = true;
              int index = categoryController.currentExerciseIndex.value;
              await Future.delayed(Duration(milliseconds: 300));
              if (index >= categoryController.exercises.length - 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CongratulationScreen()),
                );
              } else {
                categoryController.currentExerciseIndex++;
                _controller.restart(
                  duration: int.parse(
                    categoryController.exercises[
                    categoryController.currentExerciseIndex.value
                    ]["time"].toString(),
                  ),
                );
              }
              _isTransitioning = false;
            },
          ).paddingSymmetric(vertical: 5.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ContainerButton(text: "Pause",width: 22.w,height:4.h,onButtonTap: (){
                _controller.pause();
              },),
              ContainerButton(text: "Resume",width: 23.w,height:4.h,onButtonTap: (){
                _controller.resume();;
              },),
            ],),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ContainerButton(text: "Skip",width: 42.w,height:5.h,
                onButtonTap: () {
                  if (_isTransitioning) return;

                  _isTransitioning = true;
                  int index = categoryController.currentExerciseIndex.value;

                  if (index >= categoryController.exercises.length - 1) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CongratulationScreen(),
                      ),
                    );
                  } else {
                    categoryController.currentExerciseIndex.value++;

                    _controller.restart(
                      duration: int.parse(
                        categoryController
                            .exercises[categoryController.currentExerciseIndex.value]["time"]
                            .toString(),
                      ),
                    );
                  }
                  _isTransitioning = false;
                },),
            ],).paddingOnly(top: 10.h),

        ],);
      }),

    );
  }
}



