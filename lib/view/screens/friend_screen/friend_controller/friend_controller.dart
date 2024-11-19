import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/friend_model.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/loading_quiz_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_model/profile_model.dart';
import 'package:get/get.dart';

class FriendController extends GetxController {
  //=========================== Get Profile ===============================//
  final rxRequestStatus = Status.loading.obs;
  void setRxRequestStatus(Status value) => rxRequestStatus.value = value;

  Rx<FriendsModel> friendsModel = FriendsModel().obs;

  Future<void> getUserProfile() async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var response =
        await ApiClient.getData(ApiUrl.getUserProfile(userId: userId));

    if (response.statusCode == 200) {
      try {
        setRxRequestStatus(Status.completed);

        var data = response.body["data"];
        friendsModel.value = FriendsModel.fromJson(data);

        SharePrefsHelper.setString(AppConstants.userId, friendsModel.value.id);
        //initProfileTextField(friendsModel.value);
        debugPrint(
            '======================================>Profile Image ${friendsModel.value}');
        refresh();
      } catch (e) {
        // Catch parsing issues
        setRxRequestStatus(Status.error);
        debugPrint("Parsing error: $e");
        refresh();
      }
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        setRxRequestStatus(Status.internetError);
      } else {
        setRxRequestStatus(Status.error);
      }
      ApiChecker.checkApi(response);
      refresh();
    }
  }
  //=========================Search Friend==============================//

  RxList<String> cetagoryList = [
    AppStrings.name,
    AppStrings.email2,
    AppStrings.country2,
    AppStrings.profession2,
    AppStrings.university2
  ].obs;

  RxString currentCetagory = AppStrings.name.obs;
  RxInt cetagoryIndex = 0.obs;
  //========================== Search Selected Cetagory ==========================//
  String getCetagoryPrams() {
    switch (currentCetagory.value) {
      case AppStrings.name:
        return "fullName";
      case AppStrings.email2:
        return "email";
      case AppStrings.country2:
        return "country";
      case AppStrings.profession2:
        return "profession";
      case AppStrings.university2:
        return "university";
      default:
        return "fullName";
    }
  }

  Rx<TextEditingController> searchController = TextEditingController().obs;

  RxList<ProfileModel> searchList = <ProfileModel>[].obs;

  Future<void> searchFriend({required String searchValue}) async {
    final String cetagory = getCetagoryPrams();

    var response = await ApiClient.getData(
      ApiUrl.friendSearch(
        cetagory: cetagory,
        query: searchValue,
      ),
    );

    if (response.statusCode == 200) {
      try {
        setRxRequestStatus(Status.completed);

        var data = response.body["data"];
        searchList.value =
            List<ProfileModel>.from(data.map((x) => ProfileModel.fromJson(x)));

        searchList.refresh();

        debugPrint(
            // ignore: invalid_use_of_protected_member
            '======================================>Profile Image ${searchList.value}');
        refresh();
      } catch (e) {
        // Catch parsing issues
        setRxRequestStatus(Status.error);
        debugPrint("Parsing error: $e");
        refresh();
      }
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        setRxRequestStatus(Status.internetError);
      } else {
        setRxRequestStatus(Status.error);
      }
      ApiChecker.checkApi(response);
      refresh();
    }
  }

  //============================================ Play Friend ================================ 
  Rx<QuizModel> quizModel = QuizModel().obs;
  RxBool playStartLoading = false.obs;

  playFriend({required String friendId}) async {
    playStartLoading.value = true;
    refresh();

    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    var body = {
      "participantA": userId,
      "participantB": friendId,
    };

    var response =
        await ApiClient.postData(ApiUrl.playFriend, jsonEncode(body));  

    if (response.statusCode == 201) {
      playStartLoading.value = false;
      refresh();
      showCustomSnackBar(response.body["message"], isError: false);
     // Get.offAllNamed(AppRoutes.homeScreen);  
     quizModel.value = QuizModel.fromJson(response.body["data"]); 
     debugPrint('======================================>Play Friend ${quizModel.value}');
     // Get.toNamed(AppRoutes.loadingQuizScreen); 
     Get.to(()=>  LoadingQuizScreen(whoAreYou: AppStrings.participantA ,));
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
}
// To parse this JSON data, do
//
//     final quizModel = quizModelFromJson(jsonString);



QuizModel quizModelFromJson(String str) => QuizModel.fromJson(json.decode(str));

String quizModelToJson(QuizModel data) => json.encode(data.toJson());

class QuizModel {
    String? quizId;
    ParticipantA? participantA;
    ParticipantB? participantB;
    List<Question>? questions;
    String? id;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    QuizModel({
        this.quizId,
        this.participantA,
        this.participantB,
        this.questions,
        this.id,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory QuizModel.fromJson(Map<String, dynamic> json) => QuizModel(
        quizId: json["quizId"],
        participantA: json["participantA"] == null ? null : ParticipantA.fromJson(json["participantA"]),
        participantB: json["participantB"] == null ? null : ParticipantB.fromJson(json["participantB"]),
        questions: json["questions"] == null ? [] : List<Question>.from(json["questions"]!.map((x) => Question.fromJson(x))),
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "quizId": quizId,
        "participantA": participantA?.toJson(),
        "participantB": participantB?.toJson(),
        "questions": questions == null ? [] : List<dynamic>.from(questions!.map((x) => x.toJson())),
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}

class ParticipantA {
    String? fullName;
    ParticipantACountry? country;
    String? id;
    String? email;
    String? university;
    String? profession;
    String? image;

    ParticipantA({
        this.fullName,
        this.country,
        this.id,
        this.email,
        this.university,
        this.profession,
        this.image,
    });

    factory ParticipantA.fromJson(Map<String, dynamic> json) => ParticipantA(
        fullName: json["fullName"],
        country: json["country"] == null ? null : ParticipantACountry.fromJson(json["country"]),
        id: json["_id"],
        email: json["email"],
        university: json["university"],
        profession: json["profession"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "fullName": fullName,
        "country": country?.toJson(),
        "_id": id,
        "email": email,
        "university": university,
        "profession": profession,
        "image": image,
    };
}

class ParticipantACountry {
    String? common;

    ParticipantACountry({
        this.common,
    });

    factory ParticipantACountry.fromJson(Map<String, dynamic> json) => ParticipantACountry(
        common: json["common"],
    );

    Map<String, dynamic> toJson() => {
        "common": common,
    };
}

class ParticipantB {
    String? fullName;
    ParticipantBCountry? country;
    String? id;
    String? email;
    String? university;
    String? profession;
    String? image;

    ParticipantB({
        this.fullName,
        this.country,
        this.id,
        this.email,
        this.university,
        this.profession,
        this.image,
    });

    factory ParticipantB.fromJson(Map<String, dynamic> json) => ParticipantB(
        fullName: json["fullName"],
        country: json["country"] == null ? null : ParticipantBCountry.fromJson(json["country"]),
        id: json["_id"],
        email: json["email"],
        university: json["university"],
        profession: json["profession"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "fullName": fullName,
        "country": country?.toJson(),
        "_id": id,
        "email": email,
        "university": university,
        "profession": profession,
        "image": image,
    };
}

class ParticipantBCountry {
    String? common;
    String? shortName;
    String? flagUrl;

    ParticipantBCountry({
        this.common,
        this.shortName,
        this.flagUrl,
    });

    factory ParticipantBCountry.fromJson(Map<String, dynamic> json) => ParticipantBCountry(
        common: json["common"],
        shortName: json["shortName"],
        flagUrl: json["flagUrl"],
    );

    Map<String, dynamic> toJson() => {
        "common": common,
        "shortName": shortName,
        "flagUrl": flagUrl,
    };
}

class Question {
    String? question;
    String? mainId;
    String? questionId;
    String? readTime;
    String? answerTime;
    Options? options;
    int? useCount;
    String? speciality;
    String? condition;
    String? explanation;
    String? id;

    Question({
        this.question,
        this.mainId,
        this.questionId,
        this.readTime,
        this.answerTime,
        this.options,
        this.useCount,
        this.speciality,
        this.condition,
        this.explanation,
        this.id,
    });

    factory Question.fromJson(Map<String, dynamic> json) => Question(
        question: json["question"],
        mainId: json["_mainId"],
        questionId: json["questionId"],
        readTime: json["readTime"],
        answerTime: json["answerTime"],
        options: json["options"] == null ? null : Options.fromJson(json["options"]),
        useCount: json["useCount"],
        speciality: json["speciality"],
        condition: json["condition"],
        explanation: json["explanation"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "question": question,
        "_mainId": mainId,
        "questionId": questionId,
        "readTime": readTime,
        "answerTime": answerTime,
        "options": options?.toJson(),
        "useCount": useCount,
        "speciality": speciality,
        "condition": condition,
        "explanation": explanation,
        "_id": id,
    };
}

class Options {
    String? answer;
    String? optionA;
    String? optionB;
    String? optionC;
    String? optionD;
    String? optionE;

    Options({
        this.answer,
        this.optionA,
        this.optionB,
        this.optionC,
        this.optionD,
        this.optionE,
    });

    factory Options.fromJson(Map<String, dynamic> json) => Options(
        answer: json["answer"],
        optionA: json["optionA"],
        optionB: json["optionB"],
        optionC: json["optionC"],
        optionD: json["optionD"],
        optionE: json["optionE"],
    );

    Map<String, dynamic> toJson() => {
        "answer": answer,
        "optionA": optionA,
        "optionB": optionB,
        "optionC": optionC,
        "optionD": optionD,
        "optionE": optionE,
    };
}
