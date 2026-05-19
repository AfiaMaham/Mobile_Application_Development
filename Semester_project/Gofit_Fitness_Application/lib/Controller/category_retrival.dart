import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class CategoryRetrival extends GetxController {
  RxString programName = "".obs;
  RxList<String> carouselImages = <String>[].obs;
  RxMap<String, dynamic> beginnerCategory = <String, dynamic>{}.obs;
  RxMap<String, dynamic> intermediateCategory = <String, dynamic>{}.obs;
  RxMap<String, dynamic> advancedCategory = <String, dynamic>{}.obs;
  RxList<Map<String, dynamic>> beginnerCategories = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> intermediateCategories = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> advancedCategories = <Map<String, dynamic>>[].obs;
  RxBool isLoading = false.obs;
  RxList<Map<String, dynamic>> exercises = <Map<String, dynamic>>[].obs;
  String? programId;
  RxInt currentExerciseIndex = 0.obs;
  RxString userName = "".obs;
  RxString userEmail = "".obs;
  // 1️⃣ LOAD PROGRAM (TOP LEVEL)
  Future<void> loadProgram(String goal) async {
    isLoading.value = true;

    programId = goal.toLowerCase().replaceAll(" ", "_");

    final doc = await FirebaseFirestore.instance
        .collection("programs")
        .doc(programId)
        .get();

    if (doc.exists) {
      final data = doc.data()!;
      programName.value = data["name"] ?? "";

      carouselImages.value = [
        data["img1"] ?? "",
        data["img2"] ?? "",
        data["img3"] ?? "",
      ];
    }

    isLoading.value = false;
  }

  // 2️⃣ GET LEVELS (beginner / advanced)
  Future<List<Map<String, dynamic>>> getLevels() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("programs")
        .doc(programId)
        .collection("levels")
        .get();

    return snapshot.docs.map((e) => {
      "id": e.id,
      ...e.data(),
    }).toList();
  }

  // 3️⃣ GET CATEGORIES under a level
  Future<List<Map<String, dynamic>>> getCategories(String levelId) async {
    final snapshot = await FirebaseFirestore.instance
        .collection("programs")
        .doc(programId)
        .collection("levels")
        .doc(levelId)
        .collection("categories")
        .get();

    return snapshot.docs.map((e) => {
      "id": e.id,
      ...e.data(),
    }).toList();
  }

  // 4️⃣ GET EXERCISES under category
  Future<List<Map<String, dynamic>>> getExercises(
      String levelId,
      String categoryId,
      ) async {
    final snapshot = await FirebaseFirestore.instance
        .collection("programs")
        .doc(programId)
        .collection("levels")
        .doc(levelId)
        .collection("categories")
        .doc(categoryId)
        .collection("exercises")
        .get();

    return snapshot.docs.map((e) => {
      "id": e.id,
      ...e.data(),
    }).toList();
  }

  Future<void> loadHomeData() async {
    isLoading.value = true;
    final levels = await getLevels();
    for (var level in levels) {
      String levelId = level["id"];

      final categories = await getCategories(levelId);
      if (levelId == "beginner") {
        beginnerCategories.value = categories;
        beginnerCategory.value = categories.first;
        print("ONE: ${categories.first}");
        print("ALL: ${categories}");
      }

      if (levelId == "intermediate") {
        intermediateCategories.value = categories;
        intermediateCategory.value = categories.first;
      }

      if (levelId == "advanced") {
        advancedCategories.value = categories;
        advancedCategory.value = categories.first;
      }
    }
    isLoading.value = false;
  }
  Future<void> loadExercises(String levelId, String categoryId,) async {
    try{
    isLoading.value = true;
    currentExerciseIndex.value = 0;
    print("LEVEL ID: $levelId");
    print("CATEGORY ID: $categoryId");
    exercises.value = await getExercises(
      levelId,
      categoryId,
    );
    print("EXERCISES DATA:");
    print(exercises);

    print("TOTAL EXERCISES: ${exercises.length}");
    } catch (e){
      print("LOAD EXERCISES ERROR: $e");
    } finally {
    isLoading.value = false;}
  }
}
