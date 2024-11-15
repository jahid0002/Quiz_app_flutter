// To parse this JSON data, do
//
//     final leaderbordModel = leaderbordModelFromJson(jsonString);

import 'dart:convert';

LeaderbordModel leaderbordModelFromJson(String str) =>
    LeaderbordModel.fromJson(json.decode(str));

String leaderbordModelToJson(LeaderbordModel data) =>
    json.encode(data.toJson());

class LeaderbordModel {
  String? id;
  UserId? userId;
  int? xp;
  int? rank;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  LeaderbordModel({
    this.id,
    this.userId,
    this.xp,
    this.rank,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory LeaderbordModel.fromJson(Map<String, dynamic> json) =>
      LeaderbordModel(
        id: json["_id"],
        userId: json["userId"] == null ? null : UserId.fromJson(json["userId"]),
        xp: json["xp"],
        rank: json["rank"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId?.toJson(),
        "xp": xp,
        "rank": rank,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class UserId {
  Country? country;
  String? id;
  String? fullName;
  String? email;
  String? image;

  UserId({
    this.country,
    this.id,
    this.fullName,
    this.email,
    this.image,
  });

  factory UserId.fromJson(Map<String, dynamic> json) => UserId(
        country:
            json["country"] == null ? null : Country.fromJson(json["country"]),
        id: json["_id"],
        fullName: json["fullName"],
        email: json["email"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "country": country?.toJson(),
        "_id": id,
        "fullName": fullName,
        "email": email,
        "image": image,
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
