class WishListDataModel {
  WishListDataModel({
    required this.success,
    required this.pagedata,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final Pagedata? pagedata;
  final List<WishListData> data;
  final String? timestamp;

  factory WishListDataModel.fromJson(Map<String, dynamic> json){
    return WishListDataModel(
      success: json["success"],
      pagedata: json["pagedata"] == null ? null : Pagedata.fromJson(json["pagedata"]),
      data: json["data"] == null ? [] : List<WishListData>.from(json["data"]!.map((x) => WishListData.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class WishListData {
  WishListData({
    required this.memberCode,
    required this.productCodeList,
    required this.products,
  });

  final String? memberCode;
  final List<String> productCodeList;
  final List<Product> products;

  factory WishListData.fromJson(Map<String, dynamic> json){
    return WishListData(
      memberCode: json["memberCode"],
      productCodeList: json["productCodeList"] == null ? [] : List<String>.from(json["productCodeList"]!.map((x) => x)),
      products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
    );
  }

}

class Product {
  Product({
    required this.code,
    required this.number,
    required this.extCode,
    required this.name,
    required this.shopCode,
    required this.brandCode,
    required this.brandName,
    required this.category,
    required this.categoryPath,
    required this.price,
    required this.priceLabel,
    required this.salePrice,
    required this.salePriceLabel,
    required this.images,
    required this.productImageSrc,
    required this.attributes,
    required this.skus,
    required this.description,
    required this.categories,
    required this.pageUrl,
    required this.ribbonImage,
    required this.ribbonPosition,
  });

  final String? code;
  final String? number;
  final String? extCode;
  final String? name;
  final String? shopCode;
  final String? brandCode;
  final String? brandName;
  final String? category;
  final String? categoryPath;
  final num? price;
  final String? priceLabel;
  final num? salePrice;
  final String? salePriceLabel;
  final List<String> images;
  final List<String> productImageSrc;
  final List<ProductAttribute> attributes;
  final List<Skus> skus;
  final String? description;
  final List<Category> categories;
  final String? pageUrl;
  final dynamic ribbonImage;
  final dynamic ribbonPosition;

  factory Product.fromJson(Map<String, dynamic> json){
    return Product(
      code: json["code"],
      number: json["number"],
      extCode: json["extCode"],
      name: json["name"],
      shopCode: json["shopCode"],
      brandCode: json["brandCode"],
      brandName: json["brandName"],
      category: json["category"],
      categoryPath: json["categoryPath"],
      price: json["price"],
      priceLabel: json["priceLabel"],
      salePrice: json["salePrice"],
      salePriceLabel: json["salePriceLabel"],
      images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
      productImageSrc: json["productImageSrc"] == null ? [] : List<String>.from(json["productImageSrc"]!.map((x) => x)),
      attributes: json["attributes"] == null ? [] : List<ProductAttribute>.from(json["attributes"]!.map((x) => ProductAttribute.fromJson(x))),
      skus: json["skus"] == null ? [] : List<Skus>.from(json["skus"]!.map((x) => Skus.fromJson(x))),
      description: json["description"],
      categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
      pageUrl: json["pageUrl"],
      ribbonImage: json["ribbonImage"],
      ribbonPosition: json["ribbonPosition"],
    );
  }

}

class ProductAttribute {
  ProductAttribute({
    required this.name,
    required this.values,
  });

  final String? name;
  final List<String> values;

  factory ProductAttribute.fromJson(Map<String, dynamic> json){
    return ProductAttribute(
      name: json["name"],
      values: json["values"] == null ? [] : List<String>.from(json["values"]!.map((x) => x)),
    );
  }

}

class Category {
  Category({
    required this.code,
    required this.name,
  });

  final String? code;
  final String? name;

  factory Category.fromJson(Map<String, dynamic> json){
    return Category(
      code: json["code"],
      name: json["name"],
    );
  }

}

class Skus {
  Skus({
    required this.code,
    required this.number,
    required this.extCode,
    required this.name,
    required this.inventory,
    required this.storeCode,
    required this.price,
    required this.salePrice,
    required this.images,
    required this.attributes,
    required this.pageUrl,
  });

  final String? code;
  final String? number;
  final String? extCode;
  final String? name;
  final num? inventory;
  final String? storeCode;
  final num? price;
  final num? salePrice;
  final List<String> images;
  final List<SkusAttribute> attributes;
  final String? pageUrl;

  factory Skus.fromJson(Map<String, dynamic> json){
    return Skus(
      code: json["code"],
      number: json["number"],
      extCode: json["extCode"],
      name: json["name"],
      inventory: json["inventory"],
      storeCode: json["storeCode"],
      price: json["price"],
      salePrice: json["salePrice"],
      images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
      attributes: json["attributes"] == null ? [] : List<SkusAttribute>.from(json["attributes"]!.map((x) => SkusAttribute.fromJson(x))),
      pageUrl: json["pageUrl"],
    );
  }

}

class SkusAttribute {
  SkusAttribute({
    required this.name,
    required this.value,
  });

  final String? name;
  final String? value;

  factory SkusAttribute.fromJson(Map<String, dynamic> json){
    return SkusAttribute(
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
