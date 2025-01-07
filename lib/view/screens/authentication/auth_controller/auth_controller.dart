// ignore_for_file: avoid_print
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_popupmenu_button/custom_popupmenu_button.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/loader/loader.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/sing_up_screen/google_signup_screen.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
//import 'package:http/http.dart' as http;

class AuthController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn();

//============================= Sign Up With Google ==============================
  Future<void> signUpWithGoogle() async {
    Loader.show(Get.context!);
    try {
      // Trigger Google Sign-In
      final GoogleSignInAccount? googleSignInAccount =
          await googleSignIn.signIn();

      if (googleSignInAccount == null) {
        // User canceled the sign-in process
        debugPrint("============ User cancelled Google Sign-In ============");
        return;
      }

      // Obtain authentication details from the user
      final GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount.authentication;

      // Create a new credential for Firebase Authentication
      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleSignInAuthentication.idToken,
        accessToken: googleSignInAuthentication.accessToken,
      );

      // Sign in the user with the credential
      // final UserCredential userCredential =
      await auth.signInWithCredential(credential).then((value) {
        userLoginSocial(
          email: value.user?.email ?? "",
          token: value.user?.refreshToken ?? "",
          name: value.user?.displayName ?? "",
        );
      });
      showCustomSnackBar("User Signed In With Google", isError: false);

      // Access user details
      // final user = userCredential.user;
      // debugPrint("=========== Display Name: ${user?.displayName} ===========");
      // debugPrint("=========== Email: ${user?.email} ===========");
      //
      // debugPrint("=========== UID: ${user?.refreshToken} ===========");
      //
      // if (user != null) {
      //
      // }

      // Handle any additional logic after successful sign-in, e.g., navigate to another screen
    } on FirebaseAuthException catch (e) {
      debugPrint("=========== FirebaseAuth Error: ${e.message} ===========");
      if (e.code == 'account-exists-with-different-credential') {
        // Handle specific error when account exists with different sign-in method
        debugPrint("Account exists with a different credential");
      } else {
        debugPrint("FirebaseAuthException: ${e.code}");
      }
    } catch (e) {
      // Handle other types of errors (e.g., network issues)
      debugPrint("=========== Error in Google Sign-In: $e ===========");
    }
  }

  ///============================= Sign In With Apple ==============================
  void signIn() async {
    User? user = await signInWithApple();
    if (user != null) {
      print("Successfully signed in with Apple: ${user.uid}");
    } else {
      print("Apple sign-in failed.");
    }
  }

  // Method to perform sign-in with Apple and Firebase
  Future<User?> signInWithApple() async {
    // Only available on iOS 13+ and macOS
    if (Platform.isIOS || Platform.isMacOS) {
      try {
        print("Starting Apple Sign-In...");

        // Request Apple credentials
        final appleCredential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
        );

        print("Apple Sign-In success. Credentials received.");
        print("Apple ID Token: ${appleCredential.identityToken}");

        // Create OAuth credential for Firebase
        final oauthCredential = OAuthProvider("apple.com").credential(
          idToken: appleCredential.identityToken,
          accessToken: appleCredential.authorizationCode,
        );

        // Sign in with Firebase
        final UserCredential userCredential =
            await FirebaseAuth.instance.signInWithCredential(oauthCredential);

        print("Firebase Sign-In success: ${userCredential.user?.uid}");
        return userCredential.user;
      } on FirebaseAuthException catch (e) {
        print("FirebaseAuthException: ${e.message}");
        return null;
      } catch (error) {
        print("General error: $error");
        return null;
      }
    } else {
      print("Apple Sign-In is only available on iOS and macOS.");
      return null;
    }
  }

  Future<void> signUpWithSocial(
      {required String email,
      required String token,
      required String name}) async {
    signUpLoading.value = true;
    refresh();

    var body = {
      "fullName": name,
      "university": universityController.value.text,
      "profession": professionController.value.text,
      "email": email,
      "password": passwordController.value.text,
      "country": {
        "common": countryController.value.text,
        "shortName": countrySortName.value,
        "flagUrl": countryFlagUrl.value,
      },
      "isSocial": true,
      "fcmToken": token
    };

    var response = await ApiClient.postData(ApiUrl.signUp, jsonEncode(body));

    if (response.statusCode == 201) {
      signUpLoading.value = false;
      refresh();
      showCustomSnackBar(response.statusText!, isError: false);
      SharePrefsHelper.setString(
          AppConstants.bearerToken, response.body["data"]["accessToken"]);
      SharePrefsHelper.setString(
          AppConstants.userId, response.body["data"]["_id"]);
      SocketApi.init();
     Get.offAllNamed(AppRoutes.loadingScreen);
      clearSignUp();
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: false);
        signUpLoading.value = false;
        refresh();
        return;
      } else {
        ApiChecker.checkApi(response);
        signUpLoading.value = false;
        refresh();
        return;
      }
    }
  }

