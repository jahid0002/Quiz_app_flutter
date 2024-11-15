import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_model/profile_model.dart';
import 'package:get/get.dart';

class InvitationController extends GetxController {
  RxList<InvitationModel> invitationList = <InvitationModel>[].obs;
  // ignore: prefer_typing_uninitialized_variables

  listenNewNotification() {
    debugPrint("Faction Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("quiz-invitation", (value) {
      debugPrint("Notification Socket===========>>>>>>>>>>>>$value");

      Map<String, dynamic> getresponse = value;
      // invitationId?.value = value["quizId"];

      ProfileModel newNotification =
          ProfileModel.fromJson(getresponse["player"]);

      var invitationId = getresponse["quizId"];

      refresh();
      InvitationModel newInvitation =
          InvitationModel(player: newNotification, quizId: invitationId);

      invitationList.insert(0, newInvitation);
    });

    // doctorNotificationList.refresh();
  }

  @override
  void onInit() {
    listenNewNotification();
    super.onInit();
  }
}

class InvitationModel {
  ProfileModel player;
  // ignore: prefer_typing_uninitialized_variables
  var quizId;
  InvitationModel({required this.player, required this.quizId});
}
