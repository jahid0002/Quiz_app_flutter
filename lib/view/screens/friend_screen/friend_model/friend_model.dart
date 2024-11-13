// To parse this JSON data, do
//
//     final friendsModel = friendsModelFromJson(jsonString);

import 'dart:convert';

FriendsModel friendsModelFromJson(String str) => FriendsModel.fromJson(json.decode(str));

String friendsModelToJson(FriendsModel data) => json.encode(data.toJson());

class FriendsModel {
  Country? country;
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

  FriendsModel({
    this.country,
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

  factory FriendsModel.fromJson(Map<String, dynamic> json) => FriendsModel(
    country: json["country"] == null ? null : Country.fromJson(json["country"]),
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
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
    isActive: json["isActive"],
  );

  Map<String, dynamic> toJson() => {
    "country": country?.toJson(),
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
