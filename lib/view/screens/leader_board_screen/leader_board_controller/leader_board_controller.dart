import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:get/get.dart';

class LeaderBoardController extends GetxController {
  RxList<String> tabNamelist =
      <String>[AppStrings.weekly, AppStrings.monthly].obs;

  RxInt currentIndex = 0.obs;
}