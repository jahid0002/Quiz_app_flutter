// To parse this JSON data, do
//
//     final profileModel = profileModelFromJson(jsonString);

import 'dart:convert';

ProfileModel profileModelFromJson(String str) => ProfileModel.fromJson(json.decode(str));

String profileModelToJson(ProfileModel data) => json.encode(data.toJson());

class ProfileModel {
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
    bool? isActive;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;
    int? rank;
    int? xp;

    ProfileModel({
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
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.rank,
        this.xp,
    });

    factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        country: json["country"] == null ? null : Country.fromJson(json["country"]),
        verification: json["verification"] == null ? null : Verification.fromJson(json["verification"]),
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
        isActive: json["isActive"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        rank: json["rank"],
        xp: json["xp"],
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
        "isActive": isActive,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "rank": rank,
        "xp": xp,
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
