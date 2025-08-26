class RatingDataModel {
  RatingDataModel({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final List<RatingData> data;
  final String? timestamp;

  factory RatingDataModel.fromJson(Map<String, dynamic> json){
    return RatingDataModel(
      success: json["success"],
      data: json["data"] == null ? [] : List<RatingData>.from(json["data"]!.map((x) => RatingData.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class RatingData {
  RatingData({
    required this.averageScore,
    required this.productCode,
    required this.totalReviews,
    required this.score,
    required this.maxScore,
    required this.details,
  });

  final num? averageScore;
  final String? productCode;
  final num? totalReviews;
  final num? score;
  final num? maxScore;
  final List<Detail> details;

  factory RatingData.fromJson(Map<String, dynamic> json){
    return RatingData(
      averageScore: json["averageScore"],
      productCode: json["productCode"],
      totalReviews: json["totalReviews"],
      score: json["score"],
      maxScore: json["maxScore"],
      details: json["details"] == null ? [] : List<Detail>.from(json["details"]!.map((x) => Detail.fromJson(x))),
    );
  }

}

class Detail {
  Detail({
    required this.score,
    required this.count,
  });

  final num? score;
  final num? count;

  factory Detail.fromJson(Map<String, dynamic> json){
    return Detail(
      score: json["score"],
      count: json["count"],
    );
  }

}
