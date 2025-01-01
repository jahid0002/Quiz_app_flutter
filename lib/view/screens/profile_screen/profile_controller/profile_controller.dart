// ignore_for_file: unnecessary_brace_in_string_interps

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/home_model/ads_model.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/home_model/sponser_model.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_model/profile_model.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/review_mode_model/review_mode_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../helper/shared_prefe/shared_prefe.dart';

class ProfileController extends GetxController {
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
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var response =
        await ApiClient.getData(ApiUrl.getUserProfile(userId: userId));

    if (response.statusCode == 200) {
      try {
        var data = response.body["data"];
        profileModel.value = ProfileModel.fromJson(data);

        initProfileTextField(profileModel.value);
        debugPrint(
            '======================================>Profile Image ${profileModel.value}');
        setRxRequestStatus(Status.completed);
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

  ///================= Update Profile ===================
  Rx<TextEditingController> fullNameController = TextEditingController().obs;
  Rx<TextEditingController> countryController = TextEditingController().obs;
  Rx<TextEditingController> universityController = TextEditingController().obs;
  Rx<TextEditingController> professionController = TextEditingController().obs;

  RxString countrySortName = "".obs;
  RxString countryFlagUrl = "".obs;

  initProfileTextField(ProfileModel model) {
    fullNameController.value.text = model.fullName ?? '';
    countryController.value.text = model.country?.common ?? '';
    universityController.value.text = model.university ?? '';
    professionController.value.text = model.profession ?? '';

    countrySortName.value = model.country?.shortName ?? '';
    countryFlagUrl.value = model.country?.flagUrl ?? '';
  }

  //======================================== Update Profile ==============================

  RxBool updateLoading = false.obs;
  Future<void> updateUserProfile() async {
    // final userId = await SharePrefsHelper.getString(AppConstants.userId);
    final id = await SharePrefsHelper.getString(AppConstants.userId);
    debugPrint("===================================>${id}");
    updateLoading.value = true;
    refresh();
    Map<String, dynamic> body = {
      "fullName": fullNameController.value.text,
      "country": {
        "common": countryController.value.text,
        "shortName": countrySortName.value,
        "flagUrl": countryFlagUrl.value,
      },
      "university": universityController.value.text,
      "profession": professionController.value.text,
    };
    Map<String, String> body2 = {};
    var respons = profileImage.value == null
        ? await ApiClient.patchData(
            ApiUrl.updateProfile(userId: id), jsonEncode(body))
        : await ApiClient.patchMultipartData(
            ApiUrl.updateProfileImage(userId: id), body2,
            multipartBody: [MultipartBody('image', profileImage.value!)]);

    if (respons.statusCode == 200) {
      updateLoading.value = false;
      profileImage.value = null;
      getUserProfile();
      profileModel.refresh();
      refresh();
      Get.offAllNamed(AppRoutes.profileScreen);
    } else {
      updateLoading.value = false;
      refresh();
      ApiChecker.checkApi(respons);
    }
  }

  //================================= Create New Password ============================

  Rx<TextEditingController> oldPasswordController = TextEditingController().obs;
  Rx<TextEditingController> newPasswordController = TextEditingController().obs;
  Rx<TextEditingController> confirmPasswordController =
      TextEditingController().obs;

  RxBool createPasswordLoading = false.obs;

  Future<void> createNewPassword() async {
    final id = await SharePrefsHelper.getString(AppConstants.userId);
    debugPrint("===================================>${id}");
    createPasswordLoading.value = true;
    refresh();
    var body = {
      "id": id,
      "oldPassword": oldPasswordController.value.text,
      "newPassword": newPasswordController.value.text,
    };
    // await Future.delayed(const Duration(seconds: 2));
    var response =
        await ApiClient.postData(ApiUrl.createNewPassword, jsonEncode(body));
    if (response.statusCode == 200) {
      createPasswordLoading.value = false;
      refresh();
      showCustomSnackBar(response.body['message'], isError: false);
      //Get.offAndToNamed(AppRoutes.signInScreen);
    } else {
      createPasswordLoading.value = false;
      refresh();
      showCustomSnackBar(response.body['message'], isError: true);
      ApiChecker.checkApi(response);
    }
    refresh();
  }

  ///===================== Review Mode Get Api============

  final rxReviewModeStatus = Status.loading.obs;
  void setReviewModeStatus(Status value) => rxReviewModeStatus.value = value;

  Rx<ReviewModeModel2> reviewModeModel = ReviewModeModel2().obs;

  Future<void> getReviewMode() async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var response =
        await ApiClient.getData(ApiUrl.getReviewMode(userId: userId));
    if (response.statusCode == 200) {
      try {
      
        var data = response.body["data"];
        reviewModeModel.value = ReviewModeModel2.fromJson(data);
        refresh();
        initReviewModeTextField(reviewModeModel.value); 
        //initProfileTextField(reviewModeModel.value);
        debugPrint(
            '======================================> Image ${reviewModeModel.value.toJson()}'); 
              rxReviewModeStatus.value = Status.completed;
        refresh();
      } catch (e) {
        // Catch parsing issues
        setReviewModeStatus(Status.error);
        debugPrint("Parsing error: $e");
        refresh();
      }
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        setReviewModeStatus(Status.internetError);
      } else {
        setReviewModeStatus(Status.error);
      }
      ApiChecker.checkApi(response);
      refresh();
    }
  }

