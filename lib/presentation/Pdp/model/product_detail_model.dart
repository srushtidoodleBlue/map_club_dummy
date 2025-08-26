class ProductDetailModel {
  ProductDetailModel({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final List<ProductDetailData> data;
  final String? timestamp;

  factory ProductDetailModel.fromJson(Map<String, dynamic> json){
    return ProductDetailModel(
      success: json["success"],
      data: json["data"] == null ? [] : List<ProductDetailData>.from(json["data"]!.map((x) => ProductDetailData.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class ProductDetailData {
  ProductDetailData({
    required this.id,
    required this.code,
    required this.codeLabel,
    required this.number,
    required this.extCode,
    required this.name,
    required this.productType,
    required this.shopCode,
    required this.shopName,
    required this.brandCode,
    required this.brandName,
    required this.category,
    required this.categoryPath,
    required this.categories,
    required this.price,
    required this.priceLabel,
    required this.salePrice,
    required this.salePriceLabel,
    required this.inventory,
    required this.images,
    required this.mobileImages,
    required this.attributes,
    required this.skuCodes,
    required this.skus,
    required this.description,
    required this.pageUrl,
    required this.orgCode,
    required this.attributes2,
    required this.details,
    required this.currentTimestamp,
    required this.favorite,
    required this.installmentAvailable,
    required this.buyNow,
    required this.preOrder,
    required this.appsOnly,
    required this.productTradeIn,
    required this.ribbonImage,
    required this.ribbonPosition,
  });

  final String? id;
  final String? code;
  final String? codeLabel;
  final String? number;
  final String? extCode;
  final String? name;
  final String? productType;
  final String? shopCode;
  final String? shopName;
  final String? brandCode;
  final String? brandName;
  final String? category;
  final String? categoryPath;
  final String? ribbonImage;
  final String? ribbonPosition;
  final List<Category> categories;
  final int? price;
  final String? priceLabel;
  final int? salePrice;
  final String? salePriceLabel;
  final int? inventory;
  final List<String> images;
  final List<String> mobileImages;
  final List<ProductDetailDataAttribute> attributes;
  final List<String> skuCodes;
  final List<Skus> skus;
  final String? description;
  final String? pageUrl;
  final String? orgCode;
  final List<Attributes2> attributes2;
  final List<Detail> details;
  final int? currentTimestamp;
   bool? favorite;
  final bool? installmentAvailable;
  final bool? buyNow;
  final bool? preOrder;
  final bool? appsOnly;
  final bool? productTradeIn;

  factory ProductDetailData.fromJson(Map<String, dynamic> json){
    return ProductDetailData(
      id: json["id"],
      code: json["code"],
      codeLabel: json["codeLabel"],
      number: json["number"],
      extCode: json["extCode"],
      ribbonImage: json["ribbonImage"],
      ribbonPosition: json["ribbonPosition"],
      name: json["name"],
      productType: json["productType"],
      shopCode: json["shopCode"],
      shopName: json["shopName"],
      brandCode: json["brandCode"],
      brandName: json["brandName"],
      category: json["category"],
      categoryPath: json["categoryPath"],
      categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
      price: json["price"],
      priceLabel: json["priceLabel"],
      salePrice: json["salePrice"],
      salePriceLabel: json["salePriceLabel"],
      inventory: json["inventory"],
      images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
      mobileImages: json["mobileImages"] == null ? [] : List<String>.from(json["mobileImages"]!.map((x) => x)),
      attributes: json["attributes"] == null ? [] : List<ProductDetailDataAttribute>.from(json["attributes"]!.map((x) => ProductDetailDataAttribute.fromJson(x))),
      skuCodes: json["skuCodes"] == null ? [] : List<String>.from(json["skuCodes"]!.map((x) => x)),
      skus: json["skus"] == null ? [] : List<Skus>.from(json["skus"]!.map((x) => Skus.fromJson(x))),
      description: json["description"],
      pageUrl: json["pageUrl"],
      orgCode: json["orgCode"],
      attributes2: json["attributes2"] == null ? [] : List<Attributes2>.from(json["attributes2"]!.map((x) => Attributes2.fromJson(x))),
      details: json["details"] == null ? [] : List<Detail>.from(json["details"]!.map((x) => Detail.fromJson(x))),
      currentTimestamp: json["currentTimestamp"],
      favorite: json["favorite"],
      installmentAvailable: json["installmentAvailable"],
      buyNow: json["buyNow"],
      preOrder: json["preOrder"],
      appsOnly: json["appsOnly"],
      productTradeIn: json["productTradeIn"],
    );
  }

}

class ProductDetailDataAttribute {
  ProductDetailDataAttribute({
    required this.code,
    required this.name,
    required this.values,
  });

  final String? code;
  final String? name;
  final List<String> values;

  factory ProductDetailDataAttribute.fromJson(Map<String, dynamic> json){
    return ProductDetailDataAttribute(
      code: json["code"],
      name: json["name"],
      values: json["values"] == null ? [] : List<String>.from(json["values"]!.map((x) => x)),
    );
  }

}

class Attributes2 {
  Attributes2({
    required this.code,
    required this.name,
    required this.values,
  });

  final String? code;
  final String? name;
  final List<dynamic> values;

  factory Attributes2.fromJson(Map<String, dynamic> json){
    return Attributes2(
      code: json["code"],
      name: json["name"],
      values: json["values"] == null ? [] : List<dynamic>.from(json["values"]!.map((x) => x)),
    );
  }

}

class ValueClass {
  ValueClass({
    required this.code,
    required this.name,
    required this.hex,
  });

  final String? code;
  final String? name;
  final String? hex;

  factory ValueClass.fromJson(Map<String, dynamic> json){
    return ValueClass(
      code: json["code"],
      name: json["name"],
      hex: json["hex"],
    );
  }

}

class Category {
  Category({
    required this.code,
    required this.name,
    required this.urlPath,
  });

  final String? code;
  final String? name;
  final String? urlPath;

  factory Category.fromJson(Map<String, dynamic> json){
    return Category(
      code: json["code"],
      name: json["name"],
      urlPath: json["urlPath"],
    );
  }

}

class Detail {
  Detail({
    required this.title,
    required this.description,
  });

  final String? title;
  final String? description;

  factory Detail.fromJson(Map<String, dynamic> json){
    return Detail(
      title: json["title"],
      description: json["description"],
    );
  }

}

class Skus {
  Skus({
    required this.code,
    required this.number,
    required this.extCode,
    required this.name,
    required this.price,
    required this.priceLabel,
    required this.salePrice,
    required this.salePriceLabel,
    required this.inventory,
    required this.minBuyQty,
    required this.images,
    required this.mobileImages,
    required this.attributes,
    required this.pageUrl,
    required this.sellable,
    required this.giveawayProduct,
    required this.freshProduct,
    required this.regularProduct,
  });

  final String? code;
  final String? number;
  final String? extCode;
  final String? name;
  final int? price;
  final String? priceLabel;
  final int? salePrice;
  final String? salePriceLabel;
  final int? inventory;
  final int? minBuyQty;
  final List<String> images;
  final List<String> mobileImages;
  final List<SkusAttribute> attributes;
  final String? pageUrl;
  final bool? sellable;
  final bool? giveawayProduct;
  final bool? freshProduct;
  final bool? regularProduct;

  factory Skus.fromJson(Map<String, dynamic> json){
    return Skus(
      code: json["code"],
      number: json["number"],
      extCode: json["extCode"],
      name: json["name"],
      price: json["price"],
      priceLabel: json["priceLabel"],
      salePrice: json["salePrice"],
      salePriceLabel: json["salePriceLabel"],
      inventory: json["inventory"],
      minBuyQty: json["minBuyQty"],
      images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
      mobileImages: json["mobileImages"] == null ? [] : List<String>.from(json["mobileImages"]!.map((x) => x)),
      attributes: json["attributes"] == null ? [] : List<SkusAttribute>.from(json["attributes"]!.map((x) => SkusAttribute.fromJson(x))),
      pageUrl: json["pageUrl"],
      sellable: json["sellable"],
      giveawayProduct: json["giveawayProduct"],
      freshProduct: json["freshProduct"],
      regularProduct: json["regularProduct"],
    );
  }

}

class SkusAttribute {
  SkusAttribute({
    required this.code,
    required this.name,
    required this.value,
  });

  final String? code;
  final String? name;
  final String? value;

  factory SkusAttribute.fromJson(Map<String, dynamic> json){
    return SkusAttribute(
      code: json["code"],
      name: json["name"],
      value: json["value"],
    );
  }

}
