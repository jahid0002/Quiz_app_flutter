class InvitationModel2 {
  String? quizId;
  Quiz? quiz;

  InvitationModel2({this.quizId, this.quiz});

  factory InvitationModel2.fromJson(Map<String, dynamic> json) => InvitationModel2(
    quizId: json["quizId"],
    quiz: json["quiz"] == null ? null : Quiz.fromJson(json["quiz"]),
  );

  Map<String, dynamic> toJson() => {
    "quizId": quizId,
    "quiz": quiz?.toJson(),
  };

  // Helper function to parse the integer safely
  static int? parseInt(dynamic value) {
    if (value is String) {
      return int.tryParse(value);  // Try parsing the string to an int
    }
    return value as int?;
  }
}

class Quiz {
  String? quizId;
  Participant? participantA;
  Participant? participantB;
  List<Question>? questions;

  Quiz({this.quizId, this.participantA, this.participantB, this.questions});

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
    quizId: json["quizId"],
    participantA: json["participantA"] == null ? null : Participant.fromJson(json["participantA"]),
    participantB: json["participantB"] == null ? null : Participant.fromJson(json["participantB"]),
    questions: json["questions"] == null ? [] : List<Question>.from(json["questions"]!.map((x) => Question.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "quizId": quizId,
    "participantA": participantA?.toJson(),
    "participantB": participantB?.toJson(),
    "questions": questions == null ? [] : List<dynamic>.from(questions!.map((x) => x.toJson())),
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

  Question({this.question, this.mainId, this.questionId, this.readTime, this.answerTime, this.options, this.useCount, this.speciality, this.condition, this.explanation, this.id});

  factory Question.fromJson(Map<String, dynamic> json) => Question(
    question: json["question"],
    mainId: json["_mainId"],
    questionId: json["questionId"],
    readTime: json["readTime"],
    answerTime: json["answerTime"],
    options: json["options"] == null ? null : Options.fromJson(json["options"]),
    useCount: json["useCount"] != null ? InvitationModel2.parseInt(json["useCount"]) : null,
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

// class ParticipantA {
//   String? fullName;
//   ParticipantACountry? country;
//   String? id;
//   String? email;
//   String? university;
//   String? profession;
//   String? image;

//   ParticipantA({this.fullName, this.country, this.id, this.email, this.university, this.profession, this.image});

//   factory ParticipantA.fromJson(Map<String, dynamic> json) => ParticipantA(
//     fullName: json["fullName"],
//     country: json["country"] == null ? null : ParticipantACountry.fromJson(json["country"]),
//     id: json["_id"],
//     email: json["email"],
//     university: json["university"],
//     profession: json["profession"],
//     image: json["image"],
//   );

//   Map<String, dynamic> toJson() => {
//     "fullName": fullName,
//     "country": country?.toJson(),
//     "_id": id,
//     "email": email,
//     "university": university,
//     "profession": profession,
//     "image": image,
//   };
// }

// class ParticipantACountry {
//   String? common;
//   String? shortName;
//   String? flagUrl;

//   ParticipantACountry({this.common, this.shortName, this.flagUrl});

//   factory ParticipantACountry.fromJson(Map<String, dynamic> json) => ParticipantACountry(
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

// class ParticipantB {
//   String? fullName;
//   ParticipantBCountry? country;
//   String? id;
//   String? email;
//   String? university;
//   String? profession;
//   String? image;

//   ParticipantB({this.fullName, this.country, this.id, this.email, this.university, this.profession, this.image});

//   factory ParticipantB.fromJson(Map<String, dynamic> json) => ParticipantB(
//     fullName: json["fullName"],
//     country: json["country"] == null ? null : ParticipantBCountry.fromJson(json["country"]),
//     id: json["_id"],
//     email: json["email"],
//     university: json["university"],
//     profession: json["profession"],
//     image: json["image"],
//   );

//   Map<String, dynamic> toJson() => {
//     "fullName": fullName,
//     "country": country?.toJson(),
//     "_id": id,
//     "email": email,
//     "university": university,
//     "profession": profession,
//     "image": image,
//   };
// }

// class ParticipantBCountry {
//   String? common;
//   String? shortName;
//   String? flagUrl;

//   ParticipantBCountry({this.common, this.shortName, this.flagUrl});

//   factory ParticipantBCountry.fromJson(Map<String, dynamic> json) => ParticipantBCountry(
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

class Options {
  String? answer;
  String? optionA;
  String? optionB;
  String? optionC;
  String? optionD;
  String? optionE;

  Options({this.answer, this.optionA, this.optionB, this.optionC, this.optionD, this.optionE});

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
