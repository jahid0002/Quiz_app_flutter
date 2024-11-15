


import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:get/get.dart';

class InvitationController extends GetxController{ 








  listenNewNotification() { 

    debugPrint("Faction Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("quiz-invitation", (value) {
      debugPrint("Notification Socket===========>>>>>>>>>>>>$value");

   //   Map<String, dynamic> getresponse = value;

    //  DoctorNotificationModel newNotification =         
       //   DoctorNotificationModel.fromJson(getresponse);

    //  doctorNotificationList.insert(0, newNotification);
    });

   // doctorNotificationList.refresh();
  }






@override
  void onInit() {
    listenNewNotification();
    super.onInit();
  }




}