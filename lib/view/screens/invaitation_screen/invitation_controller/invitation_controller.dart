// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:flutter_project_quiz_app/service/socket_service.dart';
// import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_model/invitation_model2.dart';
// import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/loading_quiz_screen.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class InvitationController extends GetxController {


//   //============================ Listen socket ================================
//   RxList<InvitationModel2> invitationList = <InvitationModel2>[].obs;
//   // ignore: prefer_typing_uninitialized_variables 

// listenNewNotification()async {
//   debugPrint("Faction Socket===========>>>>>>>>>>>>");
//  SocketApi.socket.on("quiz-invitation", (dynamic value) async{
//     debugPrint("Notification Socket===========>>>>>>>>>>>>$value"); 
//     debugPrint("Notification Socket end ===========>>>>>>>>>>>>"); 


//     Map<String, dynamic> getresponse = await value;

//     // Refreshing the UI with new invitations
//     refresh();
//     try {  
//        debugPrint("init value ===========>>>>>>>>>>>>"); 
//       InvitationModel2 newInvitation = InvitationModel2.fromJson(getresponse); 
//        debugPrint("init end ===========>>>>>>>>>>>>");  

       

//       add(newInvitation); 
//       debugPrint("newInvitation q length ===========>>>>>>>>>>>>${newInvitation.quiz?.questions?.length}");
//     } catch (e, stackTrace) {
//       debugPrint("Error parsing invitation: $e");
//       debugPrint("StackTrace: $stackTrace");
//     }
//   });
// }  

//  //=================================== Send ACCEPT QUIZ Event Socket ================================   
    
//     Rx<InvitationModel2> invitationModel = InvitationModel2().obs; 


//   sendEvent( {required InvitationModel2 data}) async {  
  

//   var response =  {
//     "quizId": data.quizId.toString(), 
//     "participantId": data.quiz?.participantB?.id, 
//     "quiz": data.toJson(), 


//   };
      

// //====================== Net Cannected Condition ================================
//     SocketApi.sendEvent("accept-quiz", response);   

//       delete( data.quizId.toString());
//     debugPrint("Send Event Socket===========>>>>>>>>>>>>");      
      
//       invitationModel.value = data; 

//       debugPrint("invitationModel ============>>>>>>>jjj>>>>>${invitationModel.value.toJson()}");

//     Get.to(()=>   LoadingQuizScreen()); 
//   }





// //================================ Local Storage ================================

//   final String key = 'invitationList';

//   //===================================== Get Data ================================

//   Future<void> getAll() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();

//     try {
//       var str = prefs.getString(key);

//       invitationList.value = str == null
//           ? []
//           : (jsonDecode(str) as List)
//               .map(
//                 (e) => InvitationModel2.fromJson(e),
//               )
//               .toList();
//     } catch (e) {
//       debugPrint("Parsing error: $e");
//     }
//   }

//   //================================= Save Data ================================
//   Future<void> add(InvitationModel2 task) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance(); 
//     debugPrint("===========================>> Save Data============ ${task.toJson()}"); 



//     invitationList.insert(0, task); 
//     invitationList.refresh();

//     prefs.setString(
//         key,
//         jsonEncode(List<dynamic>.from(invitationList.map(
//           (e) => e.toJson(),
//         ))));
//   } 

//   //================================= Delete Data ================================
//   Future<void> delete(String id) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     // ignore: unrelated_type_equality_checks
//     invitationList.removeWhere((element) => element.quizId == id);
//     invitationList.refresh();
//     prefs.setString(
//         key,
//         jsonEncode(List<dynamic>.from(invitationList.map(
//           (e) => e.toJson(),
//         ))));
//   } 
    
// //================================ Start Quiz Lisener ================================ 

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
   
  

//   @override
//   void onInit() { 
//     startQuiz();
//     listenNewNotification(); 
//     getAll();
//     super.onInit();
//   }
// }
