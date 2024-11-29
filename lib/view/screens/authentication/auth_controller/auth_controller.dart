// ignore_for_file: avoid_print
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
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
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
//import 'package:http/http.dart' as http;

class AuthController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn();

//============================= Sign Up With Google ==============================
  Future<void> signUpWithGoogle() async {
    try {
      final GoogleSignInAccount? googleSignInAccount =
          await googleSignIn.signIn();

      if (googleSignInAccount == null) {
        debugPrint(
            "============Null google sign in account================");
        return;
      }

      final GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
          idToken: googleSignInAuthentication.idToken,
          accessToken: googleSignInAuthentication.accessToken);

      final UserCredential userCredential =
          await auth.signInWithCredential(credential);

      debugPrint(
          "===========User credential=============${userCredential.user?.displayName.toString()}");

      debugPrint(
          "==========User credential================${userCredential.user?.email.toString()}");
    } catch (e) {
      if (kDebugMode) {
        print(
            "===========Error in google sign in==============================$e");
      }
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
        // Request Apple credentials
        final appleCredential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
        );

        // Create OAuth credential for Firebase
        final oauthCredential = OAuthProvider("apple.com").credential(
          idToken: appleCredential.identityToken,
          accessToken: appleCredential.authorizationCode,
        );

        // Sign in with Firebase
        final UserCredential userCredential =
            await auth.signInWithCredential(oauthCredential);

        return userCredential.user;
      } on FirebaseAuthException catch (e) {
        print("Error with Apple Sign-In: $e");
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

  //=====================>> SIGN UP CONTROLLER <<====================

  Rx<TextEditingController> fullNameController = TextEditingController().obs;
  Rx<TextEditingController> countryController = TextEditingController().obs;
  Rx<TextEditingController> universityController = TextEditingController().obs;
  Rx<TextEditingController> professionController = TextEditingController().obs;
  Rx<TextEditingController> emailController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;  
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

    var response = await ApiClient.postData(ApiUrl.login, jsonEncode(body));

    if (response.statusCode == 200) {
      signInLoading.value = false;
      refresh();
      showCustomSnackBar(response.body["message"]!, isError: false);
      SharePrefsHelper.setString(
          AppConstants.bearerToken, response.body["data"]["accessToken"]);
      SharePrefsHelper.setString(
          AppConstants.userId, response.body["data"]["_id"]);  
            SocketApi.init();
      if (response.body["data"]["isEmailVerified"] == false) {
        forgetPassword(
            isForgot: false, email: signInEmailController.value.text);
      } else {
        Get.offAllNamed(AppRoutes.homeScreen);
      }
    } else {
      debugPrint(
          "===========response status code ${response.body["error"]}===============${response.body}");
      
      if (response.statusText == ApiClient.somethingWentWrong) {
        showCustomSnackBar(AppStrings.checknetworkconnection, isError: true); 
        signInLoading.value = false;
      refresh();
        return;
      } else { 
          signInLoading.value = false;
      refresh();
        ApiChecker.checkApi(response);
        return;
      }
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

    var body = {
      "email": email,
      "otp": otpController.value.text,
    };
    var body2 = {
      "email": email,
      "code": otpController.value.text,
    };
    var response = screenName == AppStrings.login
        ? await ApiClient.postData(ApiUrl.userVerify, jsonEncode(body2))
        : await ApiClient.postData(ApiUrl.otp, jsonEncode(body));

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
  final Dio dio = Dio();
  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 60);

  int retryAttempts = 3;

  while (retryAttempts > 0) {
    try {
      var response = await dio.get(
        'https://restcountries.com/v3.1/all',
        options: Options(
          headers: {'Accept': 'application/json'}, // Ensure correct headers
        ),
      );

      if (response.statusCode == 200) {
        List<dynamic> countriesJson = response.data;

        // Print or process the countries
        debugPrint("Total Countries: ${countriesJson.length}");
        break; // Exit retry loop on success
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }

    } on DioException catch (e) {
      debugPrint('DioException Type: ${e.type}');
      debugPrint('Error Message: ${e.message}');
      if (e.response != null) {
        debugPrint('Response Data: ${e.response?.data}');
        debugPrint('Response Headers: ${e.response?.headers}');
      }

      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.receiveTimeout) {
        debugPrint('Network error: ${e.message}. Retrying...');
      } else {
        debugPrint('Unexpected Dio error: ${e.message}');
        break;  // Stop retrying on non-network errors
      }
    } catch (e, stackTrace) {
      debugPrint('Unexpected error: $e');
      debugPrint('Stack trace: $stackTrace');
    }

    retryAttempts--;
    if (retryAttempts > 0) {
      await Future.delayed(const Duration(seconds: 3)); // Retry delay
    }
  }

  if (retryAttempts == 0) {
    debugPrint('Failed to fetch countries after multiple attempts.');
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


class Country {
  final String name;      // Full country name
  final String code;      // ISO Alpha-2 code
  final String flagUrl;   // URL of the country's flag (PNG format)

  Country({
    required this.name,
    required this.code,
    required this.flagUrl,
  });

  // Factory constructor to create a Country object from JSON
  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name']['common'] ?? 'Unknown', // Provide a fallback value
      code: json['cca2'] ?? 'N/A',              // Handle missing codes
      flagUrl: json['flags']['png'] ?? '',      // Default to empty if no flag URL
    );
  }

  // Optional: Override the toString method for better debugging output
  @override
  String toString() {
    return 'Country(name: $name, code: $code, flagUrl: $flagUrl)';
  }
}

