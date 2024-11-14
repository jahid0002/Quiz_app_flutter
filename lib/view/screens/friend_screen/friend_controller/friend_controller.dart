import 'package:flutter/cupertino.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/friend_model.dart';
import 'package:get/get.dart';

class FriendController extends GetxController {
  //=========================== Get Profile ===============================//
  final rxRequestStatus = Status.loading.obs;
  void setRxRequestStatus(Status value) => rxRequestStatus.value = value;

  Rx<FriendsModel> friendsModel = FriendsModel().obs;

  Future<void> getUserProfile() async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var response =
        await ApiClient.getData(ApiUrl.getUserProfile(userId: userId));

    if (response.statusCode == 200) {
      try {
        setRxRequestStatus(Status.completed);

        var data = response.body["data"];
        friendsModel.value = FriendsModel.fromJson(data);

        SharePrefsHelper.setString(AppConstants.userId, friendsModel.value.id);
        //initProfileTextField(friendsModel.value);
        debugPrint(
            '======================================>Profile Image ${friendsModel.value}');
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
  //=========================Search Friend==============================//

  RxList<String> cetagoryList = [
    AppStrings.name,
    AppStrings.email2,
    AppStrings.country2,
    AppStrings.profession2,
    AppStrings.university2
  ].obs;

RxString currentCetagory = AppStrings.name.obs;
  RxInt cetagoryIndex = 0.obs;

String getCetagoryPrams(){
  switch (currentCetagory.value) {
    case AppStrings.name:
      return "fullName";
    case AppStrings.email2:
      return "email";
    case AppStrings.country2:
      return "country";
    case AppStrings.profession2:
      return "profession";
    case AppStrings.university2:
      return "university";
    default:
      return "fullName";
  }
}


}
