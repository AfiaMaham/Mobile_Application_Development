import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/category_retrival.dart';
import 'package:gofit_fitness_application/widgets/image_carousel.dart';
import 'package:sizer/sizer.dart';
import '../../helpers/constants.dart';
import '../../widgets/home_workout_levels.dart';
import '../screens/workout_levels.dart';

class HomeLayout extends StatelessWidget {
  CategoryRetrival controller = Get.put(CategoryRetrival());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Obx((){
          if (controller.isLoading.value) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Row(
              children: [
                SizedBox(
                  height: 3.5.h,
                  width: 8.w,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.deepPurple,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      "assets/images/dumb-bell_icon.png",
                    ),
                  ),
                ),
                Text(
                  "Gofit",
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 18.sp),
                ).paddingSymmetric(horizontal: 5.w),
              ],
            ).paddingSymmetric(horizontal: 5.w,vertical: 2.h),

              Text(controller.programName.string,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 16.sp,
                ),
               ).paddingSymmetric(horizontal: 5.w,vertical: 2.h),

              ImageCarousel(images: controller.carouselImages,),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Workout Levels",style: TextStyle(
                      fontFamily: "poppins regular",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600
                  ),),
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>WorkoutLevels()));
                    },
                    child: Text("See All",style: TextStyle(
                        fontFamily: "poppins regular",
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.deepPurple
                    ),),
                  ),

                ],).paddingSymmetric(horizontal: 5.w,vertical: 1.5.h),
              DefaultTabController(
                initialIndex: 0,
                  length: 3,
                  child: Column(
                    children: [
                      Container(
                        height: 4.h,
                        width: double.infinity,
                        child: TabBar(
                            indicatorSize: TabBarIndicatorSize.tab,
                            tabs: [
                              Tab(
                                child: Text("Beginner"),
                              ),
                              Tab(
                                child: Text("Intermediate"),
                              ),
                              Tab(
                                child: Text("Advanced"),
                              ),
                            ]),
                      ).paddingSymmetric(vertical: 1.h),
                      Container(
                        height: 21.h,
                        width: double.infinity,
                        child: TabBarView(children: [
                          HomeWorkoutLevels(
                            pic: controller.beginnerCategory["img"] ?? "",
                            name: controller.beginnerCategory["name"] ?? "",
                            time: controller.beginnerCategory["total_time"] ?? "",
                            level: controller.beginnerCategory["level"] ?? "",
                            categoryId: controller.beginnerCategory["id"],
                            levelId: "beginner",
                          ),
                          HomeWorkoutLevels(
                            pic: controller.intermediateCategory["img"] ?? "",
                            name: controller.intermediateCategory["name"] ?? "",
                            time: controller.intermediateCategory["total_time"] ?? "",
                            level: controller.intermediateCategory["level"] ?? "",
                            categoryId: controller.intermediateCategory["id"],
                            levelId: "intermediate",
                          ),

                          HomeWorkoutLevels(
                            pic: controller.advancedCategory["img"] ?? "",
                            name: controller.advancedCategory["name"] ?? "",
                            time: controller.advancedCategory["total_time"] ?? "",
                            level: controller.advancedCategory["level"] ?? "",
                            categoryId: controller.advancedCategory["id"],
                            levelId: "advanced",
                          ),

                        ]),
                      ).paddingSymmetric(horizontal: 3.w,vertical: 2.h),
                    ],
                  )).paddingSymmetric(horizontal: 2.w),
          ],);}),
      
      ),
    );
  }
}



