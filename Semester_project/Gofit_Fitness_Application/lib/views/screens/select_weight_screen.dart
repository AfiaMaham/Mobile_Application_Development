import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/selection_controller.dart';
import 'package:gofit_fitness_application/views/screens/select_height_screen.dart';

import 'package:sizer/sizer.dart';

import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';
import '../../widgets/list_scroll.dart';
class SelectWeightScreen extends StatelessWidget {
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
            "What Is Your Weight?",
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 20.sp),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 37, vertical: 10),
            child: Text(
              "Weight in kg. Don't worry. You can always change it later",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.blackColor),
            ),
          ),
          ListScroll(start:30,index: 200, initial: 65, type: "weight").paddingSymmetric(vertical: 2.h),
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

                    if (controller.weight.value == 0) {
                      Get.snackbar(
                        "Error",
                        "Please select your weight",
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SelectHeightScreen(),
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