//================================ Social Login ===============================

//  RxBool signInLoading = false.obs;
  Future<void> userLoginSocial(
      {required String email,
      required String token,
      required String name}) async {
    signInLoading.value = true;
    refresh();
    var body = {
      "email": email,
      "password": "",
      "isSocial": true,
      "fcmToken": token
    };

    var response = await ApiClient.postData(ApiUrl.login, jsonEncode(body));

    if (response.statusCode == 200) {
      Loader.hide(Get.context!);
      signInLoading.value = false;
      refresh();
      // showCustomSnackBar(response.body["message"]!, isError: false);
      SharePrefsHelper.setString(
          AppConstants.bearerToken, response.body["data"]["accessToken"]);
      SharePrefsHelper.setString(
          AppConstants.userId, response.body["data"]["_id"]); 
          SocketApi.init();
      SocketApi.init();
      if (response.body["data"]["isEmailVerified"] == false) {
        forgetPassword(
            isForgot: false, email: signInEmailController.value.text);
      } else {
        Get.offAllNamed(AppRoutes.loadingScreen);
      }
    } else if (response.statusCode == 400) {
      if (response.body["error"] == "Invalid email or password!") {
        Loader.hide(Get.context!);
        Get.to(() =>
            GoogleSignupScreen(email: email, fullName: name, token: token));
        return;
      }
    } else {
      debugPrint(
          "===========response status code ${response.body["error"]}===============${response.body}");

      if (response.statusText == ApiClient.somethingWentWrong) {
        //  showCustomSnackBar(AppStrings.checknetworkconnection, isError: true);
        signInLoading.value = false;
        refresh();
        return;
      } else {
        signInLoading.value = false;
        refresh();
        // ApiChecker.checkApi(response);
        return;
      }
    }
  }

  //=====================>> SIGN UP CONTROLLER <<====================

  Rx<TextEditingController> fullNameController = TextEditingController().obs;
  Rx<TextEditingController> countryController = TextEditingController().obs;
  Rx<TextEditingController> universityController = TextEditingController().obs;
  Rx<TextEditingController> professionController = TextEditingController().obs;
  Rx<TextEditingController> emailController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;
  Rx<TextEditingController> confirmPasswordController =
      TextEditingController().obs;

  RxString countrySortName = "".obs;
  RxString countryFlagUrl = "".obs;

