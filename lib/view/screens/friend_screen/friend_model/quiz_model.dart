
// // To parse this JSON data, do
// //
// //     final quizModel = quizModelFromJson(jsonString);

// import 'dart:convert';

// QuizModel quizModelFromJson(String str) => QuizModel.fromJson(json.decode(str));

// String quizModelToJson(QuizModel data) => json.encode(data.toJson());

// class QuizModel {
//   String? quizId;
//   ParticipantA? participantA;
//   ParticipantB? participantB;
//   List<Question>? questions;
//   String? id;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   int? v;

//   QuizModel({
//     this.quizId,
//     this.participantA,
//     this.participantB,
//     this.questions,
//     this.id,
//     this.createdAt,
//     this.updatedAt,
//     this.v,
//   });

//   factory QuizModel.fromJson(Map<String, dynamic> json) => QuizModel(
//         quizId: json["quizId"],
//         participantA: json["participantA"] == null
//             ? null
//             : ParticipantA.fromJson(json["participantA"]),
//         participantB: json["participantB"] == null
//             ? null
//             : ParticipantB.fromJson(json["participantB"]),
//         questions: json["questions"] == null
//             ? []
//             : List<Question>.from(
//                 json["questions"]!.map((x) => Question.fromJson(x))),
//         id: json["_id"],
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null
//             ? null
//             : DateTime.parse(json["updatedAt"]),
//         v: json["__v"],
//       );

//   Map<String, dynamic> toJson() => {
//         "quizId": quizId,
//         "participantA": participantA?.toJson(),
//         "participantB": participantB?.toJson(),
//         "questions": questions == null
//             ? []
//             : List<dynamic>.from(questions!.map((x) => x.toJson())),
//         "_id": id,
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//         "__v": v,
//       };
// }

// class ParticipantA {
//   String? fullName;
//   ParticipantACountry? country;
//   String? id;
//   String? email;
//   String? university;
//   String? profession;
//   String? image;

//   ParticipantA({
//     this.fullName,
//     this.country,
//     this.id,
//     this.email,
//     this.university,
//     this.profession,
//     this.image,
//   });

//   factory ParticipantA.fromJson(Map<String, dynamic> json) => ParticipantA(
//         fullName: json["fullName"],
//         country: json["country"] == null
//             ? null
//             : ParticipantACountry.fromJson(json["country"]),
//         id: json["_id"],
//         email: json["email"],
//         university: json["university"],
//         profession: json["profession"],
//         image: json["image"],
//       );

//   Map<String, dynamic> toJson() => {
//         "fullName": fullName,
//         "country": country?.toJson(),
//         "_id": id,
//         "email": email,
//         "university": university,
//         "profession": profession,
//         "image": image,
//       };
// }

// class ParticipantACountry {
//   String? common;

//   ParticipantACountry({
//     this.common,
//   });

//   factory ParticipantACountry.fromJson(Map<String, dynamic> json) =>
//       ParticipantACountry(
//         common: json["common"],
//       );

//   Map<String, dynamic> toJson() => {
//         "common": common,
//       };
// }

// class ParticipantB {
//   String? fullName;
//   ParticipantBCountry? country;
//   String? id;
//   String? email;
//   String? university;
//   String? profession;
//   String? image;

//   ParticipantB({
//     this.fullName,
//     this.country,
//     this.id,
//     this.email,
//     this.university,
//     this.profession,
//     this.image,
//   });

//   factory ParticipantB.fromJson(Map<String, dynamic> json) => ParticipantB(
//         fullName: json["fullName"],
//         country: json["country"] == null
//             ? null
//             : ParticipantBCountry.fromJson(json["country"]),
//         id: json["_id"],
//         email: json["email"],
//         university: json["university"],
//         profession: json["profession"],
//         image: json["image"],
//       );

//   Map<String, dynamic> toJson() => {
//         "fullName": fullName,
//         "country": country?.toJson(),
//         "_id": id,
//         "email": email,
//         "university": university,
//         "profession": profession,
//         "image": image,
//       };
// }

// class ParticipantBCountry {
//   String? common;
//   String? shortName;
//   String? flagUrl;

//   ParticipantBCountry({
//     this.common,
//     this.shortName,
//     this.flagUrl,
//   });

