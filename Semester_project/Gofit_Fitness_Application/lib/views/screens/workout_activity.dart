import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/category_retrival.dart';
import 'package:sizer/sizer.dart';
import '../../Controller/activity_controller.dart';
import '../../Controller/workout_controller.dart';
import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';
import 'get_ready_screen.dart';

class WorkoutActivity extends StatelessWidget {
  ActivityController controller = Get.put(ActivityController());
  WorkoutController workoutController = Get.find();
  CategoryRetrival categoryController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx((){
          return   Text(
            workoutController.selectedWorkoutName.value,
            style: TextStyle(
              fontFamily: "poppins regular",
              fontWeight: FontWeight.bold,
              fontSize: 19.sp,
            ),
          );
        }),

      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w,vertical: 0.3.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.sp),
                  border: Border.all(color: AppColors.deepPurple,width: 1.5)
                ),
                child:Obx((){
                  return  Text(workoutController.selectedWorkoutLevel.value,style: TextStyle(
                      color: AppColors.deepPurple,
                      fontWeight: FontWeight.w500,
                      fontSize: 11.sp
                  ),);
                }),

              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w,vertical: 0.3.h),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.sp),
                    border: Border.all(color: AppColors.deepPurple,width: 1.5)
                ),
                child: Obx((){
                  return Text("${workoutController.selectedWorkoutTime.value} minutes",style: TextStyle(
                      color: AppColors.deepPurple,
                      fontWeight: FontWeight.w500,
                      fontSize: 11.sp
                  ),);
                }),

              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w,vertical: 0.3.h),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.sp),
                    border: Border.all(color: AppColors.deepPurple,width: 1.5)
                ),
                child: Text("10 workout",style: TextStyle(
                    color: AppColors.deepPurple,
                    fontWeight: FontWeight.w500,
                    fontSize: 11.sp
                ),),

              ),
            ],
          ),
          Text("Featured Workout",style: TextStyle(
              fontFamily: "poppins regular",
              fontSize: 14.sp,
              fontWeight: FontWeight.w600
          ),).paddingSymmetric(horizontal: 3.w,vertical: 1.h),
          Container(
            height: 69.h,
            child: ListView.builder(
              itemCount: categoryController.exercises.length,
              itemBuilder: (context,index){
                final exercise = categoryController.exercises[index];
                return  Card(
                  margin: EdgeInsets.symmetric(vertical: 0.7.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.sp),
                  ),
                  clipBehavior: Clip.antiAlias,

                  child: SizedBox(
                    height: 12.h,

                    child: Row(
                      children: [

                        // IMAGE
                        SizedBox(
                          width: 30.w,
                          height: double.infinity,

                          child: Image.asset(
                            exercise["img"] ?? "",
                            fit: BoxFit.cover,
                          ),
                        ),

                        // TEXT SECTION
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  exercise["name"] ?? "",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: "poppins regular",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),

                                SizedBox(height: 0.5.h),

                                Text(
                                  "${exercise["time"]} seconds",
                                  style: TextStyle(
                                    fontFamily: "poppins regular",
                                    fontSize: 12.sp,
                                    color: AppColors.grayShade,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );},
            ),
          ),
          Divider().paddingSymmetric(vertical: 1.h),
          ContainerButton(text: "Start",onButtonTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>GetReadyScreen()));
          },).paddingOnly(left: 7.w,bottom: 1.h),
        ],
      ).paddingSymmetric(horizontal: 3.w),
    );
  }
}
