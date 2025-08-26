class LocalStorageConstant {
  static final LocalStorageConstant _instance = LocalStorageConstant._internal();

  factory LocalStorageConstant() {
    return _instance;
  }

  LocalStorageConstant._internal();

  static const String token = "Token";
  static const String isLogin = "IsLogin";

}