//===========================>> SIGN UP METHOD <<=======================

  RxBool signUpLoading = false.obs;

  Future<void> signUp() async {
    signUpLoading.value = true;
    refresh();

    var body = {
      "fullName": fullNameController.value.text,
      "university": universityController.value.text,
      "profession": professionController.value.text,
      "email": emailController.value.text,
      "password": passwordController.value.text,
      "country": {
        "common": countryController.value.text,
        "shortName": countrySortName.value,
        "flagUrl": countryFlagUrl.value,
      },
      "isSocial": false,
      "fcmToken": ""
    };

    var response = await ApiClient.postData(ApiUrl.signUp, jsonEncode(body));

    if (response.statusCode == 201) {
      signUpLoading.value = false;
      refresh();
      showCustomSnackBar(response.statusText!, isError: false);
      Get.offAllNamed(AppRoutes.otpVerifyScreen,
          arguments: AuthModel(
            emailController.value.text,
            AppStrings.signUp,
          ));
      clearSignUp();
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: false);
        signUpLoading.value = false;
        refresh();
        return;
      } else {
        ApiChecker.checkApi(response);
        signUpLoading.value = false;
        refresh();
        return;
      }
    }
  }

  clearSignUp() {
    fullNameController.value.clear();
    countryController.value.clear();
    universityController.value.clear();
    professionController.value.clear();
    emailController.value.clear();
    passwordController.value.clear();
  }
  //================================>> SIGN IN CONTROLLER <<============================

  Rx<TextEditingController> signInEmailController = TextEditingController(
    text: kDebugMode ? "mehedimdf@gmail.com" : "",
  ).obs;
  Rx<TextEditingController> signInPasswordController = TextEditingController(
    text: kDebugMode ? "12345678" : "",
  ).obs;

  //================================>> SIGN IN METHOD <<======================

  RxBool signInLoading = false.obs;
  Future<void> userLogin() async {
    signInLoading.value = true;
    refresh();
    var body = {
      "email": signInEmailController.value.text,
      "password": signInPasswordController.value.text
    };

    try {
      var response = await ApiClient.postData(ApiUrl.login, jsonEncode(body));
      if (response.statusCode == 200) {
        signInLoading.value = false;
        refresh();
        showCustomSnackBar(response.body["message"]!, isError: false);
        SharePrefsHelper.setString(
            AppConstants.bearerToken, response.body["data"]["accessToken"]);
        SharePrefsHelper.setString(
            AppConstants.userId, response.body["data"]["_id"]);

        SharePrefsHelper.setBool(
            AppConstants.isVarify, response.body["data"]["isEmailVerified"]);

        SocketApi.init();

        if (response.body["data"]["isEmailVerified"] == false) {
          forgetPassword(
              isForgot: false, email: signInEmailController.value.text);
        } else {
          SharePrefsHelper.setBool(AppConstants.isVarify, true);
          Get.offAllNamed(AppRoutes.loadingScreen);
        }
      } else {
        debugPrint(
            "===========response status code ${response.body["error"]}===============${response.body}");

        if (response.statusText == ApiClient.somethingWentWrong) {
          showCustomSnackBar(AppStrings.checknetworkconnection, isError: true);
          signInLoading.value = false;
          refresh();
          return;
        }
        signInLoading.value = false;
        refresh();
        ApiChecker.checkApi(response);
        return;
      }
    } catch (e) {
      signInLoading.value = false;
      refresh();
      debugPrint("error $e");
    }
  }

  //=================================>> FORGET PASSWORD CONTROLLER <<===========================

  Rx<TextEditingController> forgetEmailController = TextEditingController().obs;

  //=================================>> FORGET PASSWORD METHOD <<===========================

  RxBool forgetPasswordLoading = false.obs;
  Future<void> forgetPassword(
      {required bool isForgot, required String email}) async {
    forgetPasswordLoading.value = true;
    refresh();
    var body = {"email": email};

    var response =
        await ApiClient.postData(ApiUrl.forgotPassword, jsonEncode(body));

    if (response.statusCode == 200) {
      forgetPasswordLoading.value = false;
      refresh();
      showCustomSnackBar(response.body["message"]!, isError: false);
      if (isForgot) {
        Get.offAllNamed(AppRoutes.otpVerifyScreen,
            arguments: AuthModel(
              forgetEmailController.value.text,
              AppStrings.forgotPassword,
            ));
      } else {
        Get.offAllNamed(AppRoutes.otpVerifyScreen,
            arguments: AuthModel(
              email,
              AppStrings.login,
            ));
      }
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: false);
        forgetPasswordLoading.value = false;
        refresh();
        return;
      } else {
        ApiChecker.checkApi(response);
        forgetPasswordLoading.value = false;
        refresh();
        return;
      }
    }
  }

  //============================>> VALIDATION CONTROLLER <<===========================

  Rx<TextEditingController> otpController = TextEditingController().obs;

  //============================>> VALIDATION METHOD <<===========================

  RxBool validationLoading = false.obs;

  Future<void> validation(
      {required String email, required String screenName}) async {
    debugPrint("================ Screen Name $screenName");

    validationLoading.value = true;
    refresh();

    // var body = {
    //   "email": email,
    //   "otp": otpController.value.text,
    // };
    var body2 = {
      "email": email,
      "code": otpController.value.text,
    };
    var response = screenName == AppStrings.login
        ? await ApiClient.postData(ApiUrl.userVerify, jsonEncode(body2))
        : await ApiClient.postData(ApiUrl.userVerify, jsonEncode(body2));

    if (response.statusCode == 200) {
      validationLoading.value = false;
      refresh();
      refresh();
      showCustomSnackBar(response.body["message"]!, isError: false);
      if (screenName == AppStrings.forgotPassword) {
        Get.offAllNamed(AppRoutes.createNewPassword);
      } else if (screenName == AppStrings.signUp) {
        Get.offAllNamed(AppRoutes.loginScreen);
      } else {
        SharePrefsHelper.setBool(AppConstants.isVarify, true);
        Get.offAllNamed(AppRoutes.homeScreen);
      }
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: true);
        validationLoading.value = false;
        refresh();
        return;
      } else {
        ApiChecker.checkApi(response);
        validationLoading.value = false;
        refresh();
        return;
      }
    }
  }

  //==================================== >> RESET PASSWORD CONTROLLER <<============================

  Rx<TextEditingController> resetNewPasswordController =
      TextEditingController().obs;
  Rx<TextEditingController> resetConfirmPasswordController =
      TextEditingController().obs;

  //==================================== >> RESET PASSWORD METHOD <<============================

  RxBool resetPasswordLoading = false.obs;
  Future<void> resetPassword() async {
    resetPasswordLoading.value = true;
    refresh();
    var body = {
      "email": forgetEmailController.value.text,
      "newPassword": resetNewPasswordController.value.text,
    };

    var response = await ApiClient.postData(
        ApiUrl.forgotCreateNewPassword, jsonEncode(body));

    if (response.statusCode == 200) {
      resetPasswordLoading.value = false;
      refresh();
      showCustomSnackBar(response.body["message"], isError: false);
      Get.offAllNamed(AppRoutes.loginScreen);
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: false);
        resetPasswordLoading.value = false;
        refresh();
        return;
      } else {
        ApiChecker.checkApi(response);
        resetPasswordLoading.value = false;
        refresh();
        return;
      }
    }
  }

  ///============================= Get Flag ===============

  RxList<Country> countriesList = <Country>[].obs;

  void fetchCountries() async {
    var response = await ApiClient.getData(ApiUrl.getCountryList);
    if (response.statusCode == 200) {
      countriesList.value = List<Country>.from(
          response.body["data"].map((x) => Country.fromJson(x)));
      refresh();
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: false);
        return;
      }
    }
  }
