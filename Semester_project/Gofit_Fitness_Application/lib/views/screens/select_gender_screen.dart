import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/views/screens/select_age_screen.dart';
import 'package:sizer/sizer.dart';
import '../../Controller/selection_controller.dart';
import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';

class SelectGenderScreen extends StatelessWidget {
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
            "Tell Us About Yourself",
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 20.sp),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 37,vertical:10 ),
            child: Text(
              "To give you a better experience and results we need to know your gender",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.blackColor),
            ),
          ),
          Obx((){
            return   GestureDetector(
              onTap: () {
                controller.gender.value = "Male";
                controller.colors[0]=AppColors.deepPurple;
                controller.colors[1]=AppColors.grayShade;

              },
              child: Container(
                  padding:  EdgeInsets.symmetric(horizontal: 57,vertical: 60),

                  decoration: BoxDecoration(
                      color: controller.colors[0],
                      shape: BoxShape.circle),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.male,
                        size: 50.sp,
                        color: AppColors.whiteColor,
                      ),
                      Text("Male",style: TextStyle(color:AppColors.whiteColor,fontSize: 13.sp,fontWeight: FontWeight.w600,fontFamily: "poppins regular"),).paddingOnly(top: 1.h),
                    ],)

              ).paddingOnly(top: 5.h),
            );
          }),
        Obx((){
          return GestureDetector(
          onTap: () {
            controller.gender.value = "Female";
            controller.colors[1]=AppColors.deepPurple;
            controller.colors[0]=AppColors.grayShade;
          },
          child: Container(
              padding:  EdgeInsets.symmetric(horizontal: 57,vertical: 60),

              decoration: BoxDecoration(
                  color: controller.colors[1],
                  shape: BoxShape.circle),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.female,
                    size: 50.sp,
                    color: AppColors.whiteColor,
                  ),
                  Text("Female",style: TextStyle(color:AppColors.whiteColor,fontSize: 13.sp,fontWeight: FontWeight.w600,fontFamily: "poppins regular"),).paddingOnly(top: 1.h),
                ],)

          ),
        );}),

          Padding(
            padding:  EdgeInsets.only(top: 7.h),
            child: ContainerButton(
              text: "Continue",
                onButtonTap: () {

                  if (controller.gender.value.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please select your gender"),
                        backgroundColor: AppColors.red,
                      ),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SelectAgeScreen(),
                    ),
                  );
                }),
          )



        ],
      ),
    );
  }
}
