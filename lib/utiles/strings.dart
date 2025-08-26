class AppStrings {
  static final AppStrings _instance = AppStrings._internal();

  factory AppStrings() {
    return _instance;
  }

  AppStrings._internal();

  /// Login page

  static String emailISInvalid = "Email id is invalid";
  static String emailIsRequired = "Email is required";
  static String passwordMustBe8Chars = "Password must be 8 characters";
  static String passwordIsRequired = "Password is required";
  static String passwordDoNotMatch = "Password does not match";
  static String confirmPasswordIsRequired = "Confirm password is required";
  static String mobileNumberIsRequired = "Mobile number is required";
  static String mobileNumberIsInvalid = "Mobile number is invalid";
  static String isRequired = "is required";




}
