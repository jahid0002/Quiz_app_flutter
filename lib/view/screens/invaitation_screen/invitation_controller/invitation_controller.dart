import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_model/invitation_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InvitationController extends GetxController {
  RxList<InvitationModel> invitationList = <InvitationModel>[].obs;
  // ignore: prefer_typing_uninitialized_variables

  listenNewNotification() {
    debugPrint("Faction Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("quiz-invitation", (value) {
      debugPrint("Notification Socket===========>>>>>>>>>>>>$value");

      Map<String, dynamic> getresponse = value;
      // invitationId?.value = value["quizId"];

      // ProfileModel newNotification =
      //  ProfileModel.fromJson(getresponse["player"]);

      // var invitationId = getresponse["quizId"];

      refresh();
      InvitationModel newInvitation = InvitationModel.fromJson(getresponse);
      // InvitationModel(player: newNotification, quizId: invitationId);

      add(newInvitation);
    });

    // doctorNotificationList.refresh();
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
                (e) => InvitationModel.fromJson(e),
              )
              .toList();
    } catch (e) {
      debugPrint("Parsing error: $e");
    }
  }

  //================================= Save Data ================================
  Future<void> add(InvitationModel task) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance(); 
    debugPrint("===========================>> Save Data============ ${task.toJson()}"); 



    invitationList.insert(0, task); 
    invitationList.refresh();

    prefs.setString(
        key,
        jsonEncode(List<dynamic>.from(invitationList.map(
          (e) => e.toJson(),
        ))));
  } 

  //================================= Delete Data ================================
  Future<void> delete(String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    invitationList.removeWhere((element) => element.quizId == id);
    invitationList.refresh();
    prefs.setString(
        key,
        jsonEncode(List<dynamic>.from(invitationList.map(
          (e) => e.toJson(),
        ))));
  } 

  

  @override
  void onInit() {
    listenNewNotification(); 
    getAll();
    super.onInit();
  }
}