//   factory ParticipantBCountry.fromJson(Map<String, dynamic> json) =>
//       ParticipantBCountry(
//         common: json["common"],
//         shortName: json["shortName"],
//         flagUrl: json["flagUrl"],
//       );

//   Map<String, dynamic> toJson() => {
//         "common": common,
//         "shortName": shortName,
//         "flagUrl": flagUrl,
//       };
// }

// class Question {
//   String? question;
//   String? mainId;
//   String? questionId;
//   String? readTime;
//   String? answerTime;
//   Options? options;
//   int? useCount;
//   String? speciality;
//   String? condition;
//   String? explanation;
//   String? id;

//   Question({
//     this.question,
//     this.mainId,
//     this.questionId,
//     this.readTime,
//     this.answerTime,
//     this.options,
//     this.useCount,
//     this.speciality,
//     this.condition,
//     this.explanation,
//     this.id,
//   });

//   factory Question.fromJson(Map<String, dynamic> json) => Question(
//         question: json["question"],
//         mainId: json["_mainId"],
//         questionId: json["questionId"],
//         readTime: json["readTime"],
//         answerTime: json["answerTime"],
//         options:
//             json["options"] == null ? null : Options.fromJson(json["options"]),
//         useCount: json["useCount"],
//         speciality: json["speciality"],
//         condition: json["condition"],
//         explanation: json["explanation"],
//         id: json["_id"],
//       );

//   Map<String, dynamic> toJson() => {
//         "question": question,
//         "_mainId": mainId,
//         "questionId": questionId,
//         "readTime": readTime,
//         "answerTime": answerTime,
//         "options": options?.toJson(),
//         "useCount": useCount,
//         "speciality": speciality,
//         "condition": condition,
//         "explanation": explanation,
//         "_id": id,
//       };
// }

// class Options {
//   String? answer;
//   String? optionA;
//   String? optionB;
//   String? optionC;
//   String? optionD;
//   String? optionE;

//   Options({
//     this.answer,
//     this.optionA,
//     this.optionB,
//     this.optionC,
//     this.optionD,
//     this.optionE,
//   });

//   factory Options.fromJson(Map<String, dynamic> json) => Options(
//         answer: json["answer"],
//         optionA: json["optionA"],
//         optionB: json["optionB"],
//         optionC: json["optionC"],
//         optionD: json["optionD"],
//         optionE: json["optionE"],
//       );

//   Map<String, dynamic> toJson() => {
//         "answer": answer,
//         "optionA": optionA,
//         "optionB": optionB,
//         "optionC": optionC,
//         "optionD": optionD,
//         "optionE": optionE,
//       };
// }
// To parse this JSON data, do
//
//     final quizModel = quizModelFromJson(jsonString);

import 'dart:convert';

QuizModel quizModelFromJson(String str) => QuizModel.fromJson(json.decode(str));

String quizModelToJson(QuizModel data) => json.encode(data.toJson());

class QuizModel {
    String? quizId;
    Participant? participantA;
    Participant? participantB;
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
        participantA: json["participantA"] == null ? null : Participant.fromJson(json["participantA"]),
        participantB: json["participantB"] == null ? null : Participant.fromJson(json["participantB"]),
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

class Participant {
    String? fullName;
    Country? country;
    String? id;
    String? email;
    String? university;
    String? profession;
    String? image;
    String? rank;

    Participant({
        this.fullName,
        this.country,
        this.id,
        this.email,
        this.university,
        this.profession,
        this.image,
        this.rank,
    });

    factory Participant.fromJson(Map<String, dynamic> json) => Participant(
        fullName: json["fullName"],
        country: json["country"] == null ? null : Country.fromJson(json["country"]),
        id: json["_id"],
        email: json["email"],
        university: json["university"],
        profession: json["profession"],
        image: json["image"],
        rank: json["rank"],
    );

    Map<String, dynamic> toJson() => {
        "fullName": fullName,
        "country": country?.toJson(),
        "_id": id,
        "email": email,
        "university": university,
        "profession": profession,
        "image": image,
        "rank": rank,
    };
}

class Country {
    String? common;
    String? shortName;
    String? flagUrl;

    Country({
        this.common,
        this.shortName,
        this.flagUrl,
    });

    factory Country.fromJson(Map<String, dynamic> json) => Country(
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
