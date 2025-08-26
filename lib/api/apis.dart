class APIS {
  static final APIS _instance = APIS._internal();

  factory APIS() {
    return _instance;
  }

  APIS._internal();

  /// base url
  static String baseUrl = "https://d-jarvis.blubox.id/api/";

  /// Auth
  static String verification = "member/registration/verification";
  static String prefixList = "phone/international/prefix/list";

  /// Email verification
  static String emailAvailability = "registration/check/availability/email";
  static String verifyOTP = "member/registration/verification/otp/v2";
  static String sendOTPEmail = "email/otp/member/email/verification";
  static String emailVerification = "guest/email/verification";
  static String registration = "member/registration";
  static String login = "member/login";
  static String guestValidate = "member/guest/auth/device/validate";
  static String contentsNavigation = "contents/navigation";

  ///PLP
  static String contents = "contents/page";
  static String sizeChart = "products/guides/size/code/";

  ///PDP
  static String pdpData = "products/";
  static String pdpDataSearch = "products/search/v2";

  /// Reset password
  static String resetPassOTP = "member/password/reset/otp";
  static String resetOtpVerify = "member/password/reset/otp/verify";

  /// device verification

  static String sendOtpForDeviceVerification = "member/guest/auth/verify";
  static String verifyOtpForDeviceVerification =
      "member/guest/auth/verify/securitycode";

  /// Referral
  static String applyReferral = "member/validate-referral";
  static String resetPass = "member/password/reset";

  ///Token
  static String guestToken = "auth/token";
  static String sendOtp = "member/registration/sms/otp";
  static String refreshToken = "auth/token/refresh";

  /// Home
  static String homeContent = "contents/home";

  /// Profile
  static String profile = "member/profile";
  static String profileUpdate = "member/update";
  static String accountUpdateOTP = "member/auth/verify";
  static String accountOTPVerify = "member/auth/verify/securitycode";
  static String accountEmailUpdate = "member/update/email";
  static String accountMobileUpdate = "member/update/mobile";

  ///
  static String privacyPolicy =
      "http://doodlebluelive.com:2063/privacy-policy-webview";
  static String termsCondition =
      "http://doodlebluelive.com:2063/terms-and-conditions-webview";
  static String aboutUS = "http://doodlebluelive.com:2063/about-us-webview";

  ///Cart
  static String cart = "cart";
  static String cartCount = "cart/count";

  /// Wishlist
  static String wishList = "wishlist";

}
