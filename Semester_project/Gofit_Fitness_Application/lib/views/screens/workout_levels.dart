import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/category_retrival.dart';
import 'package:sizer/sizer.dart';
import '../../widgets/home_workout_levels.dart';

class WorkoutLevels extends StatelessWidget {
  CategoryRetrival controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 8.h,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back,
            size: 20.sp,
          ),
        ),
        title: Text(
          "Workout Levels",
        ),
      ),
      body: Obx((){
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        return DefaultTabController(
          initialIndex: 0,
          length: 3,
          child: Column(
            children: [
              Container(
                height: 4.h,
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
              ).paddingSymmetric(vertical: 1.5.h),
              Container(
                height: 80.5.h,
                child: TabBarView(children: [
                  ListView.builder(
                    itemCount:  controller.beginnerCategories.length,
                    itemBuilder: (context, index) {
                        final data = controller.beginnerCategories[index];
                        return HomeWorkoutLevels(
                          pic: data["img"] ?? "",
                          name: data["name"] ?? "",
                          time: data["total_time"] ?? "",
                          level: data["level"] ?? "",
                          categoryId: data["id"],
                          levelId: "beginner",
                        )
                        .paddingSymmetric(vertical: 1.h);}
                  ).paddingSymmetric(horizontal: 1.w),
                  ListView.builder(
                    itemCount:  controller.intermediateCategories.length,
                    itemBuilder: (context, index) {
                      final data = controller.intermediateCategories[index];
                      return HomeWorkoutLevels(
                          pic: data["img"] ?? "",
                          name: data["name"] ?? "",
                          time: data["total_time"] ?? "",
                          level: data["level"] ?? "",
                          categoryId: data["id"],
                          levelId: "intermediate",
                        )
                        .paddingSymmetric(vertical: 1.h);}
                  ).paddingSymmetric(horizontal: 1.w),
                  ListView.builder(
                    itemCount:  controller.advancedCategories.length,
                    itemBuilder: (context, index) {
                      final data = controller.advancedCategories[index];
                        return HomeWorkoutLevels(
                            pic: data["img"] ?? "",
                            name: data["name"] ?? "",
                            time: data["total_time"] ?? "",
                            level: data["level"] ?? "",
                            categoryId: data["id"],
                            levelId: "advanced",
                        )
                        .paddingSymmetric(vertical: 1.h);}
                  ).paddingSymmetric(horizontal: 1.w),
                ]),
              ).paddingSymmetric(horizontal: 2.w),
            ],
          ));}).paddingSymmetric(horizontal: 2.w),
    );
  }
}
