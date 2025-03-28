

// To parse this JSON data, do
//
//     final sponserModel = sponserModelFromJson(jsonString);

import 'dart:convert';

SponserModel sponserModelFromJson(String str) => SponserModel.fromJson(json.decode(str));

String sponserModelToJson(SponserModel data) => json.encode(data.toJson());

class SponserModel {
    String? id;
    String? image;
    bool? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;
    int? impressionCount;

    SponserModel({
        this.id,
        this.image,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.impressionCount,
    });

    factory SponserModel.fromJson(Map<String, dynamic> json) => SponserModel(
        id: json["_id"],
        image: json["image"],
        status: json["status"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        impressionCount: json["impressionCount"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "image": image,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "impressionCount": impressionCount,
    };
}
