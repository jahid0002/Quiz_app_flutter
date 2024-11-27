import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/set_dafault_time_screen/review_mode_model/review_mode_model.dart';
import 'package:get/get.dart';

class QuizQuestionController extends GetxController {
  RxList<String> tabList = ["New 23", "Deu 47"].obs;

  RxInt tabIndex = 0.obs;
  Rx<Status> rxRequestStatus = Status.loading.obs;

//====================================== Get Review Mode Data =======================
  RxList<ReviewModeModel> reviewModeList = <ReviewModeModel>[].obs;

  getAllReviewMode() async {
    final id = await SharePrefsHelper.getString(AppConstants.userId);

    var response = await ApiClient.getData(ApiUrl.getReviewModeQuestion(
        userId: id, condition: tabIndex.value == 0 ? "new" : "due"));

    if (response.statusCode == 200) {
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

  @override
  void onInit() {
    getAllReviewMode();
    super.onInit();
  }
}
