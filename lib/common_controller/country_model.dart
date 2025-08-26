class CountryDataModel {
  bool? success;
  List<CountryData>? data;
  String? timestamp;

  CountryDataModel({this.success, this.data, this.timestamp});

  CountryDataModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <CountryData>[];
      json['data'].forEach((v) {
        data!.add(new CountryData.fromJson(v));
      });
    }
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['timestamp'] = this.timestamp;
    return data;
  }
}

class CountryData {
  String? countryCode;
  String? countryName;
  String? countryFlag;
  String? countryPrefix;
  int? min;
  int? max;

  CountryData(
      {this.countryCode,
        this.countryName,
        this.countryFlag,
        this.countryPrefix,
        this.min,
        this.max});

  CountryData.fromJson(Map<String, dynamic> json) {
    countryCode = json['countryCode'];
    countryName = json['countryName'];
    countryFlag = json['countryFlag'];
    countryPrefix = json['countryPrefix'];
    min = json['min'];
    max = json['max'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['countryCode'] = this.countryCode;
    data['countryName'] = this.countryName;
    data['countryFlag'] = this.countryFlag;
    data['countryPrefix'] = this.countryPrefix;
    data['min'] = this.min;
    data['max'] = this.max;
    return data;
  }
}
