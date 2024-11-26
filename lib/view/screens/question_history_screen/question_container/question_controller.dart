import 'package:flutter/foundation.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/question_histroy_model/question_history_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class QuestionHistoryController extends GetxController {
  RxList<String> tabNamelist = <String>[
    AppStrings.allQuestion,
    AppStrings.incorrect,
    AppStrings.correct
  ].obs;

  RxInt currentIndex = 0.obs;

  //================ Get All Question History Model ============================

  Rx<Status> rxRequestStatus = Status.loading.obs;

  RxList<QuestionHistoryModel> questionHistoryList =
      <QuestionHistoryModel>[].obs;

  getAllQuestionHistory() async {
    debugPrint(currentIndex.value.toString());

    final id = await SharePrefsHelper.getString(AppConstants.userId);

    var response = currentIndex.value == 0
        ? await ApiClient.getData(ApiUrl.questionHistory(userId: id))
        : await ApiClient.getData(ApiUrl.questionHistoryCorrectAndIncorrect(
            userId: id, type: currentIndex.value == 1 ? false : true));

    if (response.statusCode == 200) { 




    if(currentIndex.value == 0){
        questionHistoryList.value = List<QuestionHistoryModel>.from(response
          .body["data"]["questions"]
          .map((x) => QuestionHistoryModel.fromJson(x)));
    }else{
      questionHistoryList.value = List<QuestionHistoryModel>.from(response
          .body["data"]
          .map((x) => QuestionHistoryModel.fromJson(x)));
    }

      rxRequestStatus.value = Status.completed;
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        rxRequestStatus.value = Status.internetError;
      } else {
        rxRequestStatus.value = Status.error;
      }
      ApiChecker.checkApi(response);
      refresh();
    }
  }

  // RxList<QuestionHistoryModel> correctAndIncrorrectQuestionHistoryList =
  //     <QuestionHistoryModel>[].obs;

  //       correctAndIncrorrectQuestionHistory() async {
  //   final id = await SharePrefsHelper.getString(AppConstants.userId);

  //   var response = await ApiClient.getData(ApiUrl.questionHistoryCorrectAndIncorrect(userId: id, type: i));

  //   if (response.statusCode == 200) {
  //     questionHistoryList.value = List<QuestionHistoryModel>.from(response
  //         .body["data"]["questions"]
  //         .map((x) => QuestionHistoryModel.fromJson(x)));

  //     rxRequestStatus.value = Status.completed;
  //   } else {
  //     if (response.statusText == ApiClient.somethingWentWrong) {
  //       rxRequestStatus.value = Status.internetError;
  //     } else {
  //       rxRequestStatus.value = Status.error;
  //     }
  //     ApiChecker.checkApi(response);
  //     refresh();
  //   }
  // }

  @override
  void onInit() {
    getAllQuestionHistory();
    super.onInit();
  }

  //================================ Date Filter ================================
  String formatDate(String isoDate) {
    DateTime parsedDate = DateTime.parse(isoDate);
    return DateFormat('dd MMM').format(parsedDate);
  }
}
