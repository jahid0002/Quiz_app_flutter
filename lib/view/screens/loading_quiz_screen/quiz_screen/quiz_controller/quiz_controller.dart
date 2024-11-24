// ignore_for_file: unused_local_variable

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/quiz_model.dart';

import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_model/invitation_model2.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/loading_quiz_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_model/quiz_model.dart';
import 'package:flutter_project_quiz_app/view/screens/partner_screen/partner_screen.dart';
import 'package:get/get.dart';

class QuizController extends GetxController {
  Rx<QuizModel> quizModel = QuizModel().obs;
  Rx<InvitationModel2> invitationModel = InvitationModel2().obs;

//================================= Socket ================================

  Rx<FinalResultModel> finalResultModel = FinalResultModel().obs;

  finishQuiz() async {
    debugPrint("Final Result Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("get-result", (dynamic value) async {
      debugPrint("Final Result Socket===========>>>>>>>>>>>>$value");

      Map<String, dynamic> getresponse = await value;

      finalResultModel.value = FinalResultModel.fromJson(getresponse);
      debugPrint(
          "Final Result Socket===========>>>>>>>>>>>>${finalResultModel.value}");

      if (finalResultModel.value.result != null) {
        Get.toNamed(AppRoutes.quizSuccess);
      }

      refresh();
    });
  }

  //==================================== Rematch ================================

//========================================= Send Invitation ================================

  RxBool playStartLoading = false.obs;

  playFriend({required String friendId}) async {
    playStartLoading.value = true;
    quizModel.value = QuizModel();
    refresh();

    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var body = {
      "participantA": userId,
      "participantB": friendId,
    };

    var response =
        await ApiClient.postData(ApiUrl.playFriend, jsonEncode(body));

    if (response.statusCode == 201) { 
      quizModel.value = QuizModel();
      playStartLoading.value = false;
      refresh();
      showCustomSnackBar(response.body["message"], isError: false);
      // Get.offAllNamed(AppRoutes.homeScreen);
      quizModel.value = QuizModel.fromJson(response.body["data"]);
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

  //=============================== Receive Invitation ================================

  Rx<InvitationModel2> newInvitation = InvitationModel2().obs;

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
        newInvitation.value = InvitationModel2.fromJson(getresponse);
        debugPrint("init end ===========>>>>>>>>>>>>");
       refresh();
        debugPrint(
            "newInvitation q length ===========>>>>>>>>>>>>${newInvitation.value.quiz?.questions?.length}");
      } catch (e, stackTrace) {
        debugPrint("Error parsing invitation: $e");
        debugPrint("StackTrace: $stackTrace");
      }
    });
  }

  //======================================== Send Accept Event =============================




  sendAcceptEvent({required InvitationModel2 data}) async {
    var response = {
      "quizId": data.quizId.toString(),
      "participantId": data.quiz?.participantB?.id,
      "quiz": data.toJson(),
    };

//====================== Net Cannected Condition ================================
    SocketApi.sendEvent("accept-quiz", response);

    debugPrint("Send Event Socket===========>>>>>>>>>>>>");

    invitationModel.value = data; 
    newInvitation.value = InvitationModel2(); 
    refresh();

    debugPrint(
        "invitationModel ============>>>>>>>jjj>>>>>${invitationModel.value.toJson()}");

    Get.to(() =>  LoadingQuizScreen());
  }



  //============================= Receive Accept Event ================================



  receivedAcceptEvent() async {
    debugPrint("Start Quiz Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("quiz-start", (dynamic value) async {
      debugPrint("Notification Socket===========>>>>>>>>>>>>$value");

      Map<String, dynamic> getresponse = await value;
      if (getresponse["status"] == "ready") {
        debugPrint("Play Game===========>>>>>>>>>>>>");
        // Get.toNamed(AppRoutes.loadingQuizScreen);
        Get.to(() =>  LoadingQuizScreen());
        //  Get.to(()=> QuizScreen(whoAreYou: AppStrings.participantA,));
      }
      refresh();
    });
  }

  @override
  void onInit() {
    finishQuiz();
    listenNewNotification();
    receivedAcceptEvent();
    super.onInit();
  }
}
