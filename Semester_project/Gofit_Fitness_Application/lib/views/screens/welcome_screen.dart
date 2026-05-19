import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:page_transition/page_transition.dart';
import '../../helpers/constants.dart';
import 'onboarding_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, PageTransition(
          type: PageTransitionType.rightToLeft,
          duration: Duration(milliseconds: 500),
          child: OnBoardingScreen(),
        ),);
      },
      child: Scaffold(
        body: Stack(
          children: [
            Image.asset(
              "assets/images/welcome_screen_image.jpg",
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
              alignment: Alignment.center,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 130),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: RichText(
                  text: TextSpan(
                      text: "Welcome to 👋",
                      style: Theme.of(context).textTheme.headlineLarge,
                      children: [
                        TextSpan(
                            text: "Gofit",
                            style: Theme.of(context).textTheme.headlineLarge!.copyWith(fontSize: 42.sp,))
                      ]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30,vertical:60 ),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "The best fitness app in this century to accompany your sports. ",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.whiteColor),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
