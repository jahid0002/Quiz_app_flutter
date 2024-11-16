


// To parse this JSON data, do
//
//     final invitationModel = invitationModelFromJson(jsonString);

import 'dart:convert';

InvitationModel invitationModelFromJson(String str) =>
    InvitationModel.fromJson(json.decode(str));

String invitationModelToJson(InvitationModel data) =>
    json.encode(data.toJson());

class InvitationModel {
  String? quizId;
  Player? player;

  InvitationModel({
    this.quizId,
    this.player,
  });

  factory InvitationModel.fromJson(Map<String, dynamic> json) =>
      InvitationModel(
        quizId: json["quizId"],
        player: json["player"] == null ? null : Player.fromJson(json["player"]),
      );

  Map<String, dynamic> toJson() => {
        "quizId": quizId,
        "player": player?.toJson(),
      };
}

class Player {
  Country? country;
  Verification? verification;
  String? id;
  int? userId;
  String? fullName;
  String? email;
  String? university;
  String? profession;
  bool? isEmailVerified;
  String? role;
  String? status;
  String? image;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  bool? isActive;

  Player({
    this.country,
    this.verification,
    this.id,
    this.userId,
    this.fullName,
    this.email,
    this.university,
    this.profession,
    this.isEmailVerified,
    this.role,
    this.status,
    this.image,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.isActive,
  });

  factory Player.fromJson(Map<String, dynamic> json) => Player(
        country:
            json["country"] == null ? null : Country.fromJson(json["country"]),
        verification: json["verification"] == null
            ? null
            : Verification.fromJson(json["verification"]),
        id: json["_id"],
        userId: json["userId"],
        fullName: json["fullName"],
        email: json["email"],
        university: json["university"],
        profession: json["profession"],
        isEmailVerified: json["isEmailVerified"],
        role: json["role"],
        status: json["status"],
        image: json["image"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        isActive: json["isActive"],
      );

  Map<String, dynamic> toJson() => {
        "country": country?.toJson(),
        "verification": verification?.toJson(),
        "_id": id,
        "userId": userId,
        "fullName": fullName,
        "email": email,
        "university": university,
        "profession": profession,
        "isEmailVerified": isEmailVerified,
        "role": role,
        "status": status,
        "image": image,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "isActive": isActive,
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

class Verification {
  dynamic code;
  dynamic expireDate;

  Verification({
    this.code,
    this.expireDate,
  });

  factory Verification.fromJson(Map<String, dynamic> json) => Verification(
        code: json["code"],
        expireDate: json["expireDate"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "expireDate": expireDate,
      };
}
