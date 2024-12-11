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
import 'package:flutter_project_quiz_app/view/screens/1v1_screen/one_v_one_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/quiz_model.dart';
import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_model/invitation_model2.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_model/quiz_model.dart';
import 'package:get/get.dart';

class OneVOneController extends GetxController {
  Rx<InvitationModel2> invitationModel = InvitationModel2().obs;//Quiz Screen 
  Rx<InvitationModel2> invitationModelSucessScreen = InvitationModel2().obs;// SucssesScreen 
  Rx<QuizModel> quizModel = QuizModel().obs;//Quiz Screen 
  Rx<QuizModel> quizModelSuccessScreen = QuizModel().obs;// SucssesScreen

  //============================================ Play Friend ================================

  RxBool playStartLoading = false.obs;

  playFriend({bool isRematch = false, String opponentId = ""}) async {
    playStartLoading.value = true;
    quizModel.value = QuizModel();
    refresh();

    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var body = {"player": userId};    

    var body2 = {
    "playerId": userId,
    "opponentId": opponentId,
};

    var response = isRematch?  await ApiClient.postData(ApiUrl.playRandomRematch, jsonEncode(body2)):
        await ApiClient.postData(ApiUrl.playRandom, jsonEncode(body));

    if (response.statusCode == 201 ) { 

    //===================== Play =====================


     

      SharePrefsHelper.remove(AppConstants.invitationModel);
      invitationModel.value = InvitationModel2();

      //=================== Reject Invitation Listener =====================

   
      playStartLoading.value = false;

      showCustomSnackBar(response.body["message"], isError: false);

      // Get.offAllNamed(AppRoutes.homeScreen);
      quizModel.value = QuizModel.fromJson(response.body["data"]);

      SharePrefsHelper.remove(AppConstants.quizModel);

      SharePrefsHelper.setString(
          AppConstants.quizModel, jsonEncode(quizModel.value.toJson()));

      refresh();
          Get.offAll(()=> const OneVOneScreen());
     
    } else if(response.statusCode == 200){
      //====================== wait for opponent ======================]
            listenNewNotification();
    }
    
    
     else {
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

  reMatchStart() async {
    debugPrint("Start Quiz Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("quiz-start", (dynamic value) async {
      debugPrint("Notification Socket===========>>>>>>>>>>>>$value");
      // ignore: unused_local_variable
      Map<String, dynamic> getresponse = await value;
      if (getresponse["status"] == "ready") {
        debugPrint("Play Game===========>>>>>>>>>>>>");
      
      }
      refresh();
    });
  }

//============================== Invaitation Accept Controller ================================

  //============================ Listen socket ================================
  RxList<InvitationModel2> invitationList = <InvitationModel2>[].obs;
 // ignore: prefer_typing_uninitialized_variables

  listenNewNotification() async {
    debugPrint("Faction Socket 1v1 ===========>>>>>>>>>>>>");
    SocketApi.socket.on("quiz-1v1-start", (dynamic value) async {
      debugPrint("Notification Socket 1v1===========>>>>>>>>>>>>$value");
      debugPrint("Notification Socket end 1v1 ===========>>>>>>>>>>>>");

      Map<String, dynamic> getresponse = await value;

      // Refreshing the UI with new invitations
      refresh();
      try {
        debugPrint("init value ===========>>>>>>>>>>>>");
        InvitationModel2 newInvitation = InvitationModel2.fromJson(getresponse);
        debugPrint("init end ===========>>>>>>>>>>>>");

    
        debugPrint(
            "newInvitation q length ===========>>>>>>>>>>>>${newInvitation.quiz?.questions?.length}"); 



         SharePrefsHelper.setString(
         AppConstants.invitationModel, jsonEncode(newInvitation.toJson()));



         // Get.offAllNamed(AppRoutes.quizScreen);
          Get.offAll(()=> const OneVOneScreen());


      } catch (e, stackTrace) {
        debugPrint("Error parsing invitation: $e");
        debugPrint("StackTrace: $stackTrace");
      }
    });
  }



 //====================================  Data Accanges ================================    
  
   
    
     datachanges ()async{ 

       var response = await SharePrefsHelper.getString(AppConstants.invitationModel); 

       if(response.isNotEmpty){
         invitationModelSucessScreen.value = InvitationModel2.fromJson(jsonDecode(response));   
       } 


       var response2 = await SharePrefsHelper.getString(AppConstants.quizModel); 

       if(response2.isNotEmpty){
         quizModelSuccessScreen.value = QuizModel.fromJson(jsonDecode(response2));
       } 

       


       quizModel.value = QuizModel(); 
       invitationModel.value = InvitationModel2(); 
          refresh();

     }








// //====================================== reject Invitation Socket ================================
//   rejectInvitationEvent(
//       {required String id, required String quizId, int? num = 1}) async {
//     debugPrint("Reject Invitation Socket===========>>>>>>>>>>>>");

//     debugPrint("Reject Invitation Socket end ===========>>>>>>>>>>$quizId>>");

//     var response = {"status": "reject", "quizId": quizId};

//     delete(id);

//     if (num == 1) {
//       SocketApi.sendEvent("reject-quiz", response);
//       num = 0;
//     }
//   }

  // RxBool isFirstTime = false.obs;

  // rejectInvitationListener() async {
  //   debugPrint("Invitation Reject Socket ===========>>>>>>>>>>>>");
  //   SocketApi.socket.on("reject-quiz", (dynamic value) async {
  //     debugPrint("Invitation Reject Socket===========>>>>>>>>>>>>$value");

  //     // Show snackbar before navigating back
  //     if (isFirstTime.value) {
  //       // showCustomSnackBar("Your Friend has rejected the invitation",
  //       // isError: false);
  //       isFirstTime.value = false;
  //       refresh();
  //     }

  //     // Add a slight delay before calling Get.back()
  //     await Future.delayed(const Duration(seconds: 1));

  //     // Navigate back after showing the snackbar

  //     Get.back();
  //     return;

  //     // Refreshing the UI with new invitations
  //   });
  // }

  //=================================== Send ACCEPT QUIZ Event Socket ================================

//   sendEvent({required InvitationModel2 data}) async {
//     var response = {
//       "quizId": data.quizId.toString(),
//       "participantId": data.quiz?.participantB?.id,
//       "quiz": data.toJson(),
//     };

//     delete(data.quizId.toString());
//     debugPrint("Send Event Socket===========>>>>>>>>>>>>");

//     invitationModel.value = data;

//     debugPrint(
//         "invitationModel ============>>>>>>>jjj>>>>>${invitationModel.value.toJson()}");

//     SharePrefsHelper.remove(AppConstants.invitationModel);

//     SharePrefsHelper.setString(
//         AppConstants.invitationModel, jsonEncode(data.toJson()));

//     SharePrefsHelper.remove(AppConstants.quizModel);

//     refresh();
// //====================== Net Cannected Condition ================================
//     SocketApi.sendEvent("accept-quiz", response);

//     // Get.to(() => LoadingQuizScreen());
//   }

//================================ Local Storage ================================

  final String key = 'invitationList';

  //===================================== Get Data ================================

  // Future<void> getAll() async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();

  //   try {
  //     var str = prefs.getString(key);

  //     invitationList.value = str == null
  //         ? []
  //         : (jsonDecode(str) as List)
  //             .map(
  //               (e) => InvitationModel2.fromJson(e),
  //             )
  //             .toList();
  //   } catch (e) {
  //     debugPrint("Parsing error: $e");
  //   }
  // }

  // //================================= Save Data ================================
  // Future<void> add(InvitationModel2 task) async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   debugPrint(
  //       "===========================>> Save Data============ ${task.toJson()}");

  //   invitationList.clear();
  //   invitationList.refresh();
  //   prefs.setString(
  //       key,
  //       jsonEncode(List<dynamic>.from(invitationList.map(
  //         (e) => e.toJson(),
  //       ))));

  //   invitationList.insert(0, task);
  //   invitationList.refresh();

  //   prefs.setString(
  //       key,
  //       jsonEncode(List<dynamic>.from(invitationList.map(
  //         (e) => e.toJson(),
  //       ))));
  //   invitationList.refresh();
  // }

  // //================================= Delete Data ================================
  // Future<void> delete(String id) async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   // ignore: unrelated_type_equality_checks
  //   invitationList.clear();
  //   // invitationList.removeWhere((element) => element.quizId == id);
  //   invitationList.refresh();
  //   prefs.setString(
  //       key,
  //       jsonEncode(List<dynamic>.from(invitationList.map(
  //         (e) => e.toJson(),
  //       ))));
  // }

//========================== Finish Quiz Lisener ================================

  Rx<FinalResultModel> finalResultModel = FinalResultModel().obs;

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

  RxBool isSocketConnected = false.obs;  








  @override
  void onInit() {
    SocketApi.init();

    Timer.periodic(const Duration(seconds: 5), (timer) {
     // startQuiz();
      //listenNewNotification();
     // rejectInvitationListener();
    });
   // getAll();
    super.onInit();
  }
}
