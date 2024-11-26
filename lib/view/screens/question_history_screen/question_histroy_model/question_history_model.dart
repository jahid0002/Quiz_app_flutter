import 'dart:convert';

QuestionHistoryModel questionHistoryModelFromJson(String str) =>
    QuestionHistoryModel.fromJson(json.decode(str));

String questionHistoryModelToJson(QuestionHistoryModel data) =>
    json.encode(data.toJson());

class QuestionHistoryModel {
  MainId? mainId;
  String? questionId;
  bool? isCorrect;  // Corrected typo from 'isCurrect'
  String? performAnswer;
  String? id;

  QuestionHistoryModel({
    this.mainId,
    this.questionId,
    this.isCorrect,
    this.performAnswer,
    this.id,
  });

  factory QuestionHistoryModel.fromJson(Map<String, dynamic> json) {
    return QuestionHistoryModel(
      mainId: json["_mainId"] != null ? MainId.fromJson(json["_mainId"]) : null,
      questionId: json["questionId"] as String?,
      isCorrect: json["isCurrect"] as bool?,  // Typo fixed to match JSON field
      performAnswer: json["performAnswer"] as String?,
      id: json["_id"] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        "_mainId": mainId?.toJson(),
        "questionId": questionId,
        "isCurrect": isCorrect,
        "performAnswer": performAnswer,
        "_id": id,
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
  String? createdAt;
  String? updatedAt;
  int? v;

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
  });

  factory MainId.fromJson(Map<String, dynamic> json) => MainId(
        options: json["options"] != null ? Options.fromJson(json["options"]) : null,
        id: json["_id"] as String?,
        questionId: json["questionId"] as String?,
        question: json["question"] as String?,
        readTime: json["readTime"] as String?,
        answerTime: json["answerTime"] as String?,
        useCount: json["useCount"] != null ? int.tryParse(json["useCount"].toString()) : null,
        speciality: json["speciality"] as String?,
        condition: json["condition"] as String?,
        explanation: json["explanation"] as String?,
        createdAt: json["createdAt"] as String?,
        updatedAt: json["updatedAt"] as String?,
        v: json["__v"] != null ? int.tryParse(json["__v"].toString()) : null,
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
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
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
        answer: json["answer"] as String?,
        optionA: json["optionA"] as String?,
        optionB: json["optionB"] as String?,
        optionC: json["optionC"] as String?,
        optionD: json["optionD"] as String?,
        optionE: json["optionE"] as String?,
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
