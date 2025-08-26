class RecommendedProductModel {
  RecommendedProductModel({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final List<RecommedndedData> data;
  final String? timestamp;

  factory RecommendedProductModel.fromJson(Map<String, dynamic> json){
    return RecommendedProductModel(
      success: json["success"],
      data: json["data"] == null ? [] : List<RecommedndedData>.from(json["data"]!.map((x) => RecommedndedData.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class RecommedndedData {
  RecommedndedData({
    required this.code,
    required this.brand,
    required this.name,
    required this.image,
    required this.category,
    required this.color,
    required this.price,
    required this.ribbonImage,
    required this.ribbonPosition,
    required this.priceLabel,
    required this.salePrice,
    required this.salePriceLabel,
    required this.pageUrl,
    required this.discountLabel,
  });

  final String? code;
  final String? brand;
  final String? name;
  final String? image;
  final String? category;
  final String? color;
  final int? price;
  final String? priceLabel;
  final String? ribbonImage;
  final String? ribbonPosition;
  final int? salePrice;
  final String? salePriceLabel;
  final String? pageUrl;
  final String? discountLabel;

  factory RecommedndedData.fromJson(Map<String, dynamic> json){
    return RecommedndedData(
      code: json["code"],
      brand: json["brand"],
      name: json["name"],
      image: json["image"],
      category: json["category"],
      color: json["color"],
      price: json["price"],
      priceLabel: json["priceLabel"],
      salePrice: json["salePrice"],
      salePriceLabel: json["salePriceLabel"],
      ribbonImage: json["ribbonImage"],
      ribbonPosition: json["ribbonPosition"],
      pageUrl: json["pageUrl"],
      discountLabel: json["discountLabel"],
    );
  }

}
