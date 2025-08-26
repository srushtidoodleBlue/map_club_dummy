import 'dart:convert';

class HomeContentModel {
  HomeContentModel({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final List<HomeContentData> data;
  final String? timestamp;

  factory HomeContentModel.fromJson(Map<String, dynamic> json) {
    return HomeContentModel(
      success: json["success"],
      data: json["data"] == null
          ? []
          : List<HomeContentData>.from(
          json["data"].whereType<Map<String, dynamic>>().map(
                (x) => HomeContentData.fromJson(x),
          )),
      timestamp: json["timestamp"],
    );
  }
}

class HomeContentData {
  HomeContentData({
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

  factory HomeContentData.fromJson(Map<String, dynamic> json) {
    return HomeContentData(
      orgCode: json["orgCode"],
      code: json["code"],
      lang: json["lang"],
      site: json["site"] is Map<String, dynamic> ? Site.fromJson(json["site"]) : null,
      pageName: json["pageName"],
      title: json["title"],
      pageUrl: json["pageUrl"],
      seoTitle: json["seoTitle"],
      seoKeyword: json["seoKeyword"],
      seoDesc: json["seoDesc"],
      contents: json["contents"] is List
          ? List<ContentElement>.from(json["contents"]
          .whereType<Map<String, dynamic>>()
          .map((x) => ContentElement.fromJson(x)))
          : [],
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

  factory ContentElement.fromJson(Map<String, dynamic> json) {
    return ContentElement(
      columns: json["columns"] is List
          ? List<Column>.from(json["columns"]
          .whereType<Map<String, dynamic>>()
          .map((x) => Column.fromJson(x)))
          : [],
      style: json["style"] is Map<String, dynamic> ? Style.fromJson(json["style"]) : null,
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

  factory Column.fromJson(Map<String, dynamic> json) {
    return Column(
      style: json["style"] is Map<String, dynamic> ? Style.fromJson(json["style"]) : null,
      type: json["type"],
      content: json["content"] is Map<String, dynamic>
          ? ColumnContent.fromJson(json["content"])
          : null,
    );
  }
}

class ColumnContent {
  ColumnContent({
    required this.list,
    required this.timer,
    required this.bottomButton,
    required this.twoSidesButton,
    required this.autoPlay,
    required this.qty,
    required this.text,
    required this.code,
    required this.type,
    required this.url,
    required this.link,
    required this.deals,
    required this.brands,
  });

  final List<ListElement> list;
  final String? timer;
  final bool? bottomButton;
  final bool? twoSidesButton;
  final bool? autoPlay;
  final int? qty;
  final String? text;
  final String? code;
  final String? type;
  final String? url;
  final String? link;
  final Deals? deals;
  final List<dynamic> brands;

  factory ColumnContent.fromJson(Map<String, dynamic> json) {
    return ColumnContent(
      list: json["list"] is List
          ? List<ListElement>.from(json["list"]
          .whereType<Map<String, dynamic>>()
          .map((x) => ListElement.fromJson(x)))
          : [],
      timer: json["timer"],
      bottomButton: json["bottomButton"],
      twoSidesButton: json["twoSidesButton"],
      autoPlay: json["autoPlay"],
      qty: json["Qty"],
      text: json["text"],
      code: json["code"],
      type: json["type"],
      url: json["url"],
      link: json["link"],
      deals: json["deals"] is Map<String, dynamic> ? Deals.fromJson(json["deals"]) : null,
      brands: json["brands"] is List ? List<dynamic>.from(json["brands"]) : [],
    );
  }
}

class Deals {
  Deals({
    required this.tabs,
    required this.groups,
  });

  final List<Tab> tabs;
  final List<Group> groups;

  factory Deals.fromJson(Map<String, dynamic> json) {
    return Deals(
      tabs: json["tabs"] is List
          ? List<Tab>.from(json["tabs"]
          .whereType<Map<String, dynamic>>()
          .map((x) => Tab.fromJson(x)))
          : [],
      groups: json["groups"] is List
          ? List<Group>.from(json["groups"]
          .whereType<Map<String, dynamic>>()
          .map((x) => Group.fromJson(x)))
          : [],
    );
  }
}

class Group {
  Group({
    required this.code,
    required this.label,
    required this.promotions,
  });

  final String? code;
  final String? label;
  final List<Promotion> promotions;

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      code: json["code"],
      label: json["label"],
      promotions: json["promotions"] is List
          ? List<Promotion>.from(json["promotions"]
          .whereType<Map<String, dynamic>>()
          .map((x) => Promotion.fromJson(x)))
          : [],
    );
  }
}

class Promotion {
  Promotion({
    required this.code,
    required this.image,
    required this.caption,
    required this.url,
    required this.group,
  });

  final String? code;
  final String? image;
  final String? caption;
  final String? url;
  final String? group;

  factory Promotion.fromJson(Map<String, dynamic> json) {
    return Promotion(
      code: json["code"],
      image: json["image"],
      caption: json["caption"],
      url: json["url"],
      group: json["group"],
    );
  }
}

class Tab {
  Tab({
    required this.code,
    required this.label,
  });

  final String? code;
  final String? label;

  factory Tab.fromJson(Map<String, dynamic> json) {
    return Tab(
      code: json["code"],
      label: json["label"],
    );
  }
}

class ListElement {
  ListElement({
    required this.url,
    required this.link,
    required this.sorting,
    required this.slideType,
    required this.captionPosition,
  });

  final String? url;
  final String? link;
  final String? sorting;
  final String? slideType;
  final String? captionPosition;

  factory ListElement.fromJson(Map<String, dynamic> json) {
    return ListElement(
      url: json["url"],
      link: json["link"],
      sorting: json["sorting"],
      slideType: json["slideType"],
      captionPosition: json["captionPosition"],
    );
  }
}

class Style {
  Style({
    required this.name,
    required this.width,
    required this.height,
    required this.marginLeft,
    required this.marginTop,
    required this.marginRight,
    required this.marginBottom,
    required this.justifyContent,
    required this.alignItems,
    required this.backgroundColor,
    required this.backgroundImage,
  });

  final String? name;
  final String? width;
  final String? height;
  final String? marginLeft;
  final String? marginTop;
  final String? marginRight;
  final String? marginBottom;
  final String? justifyContent;
  final String? alignItems;
  final String? backgroundColor;
  final String? backgroundImage;

  factory Style.fromJson(Map<String, dynamic> json) {
    return Style(
      name: json["name"],
      width: json["width"],
      height: json["height"],
      marginLeft: json["marginLeft"],
      marginTop: json["marginTop"],
      marginRight: json["marginRight"],
      marginBottom: json["marginBottom"],
      justifyContent: json["justifyContent"],
      alignItems: json["alignItems"],
      backgroundColor: json["backgroundColor"],
      backgroundImage: json["backgroundImage"],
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

  factory Site.fromJson(Map<String, dynamic> json) {
    return Site(
      code: json["code"],
      name: json["name"],
      url: json["url"],
    );
  }
}