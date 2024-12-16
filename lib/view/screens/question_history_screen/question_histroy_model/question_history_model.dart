// To parse this JSON data, do
//
//     final questionHistoryModel = questionHistoryModelFromJson(jsonString);

import 'dart:convert';

QuestionHistoryModel questionHistoryModelFromJson(String str) => QuestionHistoryModel.fromJson(json.decode(str));

String questionHistoryModelToJson(QuestionHistoryModel data) => json.encode(data.toJson());

class QuestionHistoryModel {
    MainId? mainId;
    String? questionId;
    bool? isCurrect;
    String? performAnswer;
    String? id;

    QuestionHistoryModel({
        this.mainId,
        this.questionId,
        this.isCurrect,
        this.performAnswer,
        this.id,
    });

    factory QuestionHistoryModel.fromJson(Map<String, dynamic> json) => QuestionHistoryModel(
        mainId: json["_mainId"] == null ? null : MainId.fromJson(json["_mainId"]),
        questionId: json["questionId"],
        isCurrect: json["isCurrect"],
        performAnswer: json["performAnswer"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "_mainId": mainId?.toJson(),
        "questionId": questionId,
        "isCurrect": isCurrect,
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
    Speciality? speciality;
    Condition? condition;
    String? explanation;
    String? createdAt;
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
        speciality: json["speciality"] == null ? null : Speciality.fromJson(json["speciality"]),
        condition: json["condition"] == null ? null : Condition.fromJson(json["condition"]),
        explanation: json["explanation"],
        createdAt: json["createdAt"],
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
        "speciality": speciality?.toJson(),
        "condition": condition?.toJson(),
        "explanation": explanation,
        "createdAt": createdAt,
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "importanceLavel": importanceLavel,
    };
}

class Condition {
    String? id;
    String? specialityId;
    String? name;
    String? pdf;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    Condition({
        this.id,
        this.specialityId,
        this.name,
        this.pdf,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Condition.fromJson(Map<String, dynamic> json) => Condition(
        id: json["_id"],
        specialityId: json["specialityId"],
        name: json["name"],
        pdf: json["pdf"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "specialityId": specialityId,
        "name": name,
        "pdf": pdf,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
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

class Speciality {
    String? id;
    String? name;
    List<String>? conditions;
    String? status;
    String? image;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    Speciality({
        this.id,
        this.name,
        this.conditions,
        this.status,
        this.image,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Speciality.fromJson(Map<String, dynamic> json) => Speciality(
        id: json["_id"],
        name: json["name"],
        conditions: json["conditions"] == null ? [] : List<String>.from(json["conditions"]!.map((x) => x)),
        status: json["status"],
        image: json["image"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "conditions": conditions == null ? [] : List<dynamic>.from(conditions!.map((x) => x)),
        "status": status,
        "image": image,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}
