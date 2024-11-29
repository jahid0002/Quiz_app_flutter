

// To parse this JSON data, do
//
//     final cetagoriesModel = cetagoriesModelFromJson(jsonString);

import 'dart:convert';

CetagoriesModel cetagoriesModelFromJson(String str) => CetagoriesModel.fromJson(json.decode(str));

String cetagoriesModelToJson(CetagoriesModel data) => json.encode(data.toJson());

class CetagoriesModel {
    Condition? condition1;
    Condition? condition2;
    Condition? condition3;
    String? id;
    String? name;
    String? status;
    String? image;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    CetagoriesModel({
        this.condition1,
        this.condition2,
        this.condition3,
        this.id,
        this.name,
        this.status,
        this.image,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory CetagoriesModel.fromJson(Map<String, dynamic> json) => CetagoriesModel(
        condition1: json["condition1"] == null ? null : Condition.fromJson(json["condition1"]),
        condition2: json["condition2"] == null ? null : Condition.fromJson(json["condition2"]),
        condition3: json["condition3"] == null ? null : Condition.fromJson(json["condition3"]),
        id: json["_id"],
        name: json["name"],
        status: json["status"],
        image: json["image"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "condition1": condition1?.toJson(),
        "condition2": condition2?.toJson(),
        "condition3": condition3?.toJson(),
        "_id": id,
        "name": name,
        "status": status,
        "image": image,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}

class Condition {
    String? name;
    String? pdf;

    Condition({
        this.name,
        this.pdf,
    });

    factory Condition.fromJson(Map<String, dynamic> json) => Condition(
        name: json["name"],
        pdf: json["pdf"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "pdf": pdf,
    };
}
