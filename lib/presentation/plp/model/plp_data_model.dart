class PlpDataModel {
  PlpDataModel({
    required this.success,
    required this.pagedata,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final Pagedata? pagedata;
  final List<PlpDataModelDatum> data;
  final String? timestamp;

  factory PlpDataModel.fromJson(Map<String, dynamic> json){
    return PlpDataModel(
      success: json["success"],
      pagedata: json["pagedata"] == null ? null : Pagedata.fromJson(json["pagedata"]),
      data: json["data"] == null ? [] : List<PlpDataModelDatum>.from(json["data"]!.map((x) => PlpDataModelDatum.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class PlpDataModelDatum {
  PlpDataModelDatum({
    required this.categoryBreadcrumb,
    required this.categories,
    required this.filters,
    required this.products,
    required this.sort,
    required this.searchChannel,
    required this.unbxdUserId,
    required this.unbxdRequestId,
    required this.facets,
  });

  final List<dynamic> categoryBreadcrumb;
  final List<ChildElement> categories;
  final List<Filter> filters;
  final List<Product> products;
  final List<Sort> sort;
  final String? searchChannel;
  final dynamic unbxdUserId;
  final dynamic unbxdRequestId;
  final dynamic facets;

  factory PlpDataModelDatum.fromJson(Map<String, dynamic> json){
    return PlpDataModelDatum(
      categoryBreadcrumb: json["categoryBreadcrumb"] == null ? [] : List<dynamic>.from(json["categoryBreadcrumb"]!.map((x) => x)),
      categories: json["categories"] == null ? [] : List<ChildElement>.from(json["categories"]!.map((x) => ChildElement.fromJson(x))),
      filters: json["filters"] == null ? [] : List<Filter>.from(json["filters"]!.map((x) => Filter.fromJson(x))),
      products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
      sort: json["sort"] == null ? [] : List<Sort>.from(json["sort"]!.map((x) => Sort.fromJson(x))),
      searchChannel: json["searchChannel"],
      unbxdUserId: json["unbxdUserId"],
      unbxdRequestId: json["unbxdRequestId"],
      facets: json["facets"],
    );
  }

}

class ChildElement {
  ChildElement({
    required this.type,
    required this.level,
    required this.categoryCode,
    required this.categoryName,
    required this.categoryPath,
    required this.haveChildren,
    required this.categoryParentCode,
    required this.children,
  });

  final String? type;
  final dynamic level;
  final String? categoryCode;
  final String? categoryName;
  final String? categoryPath;
  final bool? haveChildren;
  final String? categoryParentCode;
  final List<ChildElement> children;

  factory ChildElement.fromJson(Map<String, dynamic> json){
    return ChildElement(
      type: json["type"],
      level: json["level"],
      categoryCode: json["categoryCode"],
      categoryName: json["categoryName"],
      categoryPath: json["categoryPath"],
      haveChildren: json["haveChildren"],
      categoryParentCode: json["categoryParentCode"],
      children: json["children"] == null ? [] : List<ChildElement>.from(json["children"]!.map((x) => ChildElement.fromJson(x))),
    );
  }

}

class Filter {
  Filter({
    required this.type,
    required this.title,
    required this.visible,
    required this.data,
    required this.dataAlphabet,
  });

  final String? type;
  final String? title;
  final bool? visible;
  final List<FilterDatum> data;
  final List<DataAlphabet> dataAlphabet;

  factory Filter.fromJson(Map<String, dynamic> json){
    return Filter(
      type: json["type"],
      title: json["title"],
      visible: json["visible"],
      data: json["data"] == null ? [] : List<FilterDatum>.from(json["data"]!.map((x) => FilterDatum.fromJson(x))),
      dataAlphabet: json["dataAlphabet"] == null ? [] : List<DataAlphabet>.from(json["dataAlphabet"]!.map((x) => DataAlphabet.fromJson(x))),
    );
  }

}

class FilterDatum {
  FilterDatum({
    required this.name,
    required this.code,
    required this.colorHex,
    required this.colorImage,
    required this.price,
  });

  final String? name;
  final String? code;
  final String? colorHex;
  final String? colorImage;
  final num? price;

  factory FilterDatum.fromJson(Map<String, dynamic> json){
    return FilterDatum(
      name: json["name"],
      code: json["code"],
      colorHex: json["colorHex"],
      colorImage: json["colorImage"],
      price: json["price"],
    );
  }

}

class DataAlphabet {
  DataAlphabet({
    required this.name,
    required this.code,
    required this.childrens,
  });

  final String? name;
  final String? code;
  final List<Children> childrens;

  factory DataAlphabet.fromJson(Map<String, dynamic> json){
    return DataAlphabet(
      name: json["name"],
      code: json["code"],
      childrens: json["childrens"] == null ? [] : List<Children>.from(json["childrens"]!.map((x) => Children.fromJson(x))),
    );
  }

}

class Children {
  Children({
    required this.name,
    required this.code,
  });

  final String? name;
  final String? code;

  factory Children.fromJson(Map<String, dynamic> json){
    return Children(
      name: json["name"],
      code: json["code"],
    );
  }

}

class Product {
  Product({
    required this.productName,
    required this.productCode,
    required this.selectedColor, // ✅ corrected
    required this.productNo,
    required this.orgCode,
    required this.extCode,
    required this.salePriceLabel,
    required this.brandCode,
    required this.brandName,
    required this.salePrice,
    required this.activityPrice,
    required this.categories,
    required this.images,
    required this.mobileImages,
    required this.colors,
    required this.skus,
    required this.favorite,
    required this.shopName,
    required this.pageUrl,
    required this.sellable,
    required this.available,
    required this.outOfStock,
    required this.attributes,
    required this.skuCodeList,
    required this.code,
    required this.name,
    required this.listPriceLabel,
    required this.listPrice,
    required this.barcode,
    required this.discountLabel,
    required this.price,
    required this.ribbonImage,
    required this.ribbonPosition,
    required this.nettPrice,
    required this.nettPriceLabel,
    required this.finalPercentOff,
  });

  final String? productName;
  final String? productCode;
  final String? productNo;
  final String? orgCode;
  final String? extCode;
  final String? salePriceLabel;
  final String? brandCode;
  final String? brandName;
  final num? salePrice;
   int? selectedColor; // ✅ correct spelling
  final num? activityPrice;
  final List<ProductCategory> categories;
  final List<String> images;
  final List<String> mobileImages;
  final List<ColorData> colors;
  final List<dynamic> skus;
   bool? favorite;
  final String? shopName;
  final String? pageUrl;
  final bool? sellable;
  final bool? available;
  final bool? outOfStock;
  final List<dynamic> attributes;
  final List<String> skuCodeList;
  final String? code;
  final String? name;
  final String? listPriceLabel;
  final num? listPrice;
  final String? barcode;
  final String? discountLabel;
  final num? price;
  final String? ribbonImage;
  final String? ribbonPosition;
  final num? nettPrice;
  final String? nettPriceLabel;
  final String? finalPercentOff;

  factory Product.fromJson(Map<String, dynamic> json){
    return Product(
      productName: json["productName"],
      productCode: json["productCode"],
      productNo: json["productNo"],
      orgCode: json["orgCode"],
      extCode: json["extCode"],
      selectedColor: 0, // ✅ fixed spelling
      salePriceLabel: json["salePriceLabel"],
      brandCode: json["brandCode"],
      brandName: json["brandName"],
      salePrice: json["salePrice"],
      activityPrice: json["activityPrice"],
      categories: json["categories"] == null ? [] : List<ProductCategory>.from(json["categories"]!.map((x) => ProductCategory.fromJson(x))),
      images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
      mobileImages: json["mobileImages"] == null ? [] : List<String>.from(json["mobileImages"]!.map((x) => x)),
      colors: json["colors"] == null ? [] : List<ColorData>.from(json["colors"]!.map((x) => ColorData.fromJson(x))),
      skus: json["skus"] == null ? [] : List<dynamic>.from(json["skus"]!.map((x) => x)),
      favorite: json["favorite"],
      shopName: json["shopName"],
      pageUrl: json["pageUrl"],
      sellable: json["sellable"],
      available: json["available"],
      outOfStock: json["outOfStock"],
      attributes: json["attributes"] == null ? [] : List<dynamic>.from(json["attributes"]!.map((x) => x)),
      skuCodeList: json["skuCodeList"] == null ? [] : List<String>.from(json["skuCodeList"]!.map((x) => x)),
      code: json["code"],
      name: json["name"],
      listPriceLabel: json["listPriceLabel"],
      listPrice: json["listPrice"],
      barcode: json["barcode"],
      discountLabel: json["discountLabel"],
      price: json["price"],
      ribbonImage: json["ribbonImage"],
      ribbonPosition: json["ribbonPosition"],
      nettPrice: json["nettPrice"],
      nettPriceLabel: json["nettPriceLabel"],
      finalPercentOff: json["finalPercentOff"],
    );
  }
}

class ProductCategory {
  ProductCategory({
    required this.code,
    required this.name,
    required this.parentCode,
    required this.path,
  });

  final String? code;
  final String? name;
  final String? parentCode;
  final String? path;

  factory ProductCategory.fromJson(Map<String, dynamic> json){
    return ProductCategory(
      code: json["code"],
      name: json["name"],
      parentCode: json["parentCode"],
      path: json["path"],
    );
  }

}

class ColorData {
  ColorData({
    required this.colorName,
    required this.colorCode,
    required this.colorHex,
    required this.skuCode,
    required this.salePrice,
    required this.salePriceLabel,
    required this.outOfStock,
    required this.images,
    required this.mobileImages,
    required this.pageUrl,
    required this.listPrice,
    required this.listPriceLabel,
    required this.discountLabel,
    required this.nettPrice,
    required this.nettPriceLabel,
    required this.finalPercentOff,
  });

  final String? colorName;
  final String? colorCode;
  final String? colorHex;
  final String? skuCode;
  final num? salePrice;
  final String? salePriceLabel;
  final bool? outOfStock;
  final List<String> images;
  final List<String> mobileImages;
  final String? pageUrl;
  final num? listPrice;
  final String? listPriceLabel;
  final String? discountLabel;
  final num? nettPrice;
  final String? nettPriceLabel;
  final String? finalPercentOff;

  factory ColorData.fromJson(Map<String, dynamic> json){
    return ColorData(
      colorName: json["colorName"],
      colorCode: json["colorCode"],
      colorHex: json["colorHex"],
      skuCode: json["skuCode"],
      salePrice: json["salePrice"],
      salePriceLabel: json["salePriceLabel"],
      outOfStock: json["outOfStock"],
      images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
      mobileImages: json["mobileImages"] == null ? [] : List<String>.from(json["mobileImages"]!.map((x) => x)),
      pageUrl: json["pageUrl"],
      listPrice: json["listPrice"],
      listPriceLabel: json["listPriceLabel"],
      discountLabel: json["discountLabel"],
      nettPrice: json["nettPrice"],
      nettPriceLabel: json["nettPriceLabel"],
      finalPercentOff: json["finalPercentOff"],
    );
  }

}

class Sort {
  Sort({
    required this.title,
    required this.code,
  });

  final String? title;
  final String? code;

  factory Sort.fromJson(Map<String, dynamic> json){
    return Sort(
      title: json["title"],
      code: json["code"],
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
