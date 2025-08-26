class ContentPageCatModel {
  ContentPageCatModel({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final List<ContentPageData> data;
  final String? timestamp;

  factory ContentPageCatModel.fromJson(Map<String, dynamic> json){
    return ContentPageCatModel(
      success: json["success"],
      data: json["data"] == null ? [] : List<ContentPageData>.from(json["data"]!.map((x) => ContentPageData.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class ContentPageData {
  ContentPageData({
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

  factory ContentPageData.fromJson(Map<String, dynamic> json){
    return ContentPageData(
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
    required this.url,
    required this.altText,
    required this.description,
    required this.text,
    required this.link,
  });

  final String? url;
  final String? altText;
  final String? description;
  final String? text;
  final String? link;

  factory ColumnContent.fromJson(Map<String, dynamic> json){
    return ColumnContent(
      url: json["url"],
      altText: json["altText"],
      description: json["description"],
      text: json["text"],
      link: json["link"],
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

  factory Style.fromJson(Map<String, dynamic> json){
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

  factory Site.fromJson(Map<String, dynamic> json){
    return Site(
      code: json["code"],
      name: json["name"],
      url: json["url"],
    );
  }

}
