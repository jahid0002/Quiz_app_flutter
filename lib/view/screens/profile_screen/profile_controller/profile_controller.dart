import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_model/profile_model.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../helper/shared_prefe/shared_prefe.dart';

class ProfileController extends GetxController{
  RxBool firstValue = false.obs;
  //===================================== Get Profile Image ==================================
  Rx<File?> profileImage = Rx<File?>(null); // Initialize Rx variable properly

  Future<void> getFileImage() async {
    debugPrint("=============================> image Click");

    final image = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (image != null) {
      debugPrint("=============================> image path ${image.path}");
      profileImage.value = File(image.path); // Automatically triggers UI update
    }
  }


  //=========================== Get Profile ===============================//
  final rxRequestStatus = Status.loading.obs;
  void setRxRequestStatus(Status value) => rxRequestStatus.value = value;

  Rx<ProfileModel> profileModel = ProfileModel().obs;

  Future<void> getUserProfile() async {
     final  userId = await SharePrefsHelper.getString(AppConstants.userId);

    var response = await ApiClient.getData(ApiUrl.getUserProfile(userId: userId));

    if (response.statusCode == 200) {
      try {
        setRxRequestStatus(Status.completed);

        var data = response.body["data"];
        profileModel.value = ProfileModel.fromJson(data);

       // SharePrefsHelper.setString(AppConstants.userId, profileModel.value.id);
       // initProfileTextField(profileModel.value);
        debugPrint('======================================>Profile Image ${profileModel.value}');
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
    getUserProfile();
    super.onInit();
  }
}