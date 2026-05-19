import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/category_retrival.dart';
import 'package:gofit_fitness_application/views/screens/goal_loading_screen.dart';
import 'package:sizer/sizer.dart';
import '../../Controller/selection_controller.dart';
import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';

class SelectGoalScreen extends StatelessWidget {
  CategoryRetrival categoryController = Get.put(CategoryRetrival());
  SelectionController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Text(
            "What Is Your Goal?",
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 20.sp),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 37, vertical: 10),
            child: Text(
              "You can only choose one. Don't worry. You can always change it later",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Container(
            height: 58.h,
            child: ListView.builder(
                itemCount: controller.goal.length,
                itemBuilder: (context,index)=> Obx((){
                  bool isSelected = controller.selectedGoalIndex.value == index;
                  return GestureDetector(
                      onTap: () {
                        controller.selectedGoalIndex.value = index;
                        controller.selectedGoalValue.value = controller.goal[index];
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 1.3.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.sp),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              controller.goal[index],
                              style: Theme.of(context).textTheme.bodyMedium,
                            ).paddingOnly(left: 3.w),
                            Icon(
                              isSelected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: AppColors.deepPurple,
                            ),
                      ],
                    ),
                  ).paddingSymmetric(horizontal: 7.w,vertical: 0.5.h));

                }),
                ),
          ).paddingOnly(top: 2.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 55),
                child: ContainerButton(
                  text: "Back",
                  width: 43.w,
                  onButtonTap: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 55),
                child: ContainerButton(
                  text: "Continue",
                  width: 43.w,
                  onButtonTap: () async {

                    if (controller.selectedGoalValue.value.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please select a goal"),
                          backgroundColor: AppColors.deepPurple,
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GoalLoadingScreen(),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
