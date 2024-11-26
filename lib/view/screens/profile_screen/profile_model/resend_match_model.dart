// To parse this JSON data, do
//
//     final resaendMatchModel = resaendMatchModelFromJson(jsonString);

import 'dart:convert';

ResaendMatchModel resaendMatchModelFromJson(String str) => ResaendMatchModel.fromJson(json.decode(str));

String resaendMatchModelToJson(ResaendMatchModel data) => json.encode(data.toJson());

class ResaendMatchModel {
    OpponentId? opponentId;
    String? result;
    int? xp;
    String? id;

    ResaendMatchModel({
        this.opponentId,
        this.result,
        this.xp,
        this.id,
    });

    factory ResaendMatchModel.fromJson(Map<String, dynamic> json) => ResaendMatchModel(
        opponentId: json["opponentId"] == null ? null : OpponentId.fromJson(json["opponentId"]),
        result: json["result"],
        xp: json["xp"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "opponentId": opponentId?.toJson(),
        "result": result,
        "xp": xp,
        "_id": id,
    };
}

class OpponentId {
    Country? country;
    String? id;
    int? userId;
    String? fullName;
    String? email;
    String? university;
    String? image;
    int? rank;
    int? xp;

    OpponentId({
        this.country,
        this.id,
        this.userId,
        this.fullName,
        this.email,
        this.university,
        this.image,
        this.rank,
        this.xp,
    });

    factory OpponentId.fromJson(Map<String, dynamic> json) => OpponentId(
        country: json["country"] == null ? null : Country.fromJson(json["country"]),
        id: json["_id"],
        userId: json["userId"],
        fullName: json["fullName"],
        email: json["email"],
        university: json["university"],
        image: json["image"],
        rank: json["rank"],
        xp: json["xp"],
    );

    Map<String, dynamic> toJson() => {
        "country": country?.toJson(),
        "_id": id,
        "userId": userId,
        "fullName": fullName,
        "email": email,
        "university": university,
        "image": image,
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
