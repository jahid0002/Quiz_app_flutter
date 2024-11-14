import 'package:flutter/cupertino.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/terms_condition_screen/terms_model/terms_model.dart';
import 'package:get/get.dart';

class TermsConditionController extends GetxController {
  RxBool isCheck = false.obs;
  //=========================== Get Privacy Policy ===============================//
  final rxRequestStatus = Status.loading.obs;
  void setRxRequestStatus(Status value) {
    rxRequestStatus.value = value;
  }

  Rx<TermsModel> termsModel = TermsModel().obs;

  Future<void> getTermsCondition() async {
    var response = await ApiClient.getData(ApiUrl.termsCondition);

    if (response.statusCode == 200) {
      try {
        rxRequestStatus.value = Status.completed;

       // var data = response.body["data"];
        termsModel.value = TermsModel();

        // SharePrefsHelper.setString(AppConstants.userId, profileModel.value.id);
        // initProfileTextField(profileModel.value);
        debugPrint(
            '======================================>Profile Image ${termsModel.value}');
        refresh();
      } catch (e) {
        // Catch parsing issues
        setRxRequestStatus(Status.error);
        debugPrint("Parsing error: $e");
        refresh();
      }
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        setRxRequestStatus(Status.internetError);
      } else {
        setRxRequestStatus(Status.error);
      }
      ApiChecker.checkApi(response);
      refresh();
    }
  }
  @override
  void onInit() {
    getTermsCondition();
    super.onInit();
  }
}
