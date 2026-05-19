import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/selection_controller.dart';
import 'package:gofit_fitness_application/views/screens/select_weight_screen.dart';
import 'package:sizer/sizer.dart';

import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';
import '../../widgets/list_scroll.dart';

class SelectAgeScreen extends StatelessWidget {
  SelectionController controller = Get.find();


  @override
Widget build(BuildContext context) {

  return Scaffold(
    backgroundColor: AppColors.whiteColor,
    appBar: AppBar(
      surfaceTintColor: Colors.white,
      backgroundColor: AppColors.whiteColor,
      elevation: 0,
      automaticallyImplyLeading: false,
    ),
    body: Column(
      children: [
        Text(
          "How Old Are You?",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 20.sp),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 55, vertical: 10),
          child: Text(
            "Age in years. This will help us to personalize an exercise program plan that suits you.",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.blackColor),
          ),
        ),

         ListScroll(start:10, index: 71,initial: 22,type: "age").paddingSymmetric(vertical: 1.5.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 80),
              child: ContainerButton(
                text: "Back",
                width: 43.w,
                onButtonTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 80),
              child: ContainerButton(
                text: "Continue",
                width: 43.w,
                  onButtonTap: () {

                    if (controller.age.value == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please select your age"),
                          backgroundColor: AppColors.deepPurple,
                        ),
                      );
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SelectWeightScreen(),
                      ),
                    );
                  }
              ),
            )
          ],
        ),
      ],
    ),
  );
}}




