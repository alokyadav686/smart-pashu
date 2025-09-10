// To parse this JSON data, do
//
//     final cattleAnalyticsModel = cattleAnalyticsModelFromJson(jsonString);

import 'dart:convert';

CattleAnalyticsModel cattleAnalyticsModelFromJson(String str) => CattleAnalyticsModel.fromJson(json.decode(str));

String cattleAnalyticsModelToJson(CattleAnalyticsModel data) => json.encode(data.toJson());

class CattleAnalyticsModel {
    List<Prediction> predictions;

    CattleAnalyticsModel({
        required this.predictions,
    });

    factory CattleAnalyticsModel.fromJson(Map<String, dynamic> json) => CattleAnalyticsModel(
        predictions: List<Prediction>.from(json["predictions"].map((x) => Prediction.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "predictions": List<dynamic>.from(predictions.map((x) => x.toJson())),
    };
}

class Prediction {
    String predictionClass;
    double confidence;

    Prediction({
        required this.predictionClass,
        required this.confidence,
    });

    factory Prediction.fromJson(Map<String, dynamic> json) => Prediction(
        predictionClass: json["class"],
        confidence: json["confidence"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "class": predictionClass,
        "confidence": confidence,
    };
}
