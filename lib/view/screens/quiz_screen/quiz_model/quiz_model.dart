// To parse this JSON data, do
//
//     final finalResultModel = finalResultModelFromJson(jsonString);

import 'dart:convert';

FinalResultModel finalResultModelFromJson(String str) => FinalResultModel.fromJson(json.decode(str));

String finalResultModelToJson(FinalResultModel data) => json.encode(data.toJson());

class FinalResultModel {
    String? result;
    int? xp;
    int? playerScore;
    int? opponentScore;

    FinalResultModel({
        this.result,
        this.xp,
        this.playerScore,
        this.opponentScore,
    });

    factory FinalResultModel.fromJson(Map<String, dynamic> json) => FinalResultModel(
        result: json["result"],
        xp: json["xp"],
        playerScore: json["playerScore"],
        opponentScore: json["opponentScore"],
    );

    Map<String, dynamic> toJson() => {
        "result": result,
        "xp": xp,
        "playerScore": playerScore,
        "opponentScore": opponentScore,
    };
}
