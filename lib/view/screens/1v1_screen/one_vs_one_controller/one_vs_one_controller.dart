import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/1v1_screen/one_v_one_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/quiz_model.dart';
import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_model/invitation_model2.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_model/quiz_model.dart';
import 'package:get/get.dart';

class OneVOneController extends GetxController {
  Rx<InvitationModel2> invitationModel = InvitationModel2().obs; //Quiz Screen
  Rx<InvitationModel2> invitationModelSucessScreen =
      InvitationModel2().obs; // SucssesScreen
  Rx<QuizModel> quizModel = QuizModel().obs; //Quiz Screen
  Rx<QuizModel> quizModelSuccessScreen = QuizModel().obs; // SucssesScreen

  //============================================ Play Friend ================================

  RxBool playStartLoading = false.obs;

  playFriend1v1({bool isRematch = false, String opponentId = ""}) async {
    playStartLoading.value = true;
    quizModel.value = QuizModel();
    refresh();

    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var body = {"player": userId};

    var body2 = {
      "playerId": userId,
      "opponentId": opponentId,
    };

    var response = isRematch
        ? await ApiClient.postData(ApiUrl.playRandomRematch, jsonEncode(body2))
        : await ApiClient.postData(ApiUrl.playRandom, jsonEncode(body));
//================================== Go to 1v1 ================================
    if (response.statusCode == 201) {
      SharePrefsHelper.remove(AppConstants.invitationModel);
      invitationModel.value = InvitationModel2();

      playStartLoading.value = false;

      quizModel.value = QuizModel.fromJson(response.body["data"]);

      SharePrefsHelper.remove(AppConstants.quizModel);

      SharePrefsHelper.setString(
          AppConstants.quizModel, jsonEncode(quizModel.value.toJson()));

      refresh();
      Future.delayed(const Duration(seconds: 3), () async {
        Get.offAll(() => const OneVOneScreen());
      });
      //================================ Wait for opponent ================================
    } else if (response.statusCode == 200) {
      listenNewNotification();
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

//========================================= Re Match Listen =======================
  RxString reMatchRequest = "".obs;

  reMatchStart() async {
    debugPrint("ReMatch Start Quiz Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("rematch-request", (dynamic value) async {
      debugPrint(" ReMatch Notification Socket===========>>>>>>>>>>>>$value");

      Map<String, dynamic> getresponse = await value;

      reMatchRequest.value = getresponse["message"];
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

        invitationModel.value = newInvitation;

        SharePrefsHelper.setString(
            AppConstants.invitationModel, jsonEncode(newInvitation.toJson()));

        refresh();

        // Get.offAllNamed(AppRoutes.quizScreen);
        //   Get.offAll(() => const OneVOneScreen());

        Future.delayed(const Duration(seconds: 3), () async {
          Get.offAll(() => const OneVOneScreen());
        });
      } catch (e, stackTrace) {
        debugPrint("Error parsing invitation: $e");
        debugPrint("StackTrace: $stackTrace");
      }
    });
  }

  //====================================  Data Accanges ================================

  datachanges() async {
    var response =
        await SharePrefsHelper.getString(AppConstants.invitationModel);

    if (response.isNotEmpty) {
      invitationModelSucessScreen.value =
          InvitationModel2.fromJson(jsonDecode(response));
    }

    var response2 = await SharePrefsHelper.getString(AppConstants.quizModel);

    if (response2.isNotEmpty) {
      quizModelSuccessScreen.value = QuizModel.fromJson(jsonDecode(response2));
    }

    quizModel.value = QuizModel();
    invitationModel.value = InvitationModel2();
    refresh();
  }

//================================ Local Storage ================================

  final String key = 'invitationList';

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

  // RxBool isSocketConnected = false.obs;

  // ============================= Back To Home ================================

  backToHomeAction({required String opponentId}) async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var body = {
      "playerId": userId,
      "opponentId": opponentId,
    };

    var response = await ApiClient.postData(ApiUrl.endQuiz, jsonEncode(body));

    if (response.statusCode == 200) {
      Get.offAllNamed(AppRoutes.homeScreen);
    } else {}
  }

  //========================= Back to Home listen ===================

  backToHomeActionListen() async {
    debugPrint("Back to home Quiz Socket===========>>>>>>>>>>>>");

    SocketApi.socket.on("back-to-home", (dynamic value) async {
      debugPrint("Back to home Quiz Socket ===========>>>>>>>>>>>>$value");

      if (value != null) {
        Map<String, dynamic> getresponse = await value;

        reMatchRequest.value = getresponse["message"];
        Get.back();

        // Show the snackbar
        //  showCustomSnackBar(getresponse["message"], isError: false);

        // Navigate to the home screen
        // Get.offAllNamed(AppRoutes.homeScreen);

        // Remove the listener after it has been triggered once
        //SocketApi.socket.off("back-to-home");

        //value = null;
      }

      refresh();
    });
  }

  RxBool isSocketConnected = true.obs;

  void chakeSocketConnection({required bool isConnecting}) async {
    isSocketConnected.value = isConnecting;

    debugPrint(
        '===============>> Socket connection status: $isSocketConnected');
    refresh();
  }

  @override
  void onInit() {
    SocketApi.init();

    Timer.periodic(const Duration(seconds: 5), (timer) {
      if (isSocketConnected.value) {
        reMatchStart(); 
        chakeSocketConnection(isConnecting: true); 
      }

      // dataDecode();
      // startQuiz();
      //listenNewNotification();
      // rejectInvitationListener(); 
    });
    // getAll();
    super.onInit();
  }
}