//============================================== Search Versicity ================================

  RxList<VersityNameModel> univercityList = <VersityNameModel>[].obs;

  searchUnivercity() async {
    var response = await ApiClient.getData(
        ApiUrl.getVersityList(query: universityController.value.text));

    if (response.statusCode == 200) {
      univercityList.value = List<VersityNameModel>.from(
          response.body["data"].map((x) => VersityNameModel.fromJson(x)));
      refresh();
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: false);
        return;
      }
    }
  }

  @override
  void onInit() {
    fetchCountries();
    super.onInit();
  }
}

class AuthModel {
  final String email;
  final String screenName;
  AuthModel(
    this.email,
    this.screenName,
  );
}

// To parse this JSON data, do
//
//     final country = countryFromJson(jsonString);

// To parse this JSON data, do
//
//     final versityNameModel = versityNameModelFromJson(jsonString);

VersityNameModel versityNameModelFromJson(String str) =>
    VersityNameModel.fromJson(json.decode(str));

String versityNameModelToJson(VersityNameModel data) =>
    json.encode(data.toJson());

class VersityNameModel {
  String? id;
  String? name;

  VersityNameModel({
    this.id,
    this.name,
  });

  factory VersityNameModel.fromJson(Map<String, dynamic> json) =>
      VersityNameModel(
        id: json["_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
      };
}
//  class Country {
//   String? common;
//   String? shortName;
//   String? flagUrl;

//   Country({
//     this.common,
//     this.shortName,
//     this.flagUrl,
//   });

//   factory Country.fromJson(Map<String, dynamic> json) => Country(
//     common: json["common"],
//     shortName: json["shortName"],
//     flagUrl: json["flagUrl"],
//   );

//   Map<String, dynamic> toJson() => {
//     "common": common,
//     "shortName": shortName,
//     "flagUrl": flagUrl,
//   };
// }