import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/review_mode_model/review_mode_model.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/inner_widget/delete_popup.dart';
import 'package:get/get.dart';

class QuizQuestionController extends GetxController {
  RxList<String> tabList = ["New", "Deu"].obs;

  RxInt tabIndex = 0.obs;
  Rx<Status> rxRequestStatus = Status.loading.obs;

  showDeletePopUp({required String id}) {
    debugPrint("=============================>> id $id");
    return showDialog(
        context: Get.context!,
        builder: (context) {
          return AlertDialog(
            backgroundColor: AppColors.primary,
            content: ShowDeletePopup(
              questionId: id,
            ),
          );
        });
  }

//====================================== Get Review Mode Data =======================
  RxList<ReviewModeModel> reviewModeList = <ReviewModeModel>[].obs;

  void getAllReviewMode() async {
    final id = await SharePrefsHelper.getString(AppConstants.userId);

    var response = await ApiClient.getData(ApiUrl.getReviewModeQuestion(
        userId: id, condition: tabIndex.value == 0 ? "new" : "due"));

    if (response.statusCode == 200) {
      resetColor();
      isAnswered.value = false;
      reviewModeList.value = List<ReviewModeModel>.from(
          response.body["data"].map((x) => ReviewModeModel.fromJson(x)));

      rxRequestStatus.value = Status.completed;
      refresh();

      debugPrint(
        "reviewModeList ${reviewModeList.length}",
      );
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
  //===================================== Review Mode User after answer ================

  Rx<Color> optionsA = AppColors.white.obs;
  Rx<Color> optionsB = AppColors.white.obs;
  Rx<Color> optionsC = AppColors.white.obs;
  Rx<Color> optionsD = AppColors.white.obs;
  Rx<Color> optionsE = AppColors.white.obs;
  RxBool isCorrect = false.obs;
  RxBool isAnswered = false.obs;

  void reviewModeAnswer(
      {required String questionId,
      required String option,
      required String answer,
      required String optionName}) async {
    if (isAnswered.value == false) {
      isAnswered.value = true;
      selectedQuestionId.value = questionId;
      selectedAnswer.value = option;

      if (option == answer) {
        isCorrect.value = true;
        if (optionName == "A") optionsA.value = AppColors.green;
        if (optionName == "B") optionsB.value = AppColors.green;
        if (optionName == "C") optionsC.value = AppColors.green;
        if (optionName == "D") optionsD.value = AppColors.green;
        if (optionName == "E") optionsE.value = AppColors.green;
        refresh();
      } else {
        isCorrect.value = false;
        if (optionName == "A") optionsA.value = AppColors.red;
        if (optionName == "B") optionsB.value = AppColors.red;
        if (optionName == "C") optionsC.value = AppColors.red;
        if (optionName == "D") optionsD.value = AppColors.red;
        if (optionName == "E") optionsE.value = AppColors.red;
        refresh();
      }
    }
  }

//=================================== Get Review Mode Data =======================

  RxString selectedAnswer = "".obs;
  RxString selectedQuestionId = "".obs;

  nextButtonAction() async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    if (!isAnswered.value) {
      showCustomSnackBar("Please answer the question first", isError: true);
      return;
    }

    var body = {
      "userId": userId,
      "questionId": selectedQuestionId.value,
      "isCurrect": isCorrect.value,
      "performAnswer": selectedAnswer.value,
    };

    var response =
        await ApiClient.postData(ApiUrl.submitReviewMode, jsonEncode(body));

    if (response.statusCode == 200) {
      isAnswered.value = false;
      optionsA.value = AppColors.white;
      optionsB.value = AppColors.white;
      optionsC.value = AppColors.white;
      optionsD.value = AppColors.white;
      optionsE.value = AppColors.white;

      refresh();
      getAllReviewMode();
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

  //=================================== Delete Review Mode Question ================================

  deleteReviewModeQuestion({required String questionId}) async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var body = {"userId": userId, "_mainId": questionId};

    var response = await ApiClient.deleteData(ApiUrl.deleteReviwMode,
        body: jsonEncode(body));

    if (response.statusCode == 200) {
      getAllReviewMode();

      showCustomSnackBar('Question deleted successfully', isError: false);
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

  resetColor() {
    optionsA = AppColors.white.obs;
    optionsB = AppColors.white.obs;
    optionsC = AppColors.white.obs;
    optionsD = AppColors.white.obs;
    optionsE = AppColors.white.obs;
    isCorrect = false.obs;
    isAnswered = false.obs;
    refresh();
  }

  @override
  void onInit() {
    getAllReviewMode();
    super.onInit();
  }
}
