

// To parse this JSON data, do
//
//     final leaderBroadMessageModel = leaderBroadMessageModelFromJson(jsonString);

import 'dart:convert';

LeaderBroadMessageModel leaderBroadMessageModelFromJson(String str) => LeaderBroadMessageModel.fromJson(json.decode(str));

String leaderBroadMessageModelToJson(LeaderBroadMessageModel data) => json.encode(data.toJson());

class LeaderBroadMessageModel {
    String? id;
    String? message;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    LeaderBroadMessageModel({
        this.id,
        this.message,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory LeaderBroadMessageModel.fromJson(Map<String, dynamic> json) => LeaderBroadMessageModel(
        id: json["_id"],
        message: json["message"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "message": message,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}
