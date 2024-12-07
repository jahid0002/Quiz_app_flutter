// To parse this JSON data, do
//
//     final reviewModeModel = reviewModeModelFromJson(jsonString);

import 'dart:convert';
// To parse this JSON data, do
//
//     final reviewModeModel = reviewModeModelFromJson(jsonString);


ReviewModeModel reviewModeModelFromJson(String str) => ReviewModeModel.fromJson(json.decode(str));

String reviewModeModelToJson(ReviewModeModel data) => json.encode(data.toJson());

class ReviewModeModel {
    MainId? mainId;
    String? questionId;
    bool? isCurrect;
    String? performAnswer;
    int? intervalCount;
    bool? sleep;
    String? condition;
    String? id;
    DateTime? nextAvailableDate;

    ReviewModeModel({
        this.mainId,
        this.questionId,
        this.isCurrect,
        this.performAnswer,
        this.intervalCount,
        this.sleep,
        this.condition,
        this.id,
        this.nextAvailableDate,
    });

    factory ReviewModeModel.fromJson(Map<String, dynamic> json) => ReviewModeModel(
        mainId: json["_mainId"] == null ? null : MainId.fromJson(json["_mainId"]),
        questionId: json["questionId"],
        isCurrect: json["isCurrect"],
        performAnswer: json["performAnswer"],
        intervalCount: json["intervalCount"],
        sleep: json["sleep"],
        condition: json["condition"],
        id: json["_id"],
        nextAvailableDate: json["nextAvailableDate"] == null ? null : DateTime.parse(json["nextAvailableDate"]),
    );

    Map<String, dynamic> toJson() => {
        "_mainId": mainId?.toJson(),
        "questionId": questionId,
        "isCurrect": isCurrect,
        "performAnswer": performAnswer,
        "intervalCount": intervalCount,
        "sleep": sleep,
        "condition": condition,
        "_id": id,
        "nextAvailableDate": nextAvailableDate?.toIso8601String(),
    };
}

class MainId {
    Options? options;
    String? id;
    String? questionId;
    String? question;
    String? readTime;
    String? answerTime;
    int? useCount;
    String? speciality;
    String? condition;
    String? explanation;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;
    int? importanceLavel;

    MainId({
        this.options,
        this.id,
        this.questionId,
        this.question,
        this.readTime,
        this.answerTime,
        this.useCount,
        this.speciality,
        this.condition,
        this.explanation,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.importanceLavel,
    });

    factory MainId.fromJson(Map<String, dynamic> json) => MainId(
        options: json["options"] == null ? null : Options.fromJson(json["options"]),
        id: json["_id"],
        questionId: json["questionId"],
        question: json["question"],
        readTime: json["readTime"],
        answerTime: json["answerTime"],
        useCount: json["useCount"],
        speciality: json["speciality"],
        condition: json["condition"],
        explanation: json["explanation"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        importanceLavel: json["importanceLavel"],
    );

    Map<String, dynamic> toJson() => {
        "options": options?.toJson(),
        "_id": id,
        "questionId": questionId,
        "question": question,
        "readTime": readTime,
        "answerTime": answerTime,
        "useCount": useCount,
        "speciality": speciality,
        "condition": condition,
        "explanation": explanation,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "importanceLavel": importanceLavel,
    };
}

class Options {
    String? optionA;
    String? optionB;
    String? optionC;
    String? optionD;
    String? optionE;
    String? answer;

    Options({
        this.optionA,
        this.optionB,
        this.optionC,
        this.optionD,
        this.optionE,
        this.answer,
    });

    factory Options.fromJson(Map<String, dynamic> json) => Options(
        optionA: json["optionA"],
        optionB: json["optionB"],
        optionC: json["optionC"],
        optionD: json["optionD"],
        optionE: json["optionE"],
        answer: json["answer"],
    );

    Map<String, dynamic> toJson() => {
        "optionA": optionA,
        "optionB": optionB,
        "optionC": optionC,
        "optionD": optionD,
        "optionE": optionE,
        "answer": answer,
    };
}


ReviewModeModel2 reviewModeModel2FromJson(String str) =>
    ReviewModeModel2.fromJson(json.decode(str));

String reviewModeModel2ToJson(ReviewModeModel2 data) =>
    json.encode(data.toJson());

class ReviewModeModel2 {
  String? id;
  int? v;
  DateTime? createdAt;
  List<double>? intervalSettings;
  DateTime? updatedAt;

  ReviewModeModel2({
    this.id,
    this.v,
    this.createdAt,
    this.intervalSettings,
    this.updatedAt,
  });

  factory ReviewModeModel2.fromJson(Map<String, dynamic> json) =>
      ReviewModeModel2(
        id: json["_id"],
        v: json["__v"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        intervalSettings: json["intervalSettings"] == null
            ? []
            : List<double>.from(
                json["intervalSettings"]!.map((x) => x?.toDouble())),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "__v": v,
        "createdAt": createdAt?.toIso8601String(),
        "intervalSettings": intervalSettings == null
            ? []
            : List<dynamic>.from(intervalSettings!.map((x) => x)),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
