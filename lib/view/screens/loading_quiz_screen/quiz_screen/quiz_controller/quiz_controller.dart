// // ignore_for_file: unused_local_variable

// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
// import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
// import 'package:flutter_project_quiz_app/service/api_check.dart';
// import 'package:flutter_project_quiz_app/service/api_client.dart';
// import 'package:flutter_project_quiz_app/service/api_url.dart';
// import 'package:flutter_project_quiz_app/service/socket_service.dart';
// import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
// import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
// import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/quiz_model.dart';

// import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_model/invitation_model2.dart';
// import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/loading_quiz_screen.dart';
// import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_model/quiz_model.dart';
// import 'package:flutter_project_quiz_app/view/screens/partner_screen/partner_screen.dart';
// import 'package:get/get.dart';

// class QuizController extends GetxController {
//   Rx<QuizModel> quizModel = QuizModel().obs;
//   Rx<InvitationModel2> invitationModel = InvitationModel2().obs;

// //================================= Socket ================================

//   Rx<FinalResultModel> finalResultModel = FinalResultModel().obs;

//   finishQuiz() async {
//     debugPrint("Final Result Socket===========>>>>>>>>>>>>");
//     SocketApi.socket.on("get-result", (dynamic value) async {
//       debugPrint("Final Result Socket===========>>>>>>>>>>>>$value");

//       Map<String, dynamic> getresponse = await value;

//       finalResultModel.value = FinalResultModel.fromJson(getresponse);
//       debugPrint(
//           "Final Result Socket===========>>>>>>>>>>>>${finalResultModel.value}");

//       if (finalResultModel.value.result != null) {
//         Get.toNamed(AppRoutes.quizSuccess);
//       }

//       refresh();
//     });
//   }

//   //==================================== Rematch ================================

// //========================================= Send Invitation ================================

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
//       quizModel.value = QuizModel();
//       playStartLoading.value = false;
//       refresh();
//       showCustomSnackBar(response.body["message"], isError: false);
//       // Get.offAllNamed(AppRoutes.homeScreen);
//       quizModel.value = QuizModel.fromJson(response.body["data"]);
//       refresh();
//       debugPrint(
//           '======================================>Play Friend ${quizModel.value.toJson()}');
//       Get.to(() => PartnerScreen(
//             quizModel: quizModel.value,
//           ));
//       // startQuiz();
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

//   //=============================== Receive Invitation ================================

//   Rx<InvitationModel2> newInvitation = InvitationModel2().obs;

//   listenNewNotification() async {
//     debugPrint("Faction Socket===========>>>>>>>>>>>>");
//     SocketApi.socket.on("quiz-invitation", (dynamic value) async {
//       debugPrint("Notification Socket===========>>>>>>>>>>>>$value");
//       debugPrint("Notification Socket end ===========>>>>>>>>>>>>");

//       Map<String, dynamic> getresponse = await value;

//       // Refreshing the UI with new invitations
//       refresh();
//       try {
//         debugPrint("init value ===========>>>>>>>>>>>>");
//         newInvitation.value = InvitationModel2.fromJson(getresponse);
//         debugPrint("init end ===========>>>>>>>>>>>>");
//        refresh();
//         debugPrint(
//             "newInvitation q length ===========>>>>>>>>>>>>${newInvitation.value.quiz?.questions?.length}");
//       } catch (e, stackTrace) {
//         debugPrint("Error parsing invitation: $e");
//         debugPrint("StackTrace: $stackTrace");
//       }
//     });
//   }

//   //======================================== Send Accept Event =============================

//   sendAcceptEvent({required InvitationModel2 data}) async {
//     var response = {
//       "quizId": data.quizId.toString(),
//       "participantId": data.quiz?.participantB?.id,
//       "quiz": data.toJson(),
//     };

// //====================== Net Cannected Condition ================================
//     SocketApi.sendEvent("accept-quiz", response);

//     debugPrint("Send Event Socket===========>>>>>>>>>>>>");

