class ProductCategoryModel {
  ProductCategoryModel({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final List<CategoryData> data;
  final String? timestamp;

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json){
    return ProductCategoryModel(
      success: json["success"],
      data: json["data"] == null ? [] : List<CategoryData>.from(json["data"]!.map((x) => CategoryData.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class CategoryData {
  CategoryData({
    required this.code,
    required this.title,
    required this.name,
    required this.url,
    required this.image,
    required this.banners,
    required this.hideStatus,
    required this.createTime,
    required this.children,
  });

  final String? code;
  final String? title;
  final String? name;
  final String? url;
  final String? image;
  final List<Banner> banners;
  final int? hideStatus;
  final int? createTime;
  final List<CategoryData> children;

  factory CategoryData.fromJson(Map<String, dynamic> json){
    return CategoryData(
      code: json["code"],
      title: json["title"],
      name: json["name"],
      url: json["url"],
      image: json["image"],
      banners: json["banners"] == null ? [] : List<Banner>.from(json["banners"]!.map((x) => Banner.fromJson(x))),
      hideStatus: json["hideStatus"],
      createTime: json["createTime"],
      children: json["children"] == null ? [] : List<CategoryData>.from(json["children"]!.map((x) => CategoryData.fromJson(x))),
    );
  }

}

class Banner {
  Banner({
    required this.image,
    required this.url,
  });

  final String? image;
  final String? url;

  factory Banner.fromJson(Map<String, dynamic> json){
    return Banner(
      image: json["image"],
      url: json["url"],
    );
  }

}
