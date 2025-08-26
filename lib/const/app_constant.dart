class AppConstant {
  static final AppConstant _instance = AppConstant._internal();

  factory AppConstant() {
    return _instance;
  }

  AppConstant._internal();

  static const String dmSans = "DM Sans";
  static const String futura = "Futura";
  static const String android = "ANDROID";
  static const String ios = "IPhone";
  static const String secretKey = "RzUzOTRETTlHWlZFTTNMTQ==";
  static const String appName = "MAPCLUB";
  // Development
  // SECRET_KEY_BASE64: RzUzOTRETTlHWlZFTTNMTQ==
  //
  // Production
  // SECRET_KEY_ BASE64: QzZOUjNNQUxKNERXUDMyRg==

}