//     invitationModel.value = data;
//     newInvitation.value = InvitationModel2();
//     refresh();

//     debugPrint(
//         "invitationModel ============>>>>>>>jjj>>>>>${invitationModel.value.toJson()}");

//     Get.to(() =>  LoadingQuizScreen());
//   }

//   //============================= Receive Accept Event ================================

//   receivedAcceptEvent() async {
//     debugPrint("Start Quiz Socket===========>>>>>>>>>>>>");
//     SocketApi.socket.on("quiz-start", (dynamic value) async {
//       debugPrint("Notification Socket===========>>>>>>>>>>>>$value");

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
//     finishQuiz();
//     listenNewNotification();
//     receivedAcceptEvent();
//     super.onInit();
//   }
// }

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/friend_model.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/quiz_model.dart';
import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_model/invitation_model2.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/loading_quiz_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_model/quiz_model.dart';
import 'package:flutter_project_quiz_app/view/screens/partner_screen/partner_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_model/profile_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuizController extends GetxController {
//=============================== Friend / Send Invitation Controller ================================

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
  //========================== Search Selected Cetagory ==========================//
  String getCetagoryPrams() {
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

  //============================ Search Friend =============================

  Rx<TextEditingController> searchController = TextEditingController().obs;

  RxList<ProfileModel> searchList = <ProfileModel>[].obs;

  Future<void> searchFriend({required String searchValue}) async {
    final String cetagory = getCetagoryPrams();

    var response = await ApiClient.getData(
      ApiUrl.friendSearch(
        cetagory: cetagory,
        query: searchValue,
      ),
    );

    if (response.statusCode == 200) {
      try {
        setRxRequestStatus(Status.completed);

        var data = response.body["data"];
        searchList.value =
            List<ProfileModel>.from(data.map((x) => ProfileModel.fromJson(x)));

        searchList.refresh();

        debugPrint(
            // ignore: invalid_use_of_protected_member
            '======================================>Profile Image ${searchList.value}');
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

  //============================================ Play Friend ================================
  Rx<QuizModel> quizModel = QuizModel().obs;
  RxBool playStartLoading = false.obs;

  playFriend({required String friendId, bool? isOneVsOne = false}) async {
    playStartLoading.value = true;
    quizModel.value = QuizModel();
    refresh();

    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var body = {
      "participantA": userId,
      "participantB": friendId,
    };

    var body2 = {"player": friendId};

    var response = isOneVsOne!
        ? await ApiClient.postData(ApiUrl.playRandom, jsonEncode(body2))
        : await ApiClient.postData(ApiUrl.playFriend, jsonEncode(body));

    if (response.statusCode == 201) {
      //=================== Reject Invitation Listener ===================== 
      isFirstTime.value = true; 
      refresh();
      rejectInvitationListener();
      playStartLoading.value = false;
      refresh();
      showCustomSnackBar(response.body["message"], isError: false);
      // Get.offAllNamed(AppRoutes.homeScreen);
      quizModel.value = QuizModel.fromJson(response.body["data"]);

      SharePrefsHelper.remove(AppConstants.quizModel);
      refresh();

      SharePrefsHelper.setString(
          AppConstants.quizModel, jsonEncode(quizModel.value.toJson()));

      SharePrefsHelper.remove(AppConstants.invitationModel);

      refresh();
      debugPrint(
          '======================================>Play Friend ${quizModel.value.toJson()}');
      Get.to(() => PartnerScreen(
            quizModel: quizModel.value,
          ));
      // startQuiz();
      // Get.to(() => const LoadingQuizScreen(

      //     ));
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        playStartLoading.value = false;
        refresh();
      } else {
        playStartLoading.value = false;
        refresh();
      }
      ApiChecker.checkApi(response);
    }
  }

  startQuiz() async {
    debugPrint("Start Quiz Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("quiz-start", (dynamic value) async {
      debugPrint("Notification Socket===========>>>>>>>>>>>>$value");
      // ignore: unused_local_variable
      Map<String, dynamic> getresponse = await value;
      if (getresponse["status"] == "ready") {
        debugPrint("Play Game===========>>>>>>>>>>>>");
        // Get.toNamed(AppRoutes.loadingQuizScreen);
        Get.to(() => LoadingQuizScreen());
        //  Get.to(()=> QuizScreen(whoAreYou: AppStrings.participantA,));
      }
      refresh();
    });
  }

  // @override
  // void onInit() {
  //   startQuiz();
  //   super.onInit();
  // }

//============================== Invaitation Accept Controller ================================

  //============================ Listen socket ================================
  RxList<InvitationModel2> invitationList = <InvitationModel2>[].obs;
  // ignore: prefer_typing_uninitialized_variables

  listenNewNotification() async {
    debugPrint("Faction Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("quiz-invitation", (dynamic value) async {
      debugPrint("Notification Socket===========>>>>>>>>>>>>$value");
      debugPrint("Notification Socket end ===========>>>>>>>>>>>>");

      Map<String, dynamic> getresponse = await value;

      // Refreshing the UI with new invitations
      refresh();
      try {
        debugPrint("init value ===========>>>>>>>>>>>>");
        InvitationModel2 newInvitation = InvitationModel2.fromJson(getresponse);
        debugPrint("init end ===========>>>>>>>>>>>>");

        add(newInvitation);
        debugPrint(
            "newInvitation q length ===========>>>>>>>>>>>>${newInvitation.quiz?.questions?.length}");
      } catch (e, stackTrace) {
        debugPrint("Error parsing invitation: $e");
        debugPrint("StackTrace: $stackTrace");
      }
    });
  }

//====================================== reject Invitation Socket ================================
  rejectInvitationEvent(
      {required String id, required String quizId, int? num = 1}) async {
    debugPrint("Reject Invitation Socket===========>>>>>>>>>>>>");

    debugPrint("Reject Invitation Socket end ===========>>>>>>>>>>$quizId>>");

    var response = {"status": "reject", "quizId": quizId};

    delete(id);

    if (num == 1) {
      SocketApi.sendEvent("reject-quiz", response);
      num = 0;
    }
  }

  RxBool isFirstTime = false.obs;

  rejectInvitationListener() async {

      debugPrint("Invitation Reject Socket ===========>>>>>>>>>>>>");
      SocketApi.socket.on("reject-quiz", (dynamic value) async {
        debugPrint("Invitation Reject Socket===========>>>>>>>>>>>>$value");

   

          // Show snackbar before navigating back
              if (isFirstTime.value) { 
                 showCustomSnackBar("Your Friend has rejected the invitation", 
              isError: false); 
                isFirstTime.value = false; 
                          refresh();
              }
         

          // Add a slight delay before calling Get.back()
          await Future.delayed(const Duration(seconds: 1));

          // Navigate back after showing the snackbar
        

          Get.back();
          return;

        // Refreshing the UI with new invitations
      });
    
  }

  //=================================== Send ACCEPT QUIZ Event Socket ================================

  Rx<InvitationModel2> invitationModel = InvitationModel2().obs;

  sendEvent({required InvitationModel2 data}) async {
    var response = {
      "quizId": data.quizId.toString(),
      "participantId": data.quiz?.participantB?.id,
      "quiz": data.toJson(),
    };

    delete(data.quizId.toString());
    debugPrint("Send Event Socket===========>>>>>>>>>>>>");

    invitationModel.value = data;

    debugPrint(
        "invitationModel ============>>>>>>>jjj>>>>>${invitationModel.value.toJson()}");

    SharePrefsHelper.remove(AppConstants.invitationModel);

    SharePrefsHelper.setString(
        AppConstants.invitationModel, jsonEncode(data.toJson()));

    SharePrefsHelper.remove(AppConstants.quizModel);

    refresh();
//====================== Net Cannected Condition ================================
    SocketApi.sendEvent("accept-quiz", response);

    Get.to(() => LoadingQuizScreen());
  }

//================================ Local Storage ================================

  final String key = 'invitationList';

  //===================================== Get Data ================================

  Future<void> getAll() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      var str = prefs.getString(key);

      invitationList.value = str == null
          ? []
          : (jsonDecode(str) as List)
              .map(
                (e) => InvitationModel2.fromJson(e),
              )
              .toList();
    } catch (e) {
      debugPrint("Parsing error: $e");
    }
  }

  //================================= Save Data ================================
  Future<void> add(InvitationModel2 task) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    debugPrint(
        "===========================>> Save Data============ ${task.toJson()}");

    invitationList.clear();
    invitationList.refresh();
    prefs.setString(
        key,
        jsonEncode(List<dynamic>.from(invitationList.map(
          (e) => e.toJson(),
        ))));

    invitationList.insert(0, task);
    invitationList.refresh();

    prefs.setString(   
        key,
        jsonEncode(List<dynamic>.from(invitationList.map(
          (e) => e.toJson(),
        ))));
    invitationList.refresh();
  }

  //================================= Delete Data ================================
  Future<void> delete(String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // ignore: unrelated_type_equality_checks
    invitationList.clear();
    // invitationList.removeWhere((element) => element.quizId == id);
    invitationList.refresh();
    prefs.setString(
        key,
        jsonEncode(List<dynamic>.from(invitationList.map(
          (e) => e.toJson(),
        ))));
  }

