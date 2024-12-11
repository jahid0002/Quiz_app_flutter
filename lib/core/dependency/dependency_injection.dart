import 'package:flutter_project_quiz_app/view/screens/1v1_screen/one_vs_one_controller/one_vs_one_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/book_categorise_controller/book_categorise_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_controller/friend_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/info_screen/info_controller/info_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/leader_board_controller/leader_board_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/privacy_policy_screen/privacy_controller/privacy_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_controller/profile_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/terms_condition_screen/terms_condition_controller/terms_condition_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/question_controller/question_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_part_screen/quiz_part_controller/quiz_part_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/quiz_question_controller/quiz_question_controller.dart';
import 'package:get/get.dart';

class DependencyInjection extends Bindings {
  @override
  void dependencies() {
    ///==========================User section==================
    Get.lazyPut(() => InfoController(), fenix: true);
    Get.lazyPut(() => FriendController(), fenix: true);
    Get.lazyPut(() => BookCategoriseController(), fenix: true);
    Get.lazyPut(() => LeaderBoardController(), fenix: true);
    Get.lazyPut(() => QuestionHistoryController(), fenix: true);
    Get.lazyPut(() => QuizPartController(), fenix: true);
    Get.lazyPut(() => ProfileController(), fenix: true);
    Get.lazyPut(() => AuthController(), fenix: true);
    Get.lazyPut(() => PrivacyController(), fenix: true);
    Get.lazyPut(() => TermsConditionController(), fenix: true);
 ///   Get.lazyPut(() => InvitationController(), fenix: true);
    Get.lazyPut(() => QuizController(), fenix: true);
    Get.lazyPut(() => QuizQuestionController(), fenix: true); 
    Get.lazyPut(() => OneVOneController(), fenix: true); 
   

  }
}
