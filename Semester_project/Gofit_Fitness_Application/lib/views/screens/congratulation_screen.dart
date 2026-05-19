import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:sizer/sizer.dart';

import '../../helpers/constants.dart';
import '../../widgets/containerButton.dart';
import 'bottom_bar_navigation.dart';
class CongratulationScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        Image.asset("assets/images/congratulation_pic.png",scale: 1,).paddingOnly(top: 10.h),
        Text("Congratulations!",style: TextStyle(
          color: AppColors.deepPurple,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600
        ),),
        Text("You have completed the workout!",style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w400
        ),).paddingSymmetric(vertical: 1.h),
        ContainerButton(text: "Home",onButtonTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>BottomBarNavigation()));
        },).paddingOnly(top: 6.h)
      ],),
    );
  }
}
