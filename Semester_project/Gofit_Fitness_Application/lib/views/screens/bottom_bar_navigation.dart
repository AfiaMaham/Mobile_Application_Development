import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../Controller/layout_controller.dart';
import '../layouts/home_layout.dart';
import '../layouts/profile_layout.dart';

class BottomBarNavigation extends StatelessWidget {
  LayoutController controller = Get.put(LayoutController());
  List<Widget> layouts = [
    HomeLayout(),
    ProfileLayout(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body:  Obx(() {
        return layouts[controller.selected.value];
      }),
      extendBody: true,
      bottomNavigationBar: Obx(() {
        return AnimatedBottomNavigationBar(
          icons: [Icons.home, Icons.person],
          //Icons.search,Icons.insert_chart_outlined,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          activeColor: Theme.of(context).colorScheme.primary,
          inactiveColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
          activeIndex: controller.selected.value,
          onTap: (int value) {
            controller.selected.value = value;
          },
          iconSize: 30.sp,
          height: 8.h,
          // notchMargin: 5,
           gapLocation: GapLocation.none,
          // notchSmoothness: NotchSmoothness.defaultEdge,
        );
      }),

    );
  }
}
