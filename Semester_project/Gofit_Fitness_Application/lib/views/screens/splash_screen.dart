import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gofit_fitness_application/views/screens/loading_screen.dart';
import 'package:page_transition/page_transition.dart';
import 'package:flutter/material.dart';
import 'package:gofit_fitness_application/views/screens/welcome_screen.dart';
import 'package:sizer/sizer.dart';
import '../../helpers/constants.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> checkUser() async {
    await Future.delayed(Duration(seconds: 2));
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
        Navigator.pushReplacement(
          context,
          PageTransition(
            type: PageTransitionType.fade,
            duration: Duration(milliseconds: 600),
            child: LoadingScreen(),
          ),
        );
    } else {
      Navigator.pushReplacement(
        context,
        PageTransition(
          type: PageTransitionType.fade,
          duration: Duration(milliseconds: 600),
          child: WelcomeScreen(),
        ),
      );
    }
  }
  @override
  void initState() {
    super.initState();
    checkUser();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepPurple,
      body: Center(
        child: Image.asset(
          "assets/images/dumb-bell.png",
          scale: 1.5.sp,
        ),
      ),
    );
  }
}