import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/info_screen/info_model/info_model.dart';
import 'package:get/get.dart';

class InfoController extends GetxController{

  RxInt currentIndex = 0.obs;
  late PageController pageController;

/*  @override
  void onInit() {
    pageController = PageController(initialPage: currentIndex.value);
    getInfoRetrieve();
    super.onInit();
  }*/




  //=========================== Get Info Retrieve ===============================//
  final rxRequestStatus = Status.loading.obs;
  void setRxRequestStatus(Status value) {
    rxRequestStatus.value = value;
  }

  RxList<InfoModel> infoModel = <InfoModel>[].obs;
  Future<void> getInfoRetrieve() async {
    var response = await ApiClient.getData(ApiUrl.infoRetrieve);

    if (response.statusCode == 200) {
      try {
        rxRequestStatus.value = Status.completed;
        //var data = response.body["data"];
        infoModel.value = List<InfoModel>.from(response.body["data"].map((x) => InfoModel.fromJson(x)));
        // SharePrefsHelper.setString(AppConstants.userId, infoModel.value.id);
        // initProfileTextField(profileModel.value);
        debugPrint(
            '======================================>Profile Image ${infoModel.value}');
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
    pageController = PageController(initialPage: currentIndex.value);
    getInfoRetrieve();
    super.onInit();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}