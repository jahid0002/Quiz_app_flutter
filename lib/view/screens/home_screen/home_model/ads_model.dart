

// To parse this JSON data, do
//
//     final adsModel = adsModelFromJson(jsonString);

import 'dart:convert';

AdsModel adsModelFromJson(String str) => AdsModel.fromJson(json.decode(str));

String adsModelToJson(AdsModel data) => json.encode(data.toJson());

class AdsModel {
    String? id;
    bool? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;
    String? content;
    String? showingPeriod;
    int? impressionCount;

    AdsModel({
        this.id,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.content,
        this.showingPeriod,
        this.impressionCount,
    });

    factory AdsModel.fromJson(Map<String, dynamic> json) => AdsModel(
        id: json["_id"],
        status: json["status"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        content: json["content"],
        showingPeriod: json["showing_period"],
        impressionCount: json["impressionCount"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "content": content,
        "showing_period": showingPeriod,
        "impressionCount": impressionCount,
    };
}
