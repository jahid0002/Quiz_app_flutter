// To parse this JSON data, do
//
//     final reviewModeModel = reviewModeModelFromJson(jsonString);

import 'dart:convert';

ReviewModeModel reviewModeModelFromJson(String str) => ReviewModeModel.fromJson(json.decode(str));

String reviewModeModelToJson(ReviewModeModel data) => json.encode(data.toJson());

class ReviewModeModel {
  String? id;
  List<int>? intervalSettings;

  ReviewModeModel({
    this.id,
    this.intervalSettings,
  });

  factory ReviewModeModel.fromJson(Map<String, dynamic> json) => ReviewModeModel(
    id: json["_id"],
    intervalSettings: json["intervalSettings"] == null ? [] : List<int>.from(json["intervalSettings"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "intervalSettings": intervalSettings == null ? [] : List<dynamic>.from(intervalSettings!.map((x) => x)),
  };
}
