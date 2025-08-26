class ProducCodeModel {
  ProducCodeModel({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final List<ProductCode> data;
  final String? timestamp;

  factory ProducCodeModel.fromJson(Map<String, dynamic> json){
    return ProducCodeModel(
      success: json["success"],
      data: json["data"] == null ? [] : List<ProductCode>.from(json["data"]!.map((x) => ProductCode.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class ProductCode {
  ProductCode({
    required this.orgCode,
    required this.code,
    required this.lang,
    required this.site,
    required this.pageName,
    required this.title,
    required this.pageUrl,
    required this.seoTitle,
    required this.seoKeyword,
    required this.seoDesc,
    required this.contents,
    required this.deviceType,
    required this.status,
  });

  final String? orgCode;
  final String? code;
  final String? lang;
  final Site? site;
  final String? pageName;
  final String? title;
  final String? pageUrl;
  final String? seoTitle;
  final String? seoKeyword;
  final String? seoDesc;
  final List<ContentElement> contents;
  final String? deviceType;
  final String? status;

  factory ProductCode.fromJson(Map<String, dynamic> json){
    return ProductCode(
      orgCode: json["orgCode"],
      code: json["code"],
      lang: json["lang"],
      site: json["site"] == null ? null : Site.fromJson(json["site"]),
      pageName: json["pageName"],
      title: json["title"],
      pageUrl: json["pageUrl"],
      seoTitle: json["seoTitle"],
      seoKeyword: json["seoKeyword"],
      seoDesc: json["seoDesc"],
      contents: json["contents"] == null ? [] : List<ContentElement>.from(json["contents"]!.map((x) => ContentElement.fromJson(x))),
      deviceType: json["deviceType"],
      status: json["status"],
    );
  }

}

class ContentElement {
  ContentElement({
    required this.columns,
    required this.style,
  });

  final List<Column> columns;
  final Style? style;

  factory ContentElement.fromJson(Map<String, dynamic> json){
    return ContentElement(
      columns: json["columns"] == null ? [] : List<Column>.from(json["columns"]!.map((x) => Column.fromJson(x))),
      style: json["style"] == null ? null : Style.fromJson(json["style"]),
    );
  }

}

class Column {
  Column({
    required this.style,
    required this.type,
    required this.content,
  });

  final Style? style;
  final String? type;
  final ColumnContent? content;

  factory Column.fromJson(Map<String, dynamic> json){
    return Column(
      style: json["style"] == null ? null : Style.fromJson(json["style"]),
      type: json["type"],
      content: json["content"] == null ? null : ColumnContent.fromJson(json["content"]),
    );
  }

}

class ColumnContent {
  ColumnContent({
    required this.text,
    required this.type,
    required this.columns,
    required this.conditions,
    required this.searchCriterias,
    required this.searchUrlParam,
  });

  final String? text;
  final String? type;
  final String? columns;
  final Conditions? conditions;
  final SearchCriterias? searchCriterias;
  final String? searchUrlParam;

  factory ColumnContent.fromJson(Map<String, dynamic> json){
    return ColumnContent(
      text: json["text"],
      type: json["type"],
      columns: json["columns"],
      conditions: json["conditions"] == null ? null : Conditions.fromJson(json["conditions"]),
      searchCriterias: json["searchCriterias"] == null ? null : SearchCriterias.fromJson(json["searchCriterias"]),
      searchUrlParam: json["searchUrlParam"],
    );
  }

}

class Conditions {
  Conditions({
    required this.brandLabels,
    required this.categoryLabels,
    required this.attributeLabels,
    required this.orgCode,
    required this.brands,
    required this.categories,
    required this.attrType,
    required this.attributes,
  });

  final List<dynamic> brandLabels;
  final List<String> categoryLabels;
  final List<dynamic> attributeLabels;
  final String? orgCode;
  final List<dynamic> brands;
  final List<List<String>> categories;
  final String? attrType;
  final List<dynamic> attributes;

  factory Conditions.fromJson(Map<String, dynamic> json){
    return Conditions(
      brandLabels: json["brandLabels"] == null ? [] : List<dynamic>.from(json["brandLabels"]!.map((x) => x)),
      categoryLabels: json["categoryLabels"] == null ? [] : List<String>.from(json["categoryLabels"]!.map((x) => x)),
      attributeLabels: json["attributeLabels"] == null ? [] : List<dynamic>.from(json["attributeLabels"]!.map((x) => x)),
      orgCode: json["orgCode"],
      brands: json["brands"] == null ? [] : List<dynamic>.from(json["brands"]!.map((x) => x)),
      categories: json["categories"] == null ? [] : List<List<String>>.from(json["categories"]!.map((x) => x == null ? [] : List<String>.from(x!.map((x) => x)))),
      attrType: json["attrType"],
      attributes: json["attributes"] == null ? [] : List<dynamic>.from(json["attributes"]!.map((x) => x)),
    );
  }

}

class SearchCriterias {
  SearchCriterias({
    required this.sc,
  });

  final List<String> sc;

  factory SearchCriterias.fromJson(Map<String, dynamic> json){
    return SearchCriterias(
      sc: json["sc"] == null ? [] : List<String>.from(json["sc"]!.map((x) => x)),
    );
  }

}

class Style {
  Style({required this.json});
  final Map<String,dynamic> json;

  factory Style.fromJson(Map<String, dynamic> json){
    return Style(
        json: json
    );
  }

}

class Site {
  Site({
    required this.code,
    required this.name,
    required this.url,
  });

  final String? code;
  final String? name;
  final String? url;

  factory Site.fromJson(Map<String, dynamic> json){
    return Site(
      code: json["code"],
      name: json["name"],
      url: json["url"],
    );
  }

}
