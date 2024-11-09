import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:get/get.dart';

class QuestionContainer extends GetxController {
  RxList<String> tabNamelist =
      <String>[AppStrings.allQuestion, AppStrings.incorrect, AppStrings.correct].obs;

  RxInt currentIndex = 0.obs;
}