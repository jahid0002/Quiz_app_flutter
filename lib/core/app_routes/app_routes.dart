// ignore_for_file: prefer_const_constructors

import 'package:flutter_project_quiz_app/view/screens/authentication/create_new_password/create_new_password.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/forget_password/forget_password.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/otp_verify/otp_verify_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/sing_up_screen/create_sing_up_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/login_screen/login_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/sing_up_screen/sing_up_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/book_categorise_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_search_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/home_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/info_screen/info_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/leader_board_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/loading_quiz_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_success/quiz_success.dart';
import 'package:flutter_project_quiz_app/view/screens/onboarding_screen/onboarding_screen_one.dart';
import 'package:flutter_project_quiz_app/view/screens/onboarding_screen/onboarding_screen_two.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/change_password_profile/change_password_profile.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/privacy_policy_screen/privacy_policy_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/set_dafault_time_screen/set_dafault_time_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/settings_screen/settings_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/terms_condition_screen/terms_condition_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/update_profile_screen/update_profile_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/question_history_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_part_screen/quiz_question_part_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/quiz_question_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/splash_screen/loading_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/splash_screen/splash_screen.dart';
import 'package:get/get.dart';

///=========================App Routes=========================
class AppRoutes {
  static const String splashScreen = "/SplashScreen";
  static const String onboardingScreenOne = "/OnboardingScreenOne";
  static const String onboardingScreenTwo = "/OnboardingScreenTwo";
  static const String singUpScreen = "/SingUpScreen";
  static const String createSingUpScreen = "/CreateSingUpScreen";
  static const String loginScreen = "/LoginScreen";
  static const String forgetPassword = "/ForgetPassword";
  static const String otpVerifyScreen = "/OtpVerifyScreen";
  static const String createNewPassword = "/CreateNewPassword";
  static const String homeScreen = "/HomeScreen";
  static const String infoScreen = "/InfoScreen";
  static const String loadingQuizScreen = "/LoadingQuizScreen";
  static const String partnerScreen = "/PartnerScreen";
  static const String quizScreen = "/QuizScreen";
  static const String quizSuccess = "/QuizSuccess";
  static const String profileScreen = "/ProfileScreen";
  static const String settingsScreen = "/SettingsScreen";
  static const String updateProfileScreen = "/UpdateProfileScreen";
  static const String changePasswordProfile = "/ChangePasswordProfile";
  static const String setDafaultTimeScreen = "/SetDafaultTimeScreen";
  static const String privacyPolicyScreen = "/PrivacyPolicyScreen";
  static const String termsConditionScreen = "/TermsConditionScreen";
  static const String bookCategoriseScreen = "/BookCategoriseScreen";
  static const String leaderBoardScreen = "/LeaderBoardScreen";
  static const String questionHistoryScreen = "/QuestionHistoryScreen";
  static const String quizQuestionScreen = "/QuizQuestionScreen";
  static const String quizQuestionPartScreen = "/QuizQuestionPartScreen";
  static const String friendScreen = "/FriendScreen";
  static const String friendSearchScreen = "/FriendSearchScreen";
  static const String loadingScreen = "/LoadingScreen";




  static List<GetPage> routes = [
    ///===========================Authentication==========================
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: onboardingScreenOne, page: () => const OnboardingScreenOne()),
    GetPage(name: onboardingScreenTwo, page: () => const OnboardingScreenTwo()),
    GetPage(name: singUpScreen, page: () =>  SingUpScreen()),
    GetPage(name: createSingUpScreen, page: () => CreateSingUpScreen()),
    GetPage(name: loginScreen, page: () => LoginScreen()),
    GetPage(name: forgetPassword, page: () => ForgetPassword()),
    GetPage(name: otpVerifyScreen, page: () => OtpVerifyScreen()),
    GetPage(name: createNewPassword, page: () => CreateNewPassword()),
    GetPage(name: homeScreen, page: () =>  HomeScreen()),
    GetPage(name: infoScreen, page: () =>  InfoScreen()),
    GetPage(name: loadingQuizScreen, page: () =>  LoadingQuizScreen()),
   //GetPage(name: partnerScreen, page: () =>  PartnerScreen()),
    GetPage(name: quizScreen, page: () =>  QuizScreen()),
    GetPage(name: quizSuccess, page: () =>  QuizSuccess()),
    GetPage(name: profileScreen, page: () =>  ProfileScreen()),
    GetPage(name: settingsScreen, page: () =>  SettingsScreen()),
    GetPage(name: updateProfileScreen, page: () =>  UpdateProfileScreen()),
    GetPage(name: changePasswordProfile, page: () =>  ChangePasswordProfile()),
    GetPage(name: setDafaultTimeScreen, page: () =>  SetDafaultTimeScreen()),
    GetPage(name: privacyPolicyScreen, page: () =>  PrivacyPolicyScreen()),
    GetPage(name: termsConditionScreen, page: () =>  TermsConditionScreen()),
    GetPage(name: bookCategoriseScreen, page: () =>  BookCategoriseScreen()),
    GetPage(name: leaderBoardScreen, page: () =>  LeaderBoardScreen()),
    GetPage(name: questionHistoryScreen, page: () =>  QuestionHistoryScreen()),
    GetPage(name: quizQuestionScreen, page: () =>  QuizQuestionScreen()),
    GetPage(name: quizQuestionPartScreen, page: () =>  QuizQuestionPartScreen()),
    GetPage(name: friendScreen, page: () =>  FriendScreen()),
    GetPage(name: friendSearchScreen, page: () =>  FriendSearchScreen()),
    GetPage(name: loadingScreen, page: () =>  LoadingScreen()),



  ];
}
