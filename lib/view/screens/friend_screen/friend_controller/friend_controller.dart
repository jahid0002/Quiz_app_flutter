// import 'dart:convert';

// import 'package:flutter/cupertino.dart';
// import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
// import 'package:flutter_project_quiz_app/service/api_check.dart';
// import 'package:flutter_project_quiz_app/service/api_client.dart';
// import 'package:flutter_project_quiz_app/service/api_url.dart';
// import 'package:flutter_project_quiz_app/service/socket_service.dart';
// import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
// import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
// import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
// import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/friend_model.dart';
// import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/quiz_model.dart';
// import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/loading_quiz_screen.dart';
// import 'package:flutter_project_quiz_app/view/screens/partner_screen/partner_screen.dart';
// import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_model/profile_model.dart';
// import 'package:get/get.dart';

// class FriendController extends GetxController {
//   //=========================== Get Profile ===============================//
//   final rxRequestStatus = Status.loading.obs;
//   void setRxRequestStatus(Status value) => rxRequestStatus.value = value;

//   Rx<FriendsModel> friendsModel = FriendsModel().obs;

//   Future<void> getUserProfile() async {
//     final userId = await SharePrefsHelper.getString(AppConstants.userId);

//     var response =
//         await ApiClient.getData(ApiUrl.getUserProfile(userId: userId));

//     if (response.statusCode == 200) {
//       try {
//         setRxRequestStatus(Status.completed);

//         var data = response.body["data"];
//         friendsModel.value = FriendsModel.fromJson(data);

//         SharePrefsHelper.setString(AppConstants.userId, friendsModel.value.id);
//         //initProfileTextField(friendsModel.value);
//         debugPrint(
//             '======================================>Profile Image ${friendsModel.value}');
//         refresh();
//       } catch (e) {
//         // Catch parsing issues
//         setRxRequestStatus(Status.error);
//         debugPrint("Parsing error: $e");
//         refresh();
//       }
//     } else {
//       if (response.statusText == ApiClient.somethingWentWrong) {
//         setRxRequestStatus(Status.internetError);
//       } else {
//         setRxRequestStatus(Status.error);
//       }
//       ApiChecker.checkApi(response);
//       refresh();
//     }
//   }
//   //=========================Search Friend==============================//

//   RxList<String> cetagoryList = [
//     AppStrings.name,
//     AppStrings.email2,
//     AppStrings.country2,
//     AppStrings.profession2,
//     AppStrings.university2
//   ].obs;

//   RxString currentCetagory = AppStrings.name.obs;
//   RxInt cetagoryIndex = 0.obs;
//   //========================== Search Selected Cetagory ==========================//
//   String getCetagoryPrams() {
//     switch (currentCetagory.value) {
//       case AppStrings.name:
//         return "fullName";
//       case AppStrings.email2:
//         return "email";
//       case AppStrings.country2:
//         return "country";
//       case AppStrings.profession2:
//         return "profession";
//       case AppStrings.university2:
//         return "university";
//       default:
//         return "fullName";
//     }
//   }

//   Rx<TextEditingController> searchController = TextEditingController().obs;

//   RxList<ProfileModel> searchList = <ProfileModel>[].obs;

//   Future<void> searchFriend({required String searchValue}) async {
//     final String cetagory = getCetagoryPrams();

//     var response = await ApiClient.getData(
//       ApiUrl.friendSearch(
//         cetagory: cetagory,
//         query: searchValue,
//       ),
//     );

//     if (response.statusCode == 200) {
//       try {
//         setRxRequestStatus(Status.completed);

//         var data = response.body["data"];
//         searchList.value =
//             List<ProfileModel>.from(data.map((x) => ProfileModel.fromJson(x)));

//         searchList.refresh();

//         debugPrint(
//             // ignore: invalid_use_of_protected_member
//             '======================================>Profile Image ${searchList.value}');
//         refresh();
//       } catch (e) {
//         // Catch parsing issues
//         setRxRequestStatus(Status.error);
//         debugPrint("Parsing error: $e");
//         refresh();
//       }
//     } else {
//       if (response.statusText == ApiClient.somethingWentWrong) {
//         setRxRequestStatus(Status.internetError);
//       } else {
//         setRxRequestStatus(Status.error);
//       }
//       ApiChecker.checkApi(response);
//       refresh();
//     }
//   }

//   //============================================ Play Friend ================================
//   Rx<QuizModel> quizModel = QuizModel().obs;
//   RxBool playStartLoading = false.obs;

//   playFriend({required String friendId}) async {
//     playStartLoading.value = true; 
//     quizModel.value = QuizModel();
//     refresh(); 


//     final userId = await SharePrefsHelper.getString(AppConstants.userId);

//     var body = {
//       "participantA": userId,
//       "participantB": friendId,
//     };

//     var response =
//         await ApiClient.postData(ApiUrl.playFriend, jsonEncode(body));

//     if (response.statusCode == 201) {
//       playStartLoading.value = false;
//       refresh();
//       showCustomSnackBar(response.body["message"], isError: false);
//       // Get.offAllNamed(AppRoutes.homeScreen);
//       quizModel.value = QuizModel.fromJson(response.body["data"]);  
//       refresh();
//       debugPrint(
//           '======================================>Play Friend ${quizModel.value.toJson()}');
//       Get.to(() =>  PartnerScreen(quizModel: quizModel.value,)); 
//      // startQuiz();
//       // Get.to(() => const LoadingQuizScreen(

//       //     ));
//     } else {
//       if (response.statusText == ApiClient.somethingWentWrong) {
//         playStartLoading.value = false;
//         refresh();
//       } else {
//         playStartLoading.value = false;
//         refresh();
//       }
//       ApiChecker.checkApi(response);
//     }
//   }

//   startQuiz() async {
//     debugPrint("Start Quiz Socket===========>>>>>>>>>>>>");
//     SocketApi.socket.on("quiz-start", (dynamic value) async {
//       debugPrint("Notification Socket===========>>>>>>>>>>>>$value");
//       // ignore: unused_local_variable
//       Map<String, dynamic> getresponse = await value;
//       if (getresponse["status"] == "ready") {
//         debugPrint("Play Game===========>>>>>>>>>>>>");
//         // Get.toNamed(AppRoutes.loadingQuizScreen);
//         Get.to(() =>  LoadingQuizScreen());
//         //  Get.to(()=> QuizScreen(whoAreYou: AppStrings.participantA,));
//       }
//       refresh();
//     });
//   }

//   @override
//   void onInit() {
//     startQuiz();
//     super.onInit();
//   }
// }