  void initReviewModeTextField(ReviewModeModel2 model) {
    if (model.intervalSettings != null) {
      set1Controller.value.text = model.intervalSettings?[0].toString() ?? "0";
      set2Controller.value.text = model.intervalSettings?[1].toString() ?? "0";
      set3Controller.value.text = model.intervalSettings?[2].toString() ?? "0";
      set4Controller.value.text = model.intervalSettings?[3].toString() ?? "0";
      set5Controller.value.text = model.intervalSettings?[4].toString() ?? "0";
      set6Controller.value.text = model.intervalSettings?[5].toString() ?? "0";
      set7Controller.value.text = model.intervalSettings?[6].toString() ?? "0";

      set1.value = double.parse(model.intervalSettings?[0].toString() ?? "0");
      set2.value = double.parse(model.intervalSettings?[1].toString() ?? "0");
      set3.value = double.parse(model.intervalSettings?[2].toString() ?? "0");
      set4.value = double.parse(model.intervalSettings?[3].toString() ?? "0");
      set5.value = double.parse(model.intervalSettings?[4].toString() ?? "0");
      set6.value = double.parse(model.intervalSettings?[5].toString() ?? "0");
      set7.value = double.parse(model.intervalSettings?[6].toString() ?? "0");
    }
  }

  ///============ Review Mode Setting =====================
  Rx<TextEditingController> set1Controller = TextEditingController().obs;
  Rx<TextEditingController> set2Controller = TextEditingController().obs;
  Rx<TextEditingController> set3Controller = TextEditingController().obs;
  Rx<TextEditingController> set4Controller = TextEditingController().obs;
  Rx<TextEditingController> set5Controller = TextEditingController().obs;
  Rx<TextEditingController> set6Controller = TextEditingController().obs;
  Rx<TextEditingController> set7Controller = TextEditingController().obs; 

   setvalue({required String value,required int index}){
     switch(index){
     case 0:  set1.value = double.parse(value) ;
     case 1: set2.value = double.parse(value);
     case 2: set3.value = double.parse(value);
     case 3: set4.value = double.parse(value);
     case 4: set5.value = double.parse(value);
     case 5: set6.value = double.parse(value);
     case 6: set7.value = double.parse(value); 

   }


   }


  RxDouble set1 = 0.0.obs;
  RxDouble set2 = 0.0.obs;
  RxDouble set3 = 0.0.obs;
  RxDouble set4 = 0.0.obs;
  RxDouble set5 = 0.0.obs;
  RxDouble set6 = 0.0.obs;
  RxDouble set7 = 0.0.obs;

  RxBool reviewModeLoading = false.obs;

