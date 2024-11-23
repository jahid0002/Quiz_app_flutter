

// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/quiz_model.dart';

import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_model/invitation_model2.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_model/quiz_model.dart';
import 'package:get/get.dart';

class QuizController extends GetxController{  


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
      debugPrint("Final Result Socket===========>>>>>>>>>>>>${finalResultModel.value}");  

      if(finalResultModel.value.result != null){
        Get.offAllNamed(AppRoutes.quizSuccess);
      }
      
      
      refresh();
    });
  } 


    



  

  @override
  void onInit() {
  finishQuiz();
    super.onInit();
  }


}