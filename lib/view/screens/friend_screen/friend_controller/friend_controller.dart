import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/friend_model2.dart';
import 'package:get/get.dart';

class FriendController extends GetxController { 


  Rx<Status> status = Status.loading.obs;
  RxList<FriendModel2> friendList = <FriendModel2>[].obs;

  void getAllFriends() async {
    final id = await SharePrefsHelper.getString(AppConstants.userId);

    var response = await ApiClient.getData(ApiUrl.getAllFriends(id: id));

    if (response.statusCode == 200) {
      friendList.value = List<FriendModel2>.from(
          response.body["data"]["friends"].map((x) => FriendModel2.fromJson(x))); 

          debugPrint("friendList length ===========>>>>>>>>>>>>${friendList.length}");
      status.value = Status.completed;
      refresh();
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        status.value = Status.internetError;
      } else {
        status.value = Status.error;
      }
      ApiChecker.checkApi(response);
      refresh();
    }
  } 


  @override
  void onInit() {
    getAllFriends();
    super.onInit();
  }
}
