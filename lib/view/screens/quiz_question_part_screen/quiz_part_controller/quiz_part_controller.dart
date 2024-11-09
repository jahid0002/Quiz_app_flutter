import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:get/get.dart';

class QuizPartController extends GetxController {
  RxList<String> tabNamelist =
      <String>[AppStrings.newText, AppStrings.deuText].obs;

  RxInt currentIndex = 0.obs;
}