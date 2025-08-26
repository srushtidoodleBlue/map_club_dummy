class ReviewsDataModel {
  ReviewsDataModel({
    required this.success,
    required this.pagedata,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final Pagedata? pagedata;
  final List<ReviewsData> data;
  final String? timestamp;

  factory ReviewsDataModel.fromJson(Map<String, dynamic> json){
    return ReviewsDataModel(
      success: json["success"],
      pagedata: json["pagedata"] == null ? null : Pagedata.fromJson(json["pagedata"]),
      data: json["data"] == null ? [] : List<ReviewsData>.from(json["data"]!.map((x) => ReviewsData.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class ReviewsData {
  ReviewsData({
    required this.score,
    required this.opinion,
    required this.review,
    required this.date,
    required this.reviewer,
    required this.mobile,
    required this.helpfull,
    required this.unHelpful,
    required this.productCode,
    required this.skuCode,
    required this.skuName,
    required this.memberCode,
    required this.orderCode,
    required this.attributes,
  });

  final num? score;
  final String? opinion;
  final String? review;
  final String? date;
  final String? reviewer;
  final String? mobile;
  final num? helpfull;
  final num? unHelpful;
  final String? productCode;
  final String? skuCode;
  final String? skuName;
  final String? memberCode;
  final String? orderCode;
  final List<Attribute> attributes;

  factory ReviewsData.fromJson(Map<String, dynamic> json){
    return ReviewsData(
      score: json["score"],
      opinion: json["opinion"],
      review: json["review"],
      date: json["date"],
      reviewer: json["reviewer"],
      mobile: json["mobile"],
      helpfull: json["helpfull"],
      unHelpful: json["unHelpful"],
      productCode: json["productCode"],
      skuCode: json["skuCode"],
      skuName: json["skuName"],
      memberCode: json["memberCode"],
      orderCode: json["orderCode"],
      attributes: json["attributes"] == null ? [] : List<Attribute>.from(json["attributes"]!.map((x) => Attribute.fromJson(x))),
    );
  }

}

class Attribute {
  Attribute({
    required this.name,
    required this.value,
  });

  final String? name;
  final String? value;

  factory Attribute.fromJson(Map<String, dynamic> json){
    return Attribute(
      name: json["name"],
      value: json["value"],
    );
  }

}

class Pagedata {
  Pagedata({
    required this.totalCount,
    required this.currentPage,
    required this.pageCount,
    required this.pageSize,
  });

  final num? totalCount;
  final num? currentPage;
  final num? pageCount;
  final num? pageSize;

  factory Pagedata.fromJson(Map<String, dynamic> json){
    return Pagedata(
      totalCount: json["totalCount"],
      currentPage: json["currentPage"],
      pageCount: json["pageCount"],
      pageSize: json["pageSize"],
    );
  }

}