  Future<void> updateReviewMode() async {
    final id = await SharePrefsHelper.getString(AppConstants.userId);
    debugPrint("===================================>${id}");
    reviewModeLoading.value = true;
    refresh();
    var body = {
      "intervals": [
        set1.value,
        set2.value,
        set3.value,
        set4.value,
        set5.value,
        set6.value,
        set7.value,
      ]
    };
    // await Future.delayed(const Duration(seconds: 2));
    var response = await ApiClient.patchData(
        ApiUrl.updateReviewMode(userId: id), jsonEncode(body));
    if (response.statusCode == 200) {
      reviewModeLoading.value = false;
      refresh();
      // showCustomSnackBar(response.body['message'], isError: false);
      //Get.offAndToNamed(AppRoutes.signInScreen);
      getReviewMode();
      Get.back();
    } else {
      reviewModeLoading.value = false;
      refresh();
      showCustomSnackBar(response.body['message'], isError: true);
      ApiChecker.checkApi(response);
    }
    refresh();
  }

//===================================== Get Resend Match ==========================

  //=================================================== Get Sponser And Ads =================================

  Rx<SponserModel> sponserModel = SponserModel().obs;

  getSponser() async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var response = await ApiClient.getData(ApiUrl.getSponsor(userId: userId));
    if (response.statusCode == 200) {
      sponserModel.value = SponserModel.fromJson(response.body["data"]);
    } else {
      ApiChecker.checkApi(response);
    }
  }

  Rx<AdsModel> adsModel = AdsModel().obs;

  getAds() async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var response = await ApiClient.getData(ApiUrl.getAdds(userId: userId));
    if (response.statusCode == 200) {
      adsModel.value = AdsModel.fromJson(response.body["data"]);
    } else {
      ApiChecker.checkApi(response);
    }
  }
  //=================================================== find univercity ================================

  RxList<VersityNameModel> univercityList = <VersityNameModel>[].obs;
  searchUnivercity() async {
    var response = await ApiClient.getData(
        ApiUrl.getVersityList(query: universityController.value.text));

    if (response.statusCode == 200) {
      univercityList.value = List<VersityNameModel>.from(
          response.body["data"].map((x) => VersityNameModel.fromJson(x)));
      refresh();
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: false);
        return;
      }
    }
  }

  //=================================================== find univercity ================================

  RxList<Country> countriesList = <Country>[].obs;

  void fetchCountries() async {
    var response = await ApiClient.getData(ApiUrl.getCountryList);
    if (response.statusCode == 200) {
      countriesList.value = List<Country>.from(
          response.body["data"].map((x) => Country.fromJson(x)));
      refresh();
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: false);
        return;
      }
    }
  }

  @override
  void onInit() { 
    getSponser();
    getAds();
    getUserProfile();
    getReviewMode();

   
    fetchCountries(); 
    
    super.onInit();
  }
}

class Country {
  String? common;
  String? shortName;
  String? flagUrl;

  Country({
    this.common,
    this.shortName,
    this.flagUrl,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
        common: json["common"],
        shortName: json["shortName"],
        flagUrl: json["flagUrl"],
      );

  Map<String, dynamic> toJson() => {
        "common": common,
        "shortName": shortName,
        "flagUrl": flagUrl,
      };
}

class CustomPopupmenuButton2 extends StatelessWidget {
  const CustomPopupmenuButton2({
    super.key,
    required this.onChanged,
    this.icons,
    required this.items,
  });

  final List<Country> items;
  final ValueChanged<Country> onChanged;
  final IconData? icons;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      color: AppColors.white,
      icon: Icon(
        icons ?? Icons.arrow_drop_down,
        color: AppColors.primary,
      ),
      itemBuilder: (context) => List.generate(items.length, (index) {
        return PopupMenuItem(
          onTap: () => onChanged(items[index]),
          child: CustomText(
            textAlign: TextAlign.center,
            text: items[index].common ?? '',
            color: AppColors.primary,
            fontSize: 14.w,
            fontWeight: FontWeight.w300,
          ),
        );
      }),
    );
  }
}
