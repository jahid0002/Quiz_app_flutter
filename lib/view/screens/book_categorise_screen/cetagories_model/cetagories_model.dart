// To parse this JSON data, do
//
//     final cetagoriesModel = cetagoriesModelFromJson(jsonString);

import 'dart:convert';

CetagoriesModel cetagoriesModelFromJson(String str) => CetagoriesModel.fromJson(json.decode(str));

String cetagoriesModelToJson(CetagoriesModel data) => json.encode(data.toJson());

class CetagoriesModel {
    String? id;
    String? name;
    List<Condition>? conditions;
    String? status;
    String? image;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    CetagoriesModel({
        this.id,
        this.name,
        this.conditions,
        this.status,
        this.image,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory CetagoriesModel.fromJson(Map<String, dynamic> json) => CetagoriesModel(
        id: json["_id"],
        name: json["name"],
        conditions: json["conditions"] == null ? [] : List<Condition>.from(json["conditions"]!.map((x) => Condition.fromJson(x))),
        status: json["status"],
        image: json["image"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "conditions": conditions == null ? [] : List<dynamic>.from(conditions!.map((x) => x.toJson())),
        "status": status,
        "image": image,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}

class Condition {
    String? id;
    String? specialityId;
    String? name;
    String? pdf;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    Condition({
        this.id,
        this.specialityId,
        this.name,
        this.pdf,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Condition.fromJson(Map<String, dynamic> json) => Condition(
        id: json["_id"],
        specialityId: json["specialityId"],
        name: json["name"],
        pdf: json["pdf"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "specialityId": specialityId,
        "name": name,
        "pdf": pdf,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}
