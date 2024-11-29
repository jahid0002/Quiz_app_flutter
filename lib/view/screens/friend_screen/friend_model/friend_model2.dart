
// To parse this JSON data, do
//
//     final friendModel2 = friendModel2FromJson(jsonString);

import 'dart:convert';

FriendModel2 friendModel2FromJson(String str) => FriendModel2.fromJson(json.decode(str));

String friendModel2ToJson(FriendModel2 data) => json.encode(data.toJson());

class FriendModel2 {
    FriendId? friendId;
    DateTime? playingAt;
    String? id;

    FriendModel2({
        this.friendId, 
        this.playingAt,
        this.id,
    });

    factory FriendModel2.fromJson(Map<String, dynamic> json) => FriendModel2(
        friendId: json["friendId"] == null ? null : FriendId.fromJson(json["friendId"]),
        playingAt: json["playingAt"] == null ? null : DateTime.parse(json["playingAt"]),
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "friendId": friendId?.toJson(),
        "playingAt": playingAt?.toIso8601String(),
        "_id": id,
    };
}

class FriendId {
    Country? country;
    Verification? verification;
    String? id;
    int? userId;
    String? fullName;
    String? email;
    String? password;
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
    int? rank;
    int? xp;

    FriendId({
        this.country,
        this.verification,
        this.id,
        this.userId,
        this.fullName,
        this.email,
        this.password,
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
        this.rank,
        this.xp,
    });

    factory FriendId.fromJson(Map<String, dynamic> json) => FriendId(
        country: json["country"] == null ? null : Country.fromJson(json["country"]),
        verification: json["verification"] == null ? null : Verification.fromJson(json["verification"]),
        id: json["_id"],
        userId: json["userId"],
        fullName: json["fullName"],
        email: json["email"],
        password: json["password"],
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
        "password": password,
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
        "rank": rank,
        "xp": xp,
    };
}

class Country {
    String? common;
    String? shortName;

    Country({
        this.common,
        this.shortName,
    });

    factory Country.fromJson(Map<String, dynamic> json) => Country(
        common: json["common"],
        shortName: json["shortName"],
    );

    Map<String, dynamic> toJson() => {
        "common": common,
        "shortName": shortName,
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