//================================ Start Quiz Lisener ================================

// startQuiz()async {
//   debugPrint("Start Quiz Socket===========>>>>>>>>>>>>");
//  SocketApi.socket.on("quiz-start", (dynamic value) async{
//     debugPrint("Notification Socket===========>>>>>>>>>>>>$value");
//  // ignore: unused_local_variable
//  Map<String, dynamic> getresponse = await value;
//  if(getresponse["status"] == "ready"){
//    debugPrint("Play Game===========>>>>>>>>>>>>");
//     Get.to(()=>  LoadingQuizScreen());
//  }
//   refresh();

// });

// }

//========================== Finish Quiz Lisener ================================

  Rx<FinalResultModel> finalResultModel = FinalResultModel().obs;

  // finishQuiz() async {
  //   debugPrint("Final Result Socket===========>>>>>>>>>>>>");
  //   SocketApi.socket.on("get-result", (dynamic value) async {
  //     debugPrint("Final Result Socket===========>>>>>>>>>>>>$value");

  //     Map<String, dynamic> getresponse = await value;

  //     finalResultModel.value = FinalResultModel.fromJson(getresponse);
  //     debugPrint(
  //         "Final Result Socket===========>>>>>>>>>>>>${finalResultModel.value}");

  //     if (finalResultModel.value.result != null) {
  //       Get.toNamed(AppRoutes.quizSuccess);
  //     }

  //     refresh();
  //   });
  // }
  //========================================== Data Decode ================================

  Future<void> dataDecode() async {
    try {
      // Retrieve data from shared preferences
      String? quizData =
          await SharePrefsHelper.getString(AppConstants.quizModel);
      String? invitationData =
          await SharePrefsHelper.getString(AppConstants.invitationModel);

      // Decode quiz data if available
      if (quizData.isNotEmpty) {
        quizModel.value = QuizModel.fromJson(jsonDecode(quizData));
        quizModel.refresh(); // Refresh observable to update listeners
      }

      // Decode invitation data if available
      if (invitationData.isNotEmpty) {
        invitationModel.value =
            InvitationModel2.fromJson(jsonDecode(invitationData));
        invitationModel.refresh(); // Refresh observable to update listeners
      }
    } catch (e) {
      debugPrint("Error decoding data: $e"); // Log any errors for debugging
    }
  }

  @override
  void onInit() {
    SocketApi.init();

    Timer.periodic(const Duration(seconds: 5), (timer) {
      startQuiz();
      listenNewNotification();
      rejectInvitationListener();
    });

    getAll();
    super.onInit();
  }
}
