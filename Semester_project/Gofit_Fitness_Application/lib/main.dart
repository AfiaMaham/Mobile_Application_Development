import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:gofit_fitness_application/Controller/theme_controller.dart';
import 'package:gofit_fitness_application/helpers/constants.dart';
import 'package:gofit_fitness_application/views/screens/splash_screen.dart';
import 'package:sizer/sizer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Get.put(ThemeController());
  runApp(MyApp());
}

class MyApp extends StatefulWidget {

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final themeController = Get.find<ThemeController>();
  @override
  Widget build(BuildContext context) {

    return Sizer(
      builder: (BuildContext context, Orientation orientation, DeviceType deviceType) {
        return Obx(() {
          return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeController.isDark.value?darkMode:lightMode,
          home: SplashScreen(),
        );});
      },
    );
  }
}

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: AppColors.whiteColor,
  primaryColor: AppColors.deepPurple,
  colorScheme: const ColorScheme.light(
    primary: AppColors.deepPurple,
    secondary: AppColors.lightPurple,
    surface: Colors.white,
    onPrimary: AppColors.blackColor,
    onSurface: AppColors.grayShade3,
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: Colors.black),
    titleTextStyle: TextStyle(
      fontFamily:"poppins regular",
      color: Colors.black,
      fontSize: 17.sp,
      fontWeight: FontWeight.bold,
    ),
  ),

  textTheme: TextTheme(
    headlineLarge: TextStyle(
      color: AppColors.whiteColor,
      fontFamily: "poppins regular",
      fontWeight: FontWeight.bold,
      fontSize: 29.sp,
    ),

    headlineMedium: TextStyle(
        fontFamily: "poppins regular",
        fontWeight: FontWeight.bold,
        fontSize: 24.sp,
      color: AppColors.blackColor
    ),

    bodyMedium: TextStyle(
        fontFamily: "poppins regular",
        fontWeight: FontWeight.w500,
        fontSize: 12.sp,
        color: AppColors.blackColor
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.grayLight,
    contentPadding: EdgeInsets.symmetric(vertical: 18.0, horizontal: 24),
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(
        color: Colors.grey.shade300,
      ),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(
        color: Color(0xFF6C63FF),
        width: 1.5,
      ),
    ),

    hintStyle: TextStyle(
        color: AppColors.grayShade,
        fontFamily: "poppins regular",
        fontWeight: FontWeight.w500),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF6C63FF),
      foregroundColor: Colors.white,

      minimumSize: const Size(double.infinity, 55),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  iconTheme: IconThemeData(
    color: AppColors.blackColor.withOpacity(0.5),
    size: 23.sp,
  ),
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 1,
    shadowColor: Colors.black12,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
    ),
  ),
  tabBarTheme: TabBarThemeData(
    dividerColor: AppColors.whiteColor,
    labelColor: AppColors.whiteColor,
    unselectedLabelColor: AppColors.deepPurple,
    indicator: BoxDecoration(
      color: AppColors.deepPurple,
      borderRadius: BorderRadius.circular(15), border: Border.all(color: AppColors.deepPurple)
    ),
  ),
);

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF111217),
  primaryColor: const Color(0xFF6C63FF),
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF6C63FF),
    secondary: AppColors.grayShade2,
    surface: AppColors.blackColor,
    onPrimary: Colors.white,
    onSurface: Colors.white,
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.blackColor,
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: AppColors.whiteColor),
    titleTextStyle: TextStyle(
      fontFamily:"poppins regular",
      color: AppColors.whiteColor,
      fontSize: 17.sp,
      fontWeight: FontWeight.bold,
    ),
  ),

  textTheme: TextTheme(
    headlineLarge: TextStyle(
      color: AppColors.whiteColor,
      fontFamily: "poppins regular",
      fontWeight: FontWeight.bold,
      fontSize: 29.sp,
    ),

    headlineMedium: TextStyle(
        fontFamily: "poppins regular",
        fontWeight: FontWeight.bold,
        fontSize: 24.sp,
        color: AppColors.whiteColor
    ),


    bodyLarge: TextStyle(
      color: Color(0xFF4A4A4A),
      fontSize: 16,
    ),

    bodyMedium: TextStyle(
        fontFamily: "poppins regular",
        fontWeight: FontWeight.w500,
        fontSize: 12.sp,
        color: AppColors.whiteColor
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.grayLight,
    contentPadding: EdgeInsets.symmetric(vertical: 18.0, horizontal: 24),

    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(
        color: Colors.grey.shade300,
      ),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(
        color: Color(0xFF6C63FF),
        width: 1.5,
      ),
    ),

    hintStyle: TextStyle(
        color: AppColors.grayShade,
        fontFamily: "poppins regular",
        fontWeight: FontWeight.w500),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF6C63FF),
      foregroundColor: Colors.white,

      minimumSize: const Size(double.infinity, 55),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),

  cardTheme: CardThemeData(
    color: const Color(0xFF1B1D24),
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
    ),
  ),
  iconTheme: IconThemeData(
    color: AppColors.whiteColor.withOpacity(0.5),
    size: 23.sp,
  ),

  tabBarTheme: TabBarThemeData(
    dividerColor: AppColors.blackColor,
    labelColor: AppColors.whiteColor,
    unselectedLabelColor: AppColors.deepPurple,
    indicator: BoxDecoration(
        color: AppColors.deepPurple,
        borderRadius: BorderRadius.circular(15), border: Border.all(color: AppColors.deepPurple)
    ),
  ),
);
