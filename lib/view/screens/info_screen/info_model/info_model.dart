import '../../../../../utils/app_strings/app_strings.dart';

// To parse this JSON data, do
//
//     final infoModel = infoModelFromJson(jsonString);

import 'dart:convert';

InfoModel infoModelFromJson(String str) => InfoModel.fromJson(json.decode(str));

String infoModelToJson(InfoModel data) => json.encode(data.toJson());

class InfoModel {
  String? id;
  String? title;
  String? subTitle;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  InfoModel({
    this.id,
    this.title,
    this.subTitle,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory InfoModel.fromJson(Map<String, dynamic> json) => InfoModel(
    id: json["_id"],
    title: json["title"],
    subTitle: json["subTitle"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "subTitle": subTitle,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}




/*
class InfoModel {
  String headerName;
  String secondName;
  String endName;
  String title;

  InfoModel({
    required this.headerName,
    required this.secondName,
    required this.endName,
    required this.title,
  });
}*/

List<InfoModel> contents = [
  InfoModel(
    title: AppStrings.headerName1,
    subTitle: AppStrings.secondName1,
  ),
  InfoModel(
    title: AppStrings.headerName1,
    subTitle: AppStrings.secondName1,
  ),
  InfoModel(
    title: AppStrings.headerName1,
    subTitle: AppStrings.secondName1,
  ),
  InfoModel(
    title: AppStrings.headerName1,
    subTitle: AppStrings.secondName1,
  ),
  InfoModel(
    title: AppStrings.headerName1,
    subTitle: AppStrings.secondName1,
  ),
];
