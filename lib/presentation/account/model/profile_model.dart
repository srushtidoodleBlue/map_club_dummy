class ProfileDataModel {
  ProfileDataModel({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  final bool? success;
  final List<Datum> data;
  final String? timestamp;

  factory ProfileDataModel.fromJson(Map<String, dynamic> json){
    return ProfileDataModel(
      success: json["success"],
      data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      timestamp: json["timestamp"],
    );
  }

}

class Datum {
  Datum({
    required this.memberCode,
    required this.account,
    required this.email,
    required this.emailVerified,
    required this.mobile,
    required this.mobileEncrypt,
    required this.mobileVerified,
    required this.nimbusProfile,
    required this.nimbusBalance,
    required this.firstName,
    required this.lastName,
    required this.initialName,
    required this.gender,
    required this.birthDate,
    required this.registerDate,
    required this.address,
    required this.loginBy,
    required this.channel,
    required this.status,
    required this.havePin,
    required this.pinDisabled,
    required this.userPreference,
    required this.referralCode,
    required this.referrerCode,
    required this.referrerName,
    required this.enrollmentLocation,
    required this.enrollmentDate,
    required this.dataConsent,
    required this.mapclubCashActive,
    required this.employee,
  });

  final String? memberCode;
  final String? account;
  final String? email;
  final bool? emailVerified;
  final String? mobile;
  final String? mobileEncrypt;
  final bool? mobileVerified;
  final NimbusProfile? nimbusProfile;
  final NimbusBalance? nimbusBalance;
  final String? firstName;
  final String? lastName;
  final String? initialName;
  final String? gender;
  final String? birthDate;
  final String? registerDate;
  final dynamic address;
  final String? loginBy;
  final List<dynamic> channel;
  final int? status;
  final bool? havePin;
  final bool? pinDisabled;
  final bool? userPreference;
  final String? referralCode;
  final dynamic referrerCode;
  final dynamic referrerName;
  final String? enrollmentLocation;
  final String? enrollmentDate;
  final bool? dataConsent;
  final bool? mapclubCashActive;
  final bool? employee;

  factory Datum.fromJson(Map<String, dynamic> json){
    return Datum(
      memberCode: json["memberCode"],
      account: json["account"],
      email: json["email"],
      emailVerified: json["emailVerified"],
      mobile: json["mobile"],
      mobileEncrypt: json["mobileEncrypt"],
      mobileVerified: json["mobileVerified"],
      nimbusProfile: json["nimbusProfile"] == null ? null : NimbusProfile.fromJson(json["nimbusProfile"]),
      nimbusBalance: json["nimbusBalance"] == null ? null : NimbusBalance.fromJson(json["nimbusBalance"]),
      firstName: json["firstName"],
      lastName: json["lastName"],
      initialName: json["initialName"],
      gender: json["gender"],
      birthDate: json["birthDate"],
      registerDate: json["registerDate"],
      address: json["address"],
      loginBy: json["loginBy"],
      channel: json["channel"] == null ? [] : List<dynamic>.from(json["channel"]!.map((x) => x)),
      status: json["status"],
      havePin: json["havePin"],
      pinDisabled: json["pinDisabled"],
      userPreference: json["userPreference"],
      referralCode: json["referralCode"],
      referrerCode: json["referrerCode"],
      referrerName: json["referrerName"],
      enrollmentLocation: json["enrollmentLocation"],
      enrollmentDate: json["enrollmentDate"],
      dataConsent: json["dataConsent"],
      mapclubCashActive: json["mapclubCashActive"],
      employee: json["employee"],
    );
  }

}

class NimbusBalance {
  NimbusBalance({
    required this.totalAvailablePoints,
    required this.totalPointsEarnLocked,
    required this.totalPointsBurnLocked,
    required this.totalPointsEarned,
    required this.totalPointsBurned,
    required this.totalPointsExpired,
    required this.totalPointsExpireSoon,
  });

  final int? totalAvailablePoints;
  final int? totalPointsEarnLocked;
  final int? totalPointsBurnLocked;
  final int? totalPointsEarned;
  final int? totalPointsBurned;
  final int? totalPointsExpired;
  final int? totalPointsExpireSoon;

  factory NimbusBalance.fromJson(Map<String, dynamic> json){
    return NimbusBalance(
      totalAvailablePoints: json["totalAvailablePoints"],
      totalPointsEarnLocked: json["totalPointsEarnLocked"],
      totalPointsBurnLocked: json["totalPointsBurnLocked"],
      totalPointsEarned: json["totalPointsEarned"],
      totalPointsBurned: json["totalPointsBurned"],
      totalPointsExpired: json["totalPointsExpired"],
      totalPointsExpireSoon: json["totalPointsExpireSoon"],
    );
  }

}

class NimbusProfile {
  NimbusProfile({
    required this.id,
    required this.email,
    required this.phone,
    required this.phoneVerified,
    required this.emailVerified,
  });

  final String? id;
  final String? email;
  final String? phone;
  final bool? phoneVerified;
  final bool? emailVerified;

  factory NimbusProfile.fromJson(Map<String, dynamic> json){
    return NimbusProfile(
      id: json["id"],
      email: json["email"],
      phone: json["phone"],
      phoneVerified: json["phoneVerified"],
      emailVerified: json["emailVerified"],
    );
  }

}
