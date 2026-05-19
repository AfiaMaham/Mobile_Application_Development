import 'package:get/get.dart';

class ThemeController extends GetxController {
  var isDark = false.obs;
  void setTheme(bool value) {
    isDark.value = value;
  }
  void toggleTheme() {
    print("toggled");
    isDark.value = !isDark.value;
  }
}