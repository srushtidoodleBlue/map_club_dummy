import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @login1.
  ///
  /// In en, this message translates to:
  /// **'______________________Login__________________________'**
  String get login1;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @enterYourEmailAndPass.
  ///
  /// In en, this message translates to:
  /// **'Enter your email to access your account'**
  String get enterYourEmailAndPass;

  /// No description provided for @enterYourPhoneNumberAndPass.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number to access your account'**
  String get enterYourPhoneNumberAndPass;

  /// No description provided for @emailIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Email id is invalid'**
  String get emailIsInvalid;

  /// No description provided for @emailIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailIsRequired;

  /// No description provided for @passwordMustBe8Chars.
  ///
  /// In en, this message translates to:
  /// **'Password must be 8 characters'**
  String get passwordMustBe8Chars;

  /// No description provided for @passwordIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordIsRequired;

  /// No description provided for @passwordDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Password does not match. Please try again'**
  String get passwordDoNotMatch;

  /// No description provided for @confirmPasswordIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Confirm password is required'**
  String get confirmPasswordIsRequired;

  /// No description provided for @mobileNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Mobile number is required'**
  String get mobileNumberIsRequired;

  /// No description provided for @mobileNumberIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'The mobile number entered is invalid. Please try again.'**
  String get mobileNumberIsInvalid;

  /// No description provided for @isRequired.
  ///
  /// In en, this message translates to:
  /// **'is required'**
  String get isRequired;

  /// No description provided for @mobileNo.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNo;

  /// No description provided for @thisSizeISOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'This size is out of stock'**
  String get thisSizeISOutOfStock;

  /// No description provided for @thisColorISOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'This color is out of stock'**
  String get thisColorISOutOfStock;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @reviewsAreComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Reviews will coming soon'**
  String get reviewsAreComingSoon;

  /// No description provided for @noRatingForThisMoment.
  ///
  /// In en, this message translates to:
  /// **'Ratings are not available at the moment.'**
  String get noRatingForThisMoment;

  /// No description provided for @enterYourMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number'**
  String get enterYourMobile;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile:'**
  String get mobile;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @pickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked Up'**
  String get pickedUp;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @productCode.
  ///
  /// In en, this message translates to:
  /// **'Product code:'**
  String get productCode;

  /// No description provided for @buyAgain.
  ///
  /// In en, this message translates to:
  /// **'Buy Again'**
  String get buyAgain;

  /// No description provided for @requestReturn.
  ///
  /// In en, this message translates to:
  /// **'Request Return'**
  String get requestReturn;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @trackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track Order'**
  String get trackOrder;

  /// No description provided for @viewReceipt.
  ///
  /// In en, this message translates to:
  /// **'View Receipt'**
  String get viewReceipt;

  /// No description provided for @orderCancellled.
  ///
  /// In en, this message translates to:
  /// **'Order Cancelled!'**
  String get orderCancellled;

  /// No description provided for @yourOrderHasBeen.
  ///
  /// In en, this message translates to:
  /// **'Your order has been cancelled'**
  String get yourOrderHasBeen;

  /// No description provided for @orderStatus.
  ///
  /// In en, this message translates to:
  /// **'Order status'**
  String get orderStatus;

  /// No description provided for @creationTime.
  ///
  /// In en, this message translates to:
  /// **'Creation Time'**
  String get creationTime;

  /// No description provided for @shopBy.
  ///
  /// In en, this message translates to:
  /// **'Shop By'**
  String get shopBy;

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Order Total'**
  String get orderTotal;

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// No description provided for @subTotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subTotal;

  /// No description provided for @shippingFees.
  ///
  /// In en, this message translates to:
  /// **'Shipping Fee'**
  String get shippingFees;

  /// No description provided for @shippingDiscoount.
  ///
  /// In en, this message translates to:
  /// **'Shipping Discount'**
  String get shippingDiscoount;

  /// No description provided for @deliveryDetails.
  ///
  /// In en, this message translates to:
  /// **'Delivery Details'**
  String get deliveryDetails;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qty;

  /// No description provided for @rateReview.
  ///
  /// In en, this message translates to:
  /// **'Rate & Review'**
  String get rateReview;

  /// No description provided for @otpSent.
  ///
  /// In en, this message translates to:
  /// **'OTP Sent!'**
  String get otpSent;

  /// No description provided for @orderReturned.
  ///
  /// In en, this message translates to:
  /// **'Order Returned!'**
  String get orderReturned;

  /// No description provided for @refundSummary.
  ///
  /// In en, this message translates to:
  /// **'Refund Summary'**
  String get refundSummary;

  /// No description provided for @returnStatus.
  ///
  /// In en, this message translates to:
  /// **'RETURN STATUS'**
  String get returnStatus;

  /// No description provided for @refundTotal.
  ///
  /// In en, this message translates to:
  /// **'REFUND TOTAL'**
  String get refundTotal;

  /// No description provided for @dob.
  ///
  /// In en, this message translates to:
  /// **'DOB'**
  String get dob;

  /// No description provided for @enrolmentLocation1.
  ///
  /// In en, this message translates to:
  /// **'ENROLMENT LOCATION'**
  String get enrolmentLocation1;

  /// No description provided for @returnDescription.
  ///
  /// In en, this message translates to:
  /// **'RETURN DESCRIPTION'**
  String get returnDescription;

  /// No description provided for @newToMapClub.
  ///
  /// In en, this message translates to:
  /// **'New to the MAPCLUB?'**
  String get newToMapClub;

  /// No description provided for @theFinalRefundTotal.
  ///
  /// In en, this message translates to:
  /// **'*The final refund total will be subject to actual refund amount'**
  String get theFinalRefundTotal;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @loginWith.
  ///
  /// In en, this message translates to:
  /// **'login with'**
  String get loginWith;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @yourVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Your verification code has been sent via WhatsApp.It’s valid for 5 minutes — please enter it below before it expires.'**
  String get yourVerificationCode;

  /// No description provided for @verifyOTP.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOTP;

  /// No description provided for @dontReceiveCode.
  ///
  /// In en, this message translates to:
  /// **'Didn’t receive code?'**
  String get dontReceiveCode;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code in'**
  String get resendCode;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Password'**
  String get enterYourPassword;

  /// No description provided for @forgetPass.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgetPass;

  /// No description provided for @passwordRequirements.
  ///
  /// In en, this message translates to:
  /// **'Use characters with a number and special symbol.'**
  String get passwordRequirements;

  /// No description provided for @loginSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Login Successful'**
  String get loginSuccessful;

  /// No description provided for @countryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Country Not Found!'**
  String get countryNotFound;

  /// No description provided for @passwordResetSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password Updated'**
  String get passwordResetSuccessfully;

  /// No description provided for @youAreIn.
  ///
  /// In en, this message translates to:
  /// **'“You’re in!\nEnjoy curated brands and exclusive rewards.'**
  String get youAreIn;

  /// No description provided for @startExplore.
  ///
  /// In en, this message translates to:
  /// **'Start Exploring'**
  String get startExplore;

  /// No description provided for @signup1.
  ///
  /// In en, this message translates to:
  /// **'--------------------------------Signup--------------------------------------'**
  String get signup1;

  /// No description provided for @joinTheClub.
  ///
  /// In en, this message translates to:
  /// **'Join the Club'**
  String get joinTheClub;

  /// No description provided for @enterYourMobileNo.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number to create your account'**
  String get enterYourMobileNo;

  /// No description provided for @continue1.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue1;

  /// No description provided for @signupWith.
  ///
  /// In en, this message translates to:
  /// **'Signup with'**
  String get signupWith;

  /// No description provided for @alreadyHaveAnAc.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAc;

  /// No description provided for @oopsForgetPass.
  ///
  /// In en, this message translates to:
  /// **'Oops! Forgot Your\nPassword?'**
  String get oopsForgetPass;

  /// No description provided for @pleaseInput.
  ///
  /// In en, this message translates to:
  /// **'Please input your mobile number to reset your password.'**
  String get pleaseInput;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @createNewPass.
  ///
  /// In en, this message translates to:
  /// **'Create a new password to regain access to your account.'**
  String get createNewPass;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmPass.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPass;

  /// No description provided for @enterPass.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Password'**
  String get enterPass;

  /// No description provided for @updatePass.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePass;

  /// No description provided for @passWordUpdate.
  ///
  /// In en, this message translates to:
  /// **'Password Updated'**
  String get passWordUpdate;

  /// No description provided for @yourPassHasBeen.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed successfully. You\'re all set to continue using your account securely.'**
  String get yourPassHasBeen;

  /// No description provided for @returnToLogin.
  ///
  /// In en, this message translates to:
  /// **'Return to Login'**
  String get returnToLogin;

  /// No description provided for @enterYourPassTo.
  ///
  /// In en, this message translates to:
  /// **'Enter your Password to create your account'**
  String get enterYourPassTo;

  /// No description provided for @createAPass.
  ///
  /// In en, this message translates to:
  /// **'Create a Password'**
  String get createAPass;

  /// No description provided for @reEnterYourPass.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password to confirm'**
  String get reEnterYourPass;

  /// No description provided for @enterANewPass.
  ///
  /// In en, this message translates to:
  /// **'Enter a New Password'**
  String get enterANewPass;

  /// No description provided for @passInfo.
  ///
  /// In en, this message translates to:
  /// **'Minimum 8 characters, 1 number, 1 special character'**
  String get passInfo;

  /// No description provided for @createAc.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAc;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get selectCountry;

  /// No description provided for @helpUsFindYou.
  ///
  /// In en, this message translates to:
  /// **'Help us find you pick your country.'**
  String get helpUsFindYou;

  /// No description provided for @searchCountryOrCode.
  ///
  /// In en, this message translates to:
  /// **'Search Country Name or Code'**
  String get searchCountryOrCode;

  /// No description provided for @popularCountry.
  ///
  /// In en, this message translates to:
  /// **'Popular Countries'**
  String get popularCountry;

  /// No description provided for @allCountries.
  ///
  /// In en, this message translates to:
  /// **'All Countries'**
  String get allCountries;

  /// No description provided for @dashboard1.
  ///
  /// In en, this message translates to:
  /// **'-------------------------------------Dashboard--------------------------------'**
  String get dashboard1;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @loyalty.
  ///
  /// In en, this message translates to:
  /// **'Loyalty'**
  String get loyalty;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @home1.
  ///
  /// In en, this message translates to:
  /// **'----------------------------------------------Home----------------------------------'**
  String get home1;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @expiringOn.
  ///
  /// In en, this message translates to:
  /// **'expiring on'**
  String get expiringOn;

  /// No description provided for @earnMore.
  ///
  /// In en, this message translates to:
  /// **'Earn More'**
  String get earnMore;

  /// No description provided for @featuredProducts.
  ///
  /// In en, this message translates to:
  /// **'Featured Products'**
  String get featuredProducts;

  /// No description provided for @doNotMiss.
  ///
  /// In en, this message translates to:
  /// **'Do not miss the current offers until the end of month.'**
  String get doNotMiss;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @exclusivePrice.
  ///
  /// In en, this message translates to:
  /// **'Exclusive Price'**
  String get exclusivePrice;

  /// No description provided for @colors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get colors;

  /// No description provided for @shopNow.
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get shopNow;

  /// No description provided for @shopByBrand.
  ///
  /// In en, this message translates to:
  /// **'Shop By Brands'**
  String get shopByBrand;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @newArrival.
  ///
  /// In en, this message translates to:
  /// **'New Arrival'**
  String get newArrival;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @todaysDeal.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Deals'**
  String get todaysDeal;

  /// No description provided for @dealsEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Deals Everyday'**
  String get dealsEveryDay;

  /// No description provided for @doNotMissThe.
  ///
  /// In en, this message translates to:
  /// **'Do not miss the current offers until the end of month.'**
  String get doNotMissThe;

  /// No description provided for @internationalShipment.
  ///
  /// In en, this message translates to:
  /// **'International\nShipment'**
  String get internationalShipment;

  /// No description provided for @extended45Day.
  ///
  /// In en, this message translates to:
  /// **'Extended\n45 day\nreturns'**
  String get extended45Day;

  /// No description provided for @securePayment.
  ///
  /// In en, this message translates to:
  /// **'Secure\nPayment'**
  String get securePayment;

  /// No description provided for @onlineOrders.
  ///
  /// In en, this message translates to:
  /// **'Online Orders'**
  String get onlineOrders;

  /// No description provided for @offLineTransaction.
  ///
  /// In en, this message translates to:
  /// **'Offline Transactions'**
  String get offLineTransaction;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @toPay.
  ///
  /// In en, this message translates to:
  /// **'To Pay'**
  String get toPay;

  /// No description provided for @toShip.
  ///
  /// In en, this message translates to:
  /// **'To Ship'**
  String get toShip;

  /// No description provided for @expected.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get expected;

  /// No description provided for @trendingGadgets.
  ///
  /// In en, this message translates to:
  /// **'Trending Gadgets\n& Appliances'**
  String get trendingGadgets;

  /// No description provided for @doNotMissCurrentOffer.
  ///
  /// In en, this message translates to:
  /// **'Do not miss the current offers until the end of month.'**
  String get doNotMissCurrentOffer;

  /// No description provided for @bestSellers.
  ///
  /// In en, this message translates to:
  /// **'Bestsellers'**
  String get bestSellers;

  /// No description provided for @mapClubPointsCenter.
  ///
  /// In en, this message translates to:
  /// **'MAPCLUB Points Center'**
  String get mapClubPointsCenter;

  /// No description provided for @mapClubPointsTask.
  ///
  /// In en, this message translates to:
  /// **'MAPCLUB Points Task'**
  String get mapClubPointsTask;

  /// No description provided for @redeemPoints.
  ///
  /// In en, this message translates to:
  /// **'Redeem Points'**
  String get redeemPoints;

  /// No description provided for @transferPoints.
  ///
  /// In en, this message translates to:
  /// **'Transfer Points'**
  String get transferPoints;

  /// No description provided for @pointsHistory.
  ///
  /// In en, this message translates to:
  /// **'Points History'**
  String get pointsHistory;

  /// No description provided for @currentMission.
  ///
  /// In en, this message translates to:
  /// **'Current Missions'**
  String get currentMission;

  /// No description provided for @get.
  ///
  /// In en, this message translates to:
  /// **'Get'**
  String get get;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi, '**
  String get hi;

  /// No description provided for @collected.
  ///
  /// In en, this message translates to:
  /// **'collected'**
  String get collected;

  /// No description provided for @checkIn.
  ///
  /// In en, this message translates to:
  /// **'Check In'**
  String get checkIn;

  /// No description provided for @searchForNow.
  ///
  /// In en, this message translates to:
  /// **'Search for Now'**
  String get searchForNow;

  /// No description provided for @boostYourPoints.
  ///
  /// In en, this message translates to:
  /// **'Boost Your Points'**
  String get boostYourPoints;

  /// No description provided for @completeTaskTo.
  ///
  /// In en, this message translates to:
  /// **'Complete Tasks to'**
  String get completeTaskTo;

  /// No description provided for @completeTaskToGetMore.
  ///
  /// In en, this message translates to:
  /// **'Complete Tasks\nto Get More Points!'**
  String get completeTaskToGetMore;

  /// No description provided for @earnMoreMapClubPoints.
  ///
  /// In en, this message translates to:
  /// **'Earn More MapClub Points!'**
  String get earnMoreMapClubPoints;

  /// No description provided for @viewMore.
  ///
  /// In en, this message translates to:
  /// **'View More'**
  String get viewMore;

  /// No description provided for @moveToCart.
  ///
  /// In en, this message translates to:
  /// **'Move to Cart'**
  String get moveToCart;

  /// No description provided for @activePoints.
  ///
  /// In en, this message translates to:
  /// **'Active Points'**
  String get activePoints;

  /// No description provided for @expiringPoints.
  ///
  /// In en, this message translates to:
  /// **'Expiring Points'**
  String get expiringPoints;

  /// No description provided for @youMightAlso.
  ///
  /// In en, this message translates to:
  /// **'You Might also Need'**
  String get youMightAlso;

  /// No description provided for @enterYourNewEmailAdd.
  ///
  /// In en, this message translates to:
  /// **'Enter you new email address'**
  String get enterYourNewEmailAdd;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @changeEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Change Email Address'**
  String get changeEmailAddress;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @recentSearchHistory.
  ///
  /// In en, this message translates to:
  /// **'Recent Search History'**
  String get recentSearchHistory;

  /// No description provided for @apparels.
  ///
  /// In en, this message translates to:
  /// **'Apparels'**
  String get apparels;

  /// No description provided for @continueWith.
  ///
  /// In en, this message translates to:
  /// **'Continue with'**
  String get continueWith;

  /// No description provided for @splashScreen1.
  ///
  /// In en, this message translates to:
  /// **'--------------------------------- Splash Screen ----------------------------'**
  String get splashScreen1;

  /// No description provided for @welcomeToMapClub.
  ///
  /// In en, this message translates to:
  /// **'Welcome To'**
  String get welcomeToMapClub;

  /// No description provided for @continueAs.
  ///
  /// In en, this message translates to:
  /// **'Continue as Guest'**
  String get continueAs;

  /// No description provided for @exploreWithoutSignIn.
  ///
  /// In en, this message translates to:
  /// **'Explore Without SigIn'**
  String get exploreWithoutSignIn;

  /// No description provided for @mapclubRedemption.
  ///
  /// In en, this message translates to:
  /// **'MAPCLUB Redemption Code'**
  String get mapclubRedemption;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @doubleYourMapClub.
  ///
  /// In en, this message translates to:
  /// **'Double Your MAPCLUB Points'**
  String get doubleYourMapClub;

  /// No description provided for @onEveryTransaction.
  ///
  /// In en, this message translates to:
  /// **'On Every Transaction\nwith BNI MAPCLUB\nCredit Card'**
  String get onEveryTransaction;

  /// No description provided for @wishList.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishList;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add To Cart'**
  String get addToCart;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @dealsEveryDay1.
  ///
  /// In en, this message translates to:
  /// **'---------------------------------Deals Every Day----------------------'**
  String get dealsEveryDay1;

  /// No description provided for @searchByGender.
  ///
  /// In en, this message translates to:
  /// **'Search by Gender'**
  String get searchByGender;

  /// No description provided for @men.
  ///
  /// In en, this message translates to:
  /// **'Men'**
  String get men;

  /// No description provided for @women.
  ///
  /// In en, this message translates to:
  /// **'Women'**
  String get women;

  /// No description provided for @kids.
  ///
  /// In en, this message translates to:
  /// **'Kids'**
  String get kids;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @coolDeals.
  ///
  /// In en, this message translates to:
  /// **'Cool Deals'**
  String get coolDeals;

  /// No description provided for @searchByCat.
  ///
  /// In en, this message translates to:
  /// **'Search by Category'**
  String get searchByCat;

  /// No description provided for @bestsellers.
  ///
  /// In en, this message translates to:
  /// **'Bestsellers'**
  String get bestsellers;

  /// No description provided for @youMayAlsoLike.
  ///
  /// In en, this message translates to:
  /// **'You may also like'**
  String get youMayAlsoLike;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @accessories.
  ///
  /// In en, this message translates to:
  /// **'Accessories'**
  String get accessories;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @selectCat.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCat;

  /// No description provided for @subCategory.
  ///
  /// In en, this message translates to:
  /// **'Sub Category'**
  String get subCategory;

  /// No description provided for @brands.
  ///
  /// In en, this message translates to:
  /// **'Brands'**
  String get brands;

  /// No description provided for @searchBrandByName.
  ///
  /// In en, this message translates to:
  /// **'Search by Brand'**
  String get searchBrandByName;

  /// No description provided for @searchByColour.
  ///
  /// In en, this message translates to:
  /// **'Search by Colour'**
  String get searchByColour;

  /// No description provided for @searchBySize.
  ///
  /// In en, this message translates to:
  /// **'Search by Size'**
  String get searchBySize;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @asianEu.
  ///
  /// In en, this message translates to:
  /// **'Asian EU UK'**
  String get asianEu;

  /// No description provided for @searchByPrice.
  ///
  /// In en, this message translates to:
  /// **'Search by Price'**
  String get searchByPrice;

  /// No description provided for @searchByDiscount.
  ///
  /// In en, this message translates to:
  /// **'Search by Discount'**
  String get searchByDiscount;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @searchColorByName.
  ///
  /// In en, this message translates to:
  /// **'Search color by name'**
  String get searchColorByName;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @mostPopular.
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get mostPopular;

  /// No description provided for @chooseSize.
  ///
  /// In en, this message translates to:
  /// **'Choose Size:'**
  String get chooseSize;

  /// No description provided for @showChart.
  ///
  /// In en, this message translates to:
  /// **'Show Chart'**
  String get showChart;

  /// No description provided for @colour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get colour;

  /// No description provided for @buyNow.
  ///
  /// In en, this message translates to:
  /// **'Buy Now'**
  String get buyNow;

  /// No description provided for @aboutItem.
  ///
  /// In en, this message translates to:
  /// **'About Item'**
  String get aboutItem;

  /// No description provided for @shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get shipping;

  /// No description provided for @returnPolicy.
  ///
  /// In en, this message translates to:
  /// **'Return Policy'**
  String get returnPolicy;

  /// No description provided for @productRegistration.
  ///
  /// In en, this message translates to:
  /// **'product Registration'**
  String get productRegistration;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @seeMoreReviews.
  ///
  /// In en, this message translates to:
  /// **'See more reviews'**
  String get seeMoreReviews;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brand;

  /// No description provided for @condition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get condition;

  /// No description provided for @material.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get material;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get number;

  /// No description provided for @accountDetails.
  ///
  /// In en, this message translates to:
  /// **'Account details'**
  String get accountDetails;

  /// No description provided for @inputYourData.
  ///
  /// In en, this message translates to:
  /// **'Input your data for your MAPCLUB account'**
  String get inputYourData;

  /// No description provided for @iWouldLikeToGet.
  ///
  /// In en, this message translates to:
  /// **'I would like to get special offer from MAPCLUB'**
  String get iWouldLikeToGet;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @pleaseEnterReferralCode.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Referral Code'**
  String get pleaseEnterReferralCode;

  /// No description provided for @personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal Details'**
  String get personalDetails;

  /// No description provided for @dateOfBirt.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirt;

  /// No description provided for @referralCode.
  ///
  /// In en, this message translates to:
  /// **'Referral Code (Optional)'**
  String get referralCode;

  /// No description provided for @pleaseAccept.
  ///
  /// In en, this message translates to:
  /// **'Please accept MapClub data consent information by read'**
  String get pleaseAccept;

  /// No description provided for @clothingSizeGuide.
  ///
  /// In en, this message translates to:
  /// **'Clothing Size Guide'**
  String get clothingSizeGuide;

  /// No description provided for @sizeGuide.
  ///
  /// In en, this message translates to:
  /// **'Size Guide'**
  String get sizeGuide;

  /// No description provided for @mediaUpload.
  ///
  /// In en, this message translates to:
  /// **'Media Upload'**
  String get mediaUpload;

  /// No description provided for @addYourDocuments.
  ///
  /// In en, this message translates to:
  /// **'Add your documents here, and you can upload up to 5 files max'**
  String get addYourDocuments;

  /// No description provided for @sizing.
  ///
  /// In en, this message translates to:
  /// **'Sizing'**
  String get sizing;

  /// No description provided for @measuringGuide.
  ///
  /// In en, this message translates to:
  /// **'Measuring Guide'**
  String get measuringGuide;

  /// No description provided for @theFollowing.
  ///
  /// In en, this message translates to:
  /// **'The following chart offers an approximate conversion between different sizing standards. It will help you match the size on our item tags to your usual size.'**
  String get theFollowing;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @chestCm.
  ///
  /// In en, this message translates to:
  /// **'Chest (cm.)'**
  String get chestCm;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get or;

  /// No description provided for @onlySupportJPG.
  ///
  /// In en, this message translates to:
  /// **'Only support .jpg, .png and MP4 formats files'**
  String get onlySupportJPG;

  /// No description provided for @waistCm.
  ///
  /// In en, this message translates to:
  /// **'Waist (cm.)'**
  String get waistCm;

  /// No description provided for @chestInch.
  ///
  /// In en, this message translates to:
  /// **'Chest (inch)'**
  String get chestInch;

  /// No description provided for @listedFor.
  ///
  /// In en, this message translates to:
  /// **'Listed for each size are the body measurements our products are tailored to fit.'**
  String get listedFor;

  /// No description provided for @waist.
  ///
  /// In en, this message translates to:
  /// **'WAIST'**
  String get waist;

  /// No description provided for @measureTheSlimmest.
  ///
  /// In en, this message translates to:
  /// **'Measure the slimmest point above your hips and below your rib cage'**
  String get measureTheSlimmest;

  /// No description provided for @bust.
  ///
  /// In en, this message translates to:
  /// **'BUST'**
  String get bust;

  /// No description provided for @measureAround.
  ///
  /// In en, this message translates to:
  /// **'Measure around the fullest area'**
  String get measureAround;

  /// No description provided for @measureThePoint.
  ///
  /// In en, this message translates to:
  /// **'Measure the point of your hips at the top of your legs'**
  String get measureThePoint;

  /// No description provided for @hips.
  ///
  /// In en, this message translates to:
  /// **'HIPS'**
  String get hips;

  /// No description provided for @reviewsAndRating.
  ///
  /// In en, this message translates to:
  /// **'Reviews & Ratings'**
  String get reviewsAndRating;

  /// No description provided for @reviewsWithImages.
  ///
  /// In en, this message translates to:
  /// **'Reviews with images & videos'**
  String get reviewsWithImages;

  /// No description provided for @writeAReview.
  ///
  /// In en, this message translates to:
  /// **'Write a Review'**
  String get writeAReview;

  /// No description provided for @tCApply.
  ///
  /// In en, this message translates to:
  /// **'T&C Apply'**
  String get tCApply;

  /// No description provided for @productReview.
  ///
  /// In en, this message translates to:
  /// **'Product Review'**
  String get productReview;

  /// No description provided for @howWasYourExperience.
  ///
  /// In en, this message translates to:
  /// **'How was your experience with the item?'**
  String get howWasYourExperience;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @areYouSureWantToLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out? You\'ll need to login again to use the app.'**
  String get areYouSureWantToLogout;

  /// No description provided for @uploadAVideo.
  ///
  /// In en, this message translates to:
  /// **'Upload a video or photo'**
  String get uploadAVideo;

  /// No description provided for @chooseAFileOr.
  ///
  /// In en, this message translates to:
  /// **'Choose a file or drag & drop it here'**
  String get chooseAFileOr;

  /// No description provided for @jpegPngAnd.
  ///
  /// In en, this message translates to:
  /// **'JPEG, PNG and MP4 formats, up to 10MB'**
  String get jpegPngAnd;

  /// No description provided for @browsFile.
  ///
  /// In en, this message translates to:
  /// **'Browse File'**
  String get browsFile;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @allBrands.
  ///
  /// In en, this message translates to:
  /// **'All Brands'**
  String get allBrands;

  /// No description provided for @storeLocator.
  ///
  /// In en, this message translates to:
  /// **'Store Locator'**
  String get storeLocator;

  /// No description provided for @overView.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overView;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @featuredBands.
  ///
  /// In en, this message translates to:
  /// **'Featured Bands'**
  String get featuredBands;

  /// No description provided for @mapClubExclusive.
  ///
  /// In en, this message translates to:
  /// **'MAPCLUB Exclusive Benefits'**
  String get mapClubExclusive;

  /// No description provided for @knowMore.
  ///
  /// In en, this message translates to:
  /// **'Know More'**
  String get knowMore;

  /// No description provided for @dailyDeals.
  ///
  /// In en, this message translates to:
  /// **'Daily Deals'**
  String get dailyDeals;

  /// No description provided for @bankPartners.
  ///
  /// In en, this message translates to:
  /// **'Bank Partners'**
  String get bankPartners;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @inStore.
  ///
  /// In en, this message translates to:
  /// **'In Store'**
  String get inStore;

  /// No description provided for @productVariant.
  ///
  /// In en, this message translates to:
  /// **'Product Variants'**
  String get productVariant;

  /// No description provided for @shoppingCart.
  ///
  /// In en, this message translates to:
  /// **'Shopping Cart'**
  String get shoppingCart;

  /// No description provided for @whyISYour.
  ///
  /// In en, this message translates to:
  /// **'Why is your cart so light?'**
  String get whyISYour;

  /// No description provided for @addSomeItems.
  ///
  /// In en, this message translates to:
  /// **'Add some items to your cart to\nstart shopping for real!'**
  String get addSomeItems;

  /// No description provided for @selectAllItems.
  ///
  /// In en, this message translates to:
  /// **'Select All Items'**
  String get selectAllItems;

  /// No description provided for @mapClubPoints.
  ///
  /// In en, this message translates to:
  /// **'MAPCLUB Points'**
  String get mapClubPoints;

  /// No description provided for @priceDetails.
  ///
  /// In en, this message translates to:
  /// **'Price Details'**
  String get priceDetails;

  /// No description provided for @totalDiscount.
  ///
  /// In en, this message translates to:
  /// **'Total Discount'**
  String get totalDiscount;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @proceedToCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Proceed To Checkout'**
  String get proceedToCheckOut;

  /// No description provided for @recentlyViewed.
  ///
  /// In en, this message translates to:
  /// **'Recently Viewed'**
  String get recentlyViewed;

  /// No description provided for @priceDetail.
  ///
  /// In en, this message translates to:
  /// **'Price Details'**
  String get priceDetail;

  /// No description provided for @freeShipping.
  ///
  /// In en, this message translates to:
  /// **'Free Shipping'**
  String get freeShipping;

  /// No description provided for @proceedToCheckout.
  ///
  /// In en, this message translates to:
  /// **'Proceed to Checkout'**
  String get proceedToCheckout;

  /// No description provided for @checkOut.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkOut;

  /// No description provided for @productInsurance.
  ///
  /// In en, this message translates to:
  /// **'Product Insurance'**
  String get productInsurance;

  /// No description provided for @daysProtection.
  ///
  /// In en, this message translates to:
  /// **'90 Days Protection'**
  String get daysProtection;

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get totalPrice;

  /// No description provided for @couponApplied.
  ///
  /// In en, this message translates to:
  /// **'Coupon Applied'**
  String get couponApplied;

  /// No description provided for @couponDiscount.
  ///
  /// In en, this message translates to:
  /// **'coupon Discount'**
  String get couponDiscount;

  /// No description provided for @selectDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Select Delivery Address'**
  String get selectDeliveryAddress;

  /// No description provided for @deliverToSelectedAddress.
  ///
  /// In en, this message translates to:
  /// **'Deliver to selected Address'**
  String get deliverToSelectedAddress;

  /// No description provided for @moreWaysToDeliver.
  ///
  /// In en, this message translates to:
  /// **'More Ways to Deliver'**
  String get moreWaysToDeliver;

  /// No description provided for @pickUpAtStore.
  ///
  /// In en, this message translates to:
  /// **'Pick-up at Store'**
  String get pickUpAtStore;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @standardShipping.
  ///
  /// In en, this message translates to:
  /// **'Standard Shipping'**
  String get standardShipping;

  /// No description provided for @inCity24Days.
  ///
  /// In en, this message translates to:
  /// **'In-City: 2–4 Days'**
  String get inCity24Days;

  /// No description provided for @inCity37Days.
  ///
  /// In en, this message translates to:
  /// **'In-City: 3–7 Days'**
  String get inCity37Days;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @shopByCategory.
  ///
  /// In en, this message translates to:
  /// **'Shop By Category'**
  String get shopByCategory;

  /// No description provided for @editOrder.
  ///
  /// In en, this message translates to:
  /// **'Edit Order'**
  String get editOrder;

  /// No description provided for @sorryNoResultsWereFound.
  ///
  /// In en, this message translates to:
  /// **'SORRY, NO RESULTS WERE FOUND.'**
  String get sorryNoResultsWereFound;

  /// No description provided for @account1.
  ///
  /// In en, this message translates to:
  /// **'--------------------------------Account------------------------------'**
  String get account1;

  /// No description provided for @myAccount.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get myAccount;

  /// No description provided for @myAcDetail.
  ///
  /// In en, this message translates to:
  /// **'My Account Details'**
  String get myAcDetail;

  /// No description provided for @requiredPinToOpen.
  ///
  /// In en, this message translates to:
  /// **'Required Pin to open'**
  String get requiredPinToOpen;

  /// No description provided for @referralReward.
  ///
  /// In en, this message translates to:
  /// **'Referral Rewards'**
  String get referralReward;

  /// No description provided for @addressBook.
  ///
  /// In en, this message translates to:
  /// **'Address Book'**
  String get addressBook;

  /// No description provided for @mapclubOnllineOrders.
  ///
  /// In en, this message translates to:
  /// **'MAPCLUB Online Orders'**
  String get mapclubOnllineOrders;

  /// No description provided for @allTransaction.
  ///
  /// In en, this message translates to:
  /// **'All Transactions'**
  String get allTransaction;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @whoopsWrong.
  ///
  /// In en, this message translates to:
  /// **'WHOOPS, WRONG AISLE'**
  String get whoopsWrong;

  /// No description provided for @thePageYouRequested.
  ///
  /// In en, this message translates to:
  /// **'The page you requested can not be found.'**
  String get thePageYouRequested;

  /// No description provided for @letUsDirectTo.
  ///
  /// In en, this message translates to:
  /// **'Let us direct to our homepage.'**
  String get letUsDirectTo;

  /// No description provided for @forFurtherInquiry.
  ///
  /// In en, this message translates to:
  /// **'For further inquiries, please contact'**
  String get forFurtherInquiry;

  /// No description provided for @backToHomePage.
  ///
  /// In en, this message translates to:
  /// **'BackToHomePage'**
  String get backToHomePage;

  /// No description provided for @supports.
  ///
  /// In en, this message translates to:
  /// **'Supports'**
  String get supports;

  /// No description provided for @helpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get helpCenter;

  /// No description provided for @faqs.
  ///
  /// In en, this message translates to:
  /// **'FAQs'**
  String get faqs;

  /// No description provided for @chatWithUs.
  ///
  /// In en, this message translates to:
  /// **'Chat with us'**
  String get chatWithUs;

  /// No description provided for @generalSetting.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get generalSetting;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @pushNotification.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotification;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @rateOurApp.
  ///
  /// In en, this message translates to:
  /// **'Rate Our App'**
  String get rateOurApp;

  /// No description provided for @productNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product Not Found!'**
  String get productNotFound;

  /// No description provided for @deleteAc.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAc;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// No description provided for @termsCondition.
  ///
  /// In en, this message translates to:
  /// **'Terms & Condition'**
  String get termsCondition;

  /// No description provided for @termsConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsConditions;

  /// No description provided for @termsAndCondition.
  ///
  /// In en, this message translates to:
  /// **'Terms and Condition'**
  String get termsAndCondition;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsAndConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// No description provided for @proceedToPayment.
  ///
  /// In en, this message translates to:
  /// **'Proceed to Payment'**
  String get proceedToPayment;

  /// No description provided for @forYourSecurity.
  ///
  /// In en, this message translates to:
  /// **'For your security, this PIN will be required for MAPCLUB Points transactions'**
  String get forYourSecurity;

  /// No description provided for @enter6DigitPin.
  ///
  /// In en, this message translates to:
  /// **'Enter 6 digit MAPCLUB PIN'**
  String get enter6DigitPin;

  /// No description provided for @forgotPin.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN'**
  String get forgotPin;

  /// No description provided for @theOtpCodeWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'The OTP Code Is Already Sent To Your WhatsApp And Only Valid For 5 Minutes And Cannot Be Used After That. '**
  String get theOtpCodeWhatsapp;

  /// No description provided for @theOtpCodeSMS.
  ///
  /// In en, this message translates to:
  /// **'The OTP Code Is Already Sent To Your SMS And Only Valid For 5 Minutes And Cannot Be Used After That. '**
  String get theOtpCodeSMS;

  /// No description provided for @theOtpCodeEmail.
  ///
  /// In en, this message translates to:
  /// **'The OTP Code Is Already Sent To Your Email And Only Valid For 5 Minutes And Cannot Be Used After That. '**
  String get theOtpCodeEmail;

  /// No description provided for @pleaseEnterTheVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Please Enter The Verification Code'**
  String get pleaseEnterTheVerificationCode;

  /// No description provided for @resendNewCode.
  ///
  /// In en, this message translates to:
  /// **'Resend new code in'**
  String get resendNewCode;

  /// No description provided for @congratulation.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get congratulation;

  /// No description provided for @youHaveCompleteYourDaily.
  ///
  /// In en, this message translates to:
  /// **'You’ve completed your daily check-in streak.'**
  String get youHaveCompleteYourDaily;

  /// No description provided for @browsAndChooseAnyCoupon.
  ///
  /// In en, this message translates to:
  /// **'Browse and choose any coupon you like as your reward — it’s all yours!'**
  String get browsAndChooseAnyCoupon;

  /// No description provided for @freeCoupon.
  ///
  /// In en, this message translates to:
  /// **'Free Coupon'**
  String get freeCoupon;

  /// No description provided for @claim.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claim;

  /// No description provided for @orderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order Cancelled!'**
  String get orderCancelled;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @includingVal.
  ///
  /// In en, this message translates to:
  /// **'including VAT'**
  String get includingVal;

  /// No description provided for @toBePaidWithJeniusPay.
  ///
  /// In en, this message translates to:
  /// **'To be paid with jenius Pay'**
  String get toBePaidWithJeniusPay;

  /// No description provided for @timeRemaining.
  ///
  /// In en, this message translates to:
  /// **'Time Remaining:'**
  String get timeRemaining;

  /// No description provided for @availableCoupons.
  ///
  /// In en, this message translates to:
  /// **'Available Coupons'**
  String get availableCoupons;

  /// No description provided for @collect.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get collect;

  /// No description provided for @couponAddedToYourList.
  ///
  /// In en, this message translates to:
  /// **'Coupon added to your list'**
  String get couponAddedToYourList;

  /// No description provided for @enterYourNewMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter your new mobile number'**
  String get enterYourNewMobile;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInfo;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @nameCanOnly.
  ///
  /// In en, this message translates to:
  /// **'Name can only contain letters.'**
  String get nameCanOnly;

  /// No description provided for @pleaseEnterValue.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Value'**
  String get pleaseEnterValue;

  /// No description provided for @valueCannotContain.
  ///
  /// In en, this message translates to:
  /// **'Value can contain only letters.'**
  String get valueCannotContain;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @yourPasswordHasBeenChanged.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed successfully. You\'re all set to continue using your account securely.'**
  String get yourPasswordHasBeenChanged;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @enrolmentLocation.
  ///
  /// In en, this message translates to:
  /// **'ENROLMENT\nLOCATION'**
  String get enrolmentLocation;

  /// No description provided for @enrolmentDate.
  ///
  /// In en, this message translates to:
  /// **'ENROLMENT\nDATE'**
  String get enrolmentDate;

  /// No description provided for @enrolDate.
  ///
  /// In en, this message translates to:
  /// **'ENROLMENT DATE'**
  String get enrolDate;

  /// No description provided for @referral.
  ///
  /// In en, this message translates to:
  /// **'REFERRAL'**
  String get referral;

  /// No description provided for @domicileCity.
  ///
  /// In en, this message translates to:
  /// **'DOMICILE\n(CITY)'**
  String get domicileCity;

  /// No description provided for @domicCity.
  ///
  /// In en, this message translates to:
  /// **'DOMICILE (CITY)'**
  String get domicCity;

  /// No description provided for @acInfo.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get acInfo;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @mapCluPin.
  ///
  /// In en, this message translates to:
  /// **'MAP CLUB PIN'**
  String get mapCluPin;

  /// No description provided for @enterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get enterCode;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @dateOfBirtRequired.
  ///
  /// In en, this message translates to:
  /// **'Date of birth is required'**
  String get dateOfBirtRequired;

  /// No description provided for @invalidDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid date format'**
  String get invalidDateFormat;

  /// No description provided for @youMustBeAtleast.
  ///
  /// In en, this message translates to:
  /// **'You must be at least 18 years old'**
  String get youMustBeAtleast;

  /// No description provided for @thisMobileNo.
  ///
  /// In en, this message translates to:
  /// **'This mobile number or email has not been registered'**
  String get thisMobileNo;

  /// No description provided for @doYouWantTo.
  ///
  /// In en, this message translates to:
  /// **'Do you want to register?'**
  String get doYouWantTo;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @dataConsentInfo.
  ///
  /// In en, this message translates to:
  /// **'Data Consent Information'**
  String get dataConsentInfo;

  /// No description provided for @pleaseReadItCare.
  ///
  /// In en, this message translates to:
  /// **'Please read it carefully and checklist to confirm registration process'**
  String get pleaseReadItCare;

  /// No description provided for @pleaseVerifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Please Verify Email'**
  String get pleaseVerifyEmail;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @pleaseAcceptTermsCondition.
  ///
  /// In en, this message translates to:
  /// **'Please Accept Terms&Condition and Privacy Policy'**
  String get pleaseAcceptTermsCondition;

  /// No description provided for @genderRequired.
  ///
  /// In en, this message translates to:
  /// **'Gender is Required'**
  String get genderRequired;

  /// No description provided for @customerDataUsage.
  ///
  /// In en, this message translates to:
  /// **'Customer Data Usage Consent for MAPCLUB'**
  String get customerDataUsage;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @couponsLeft.
  ///
  /// In en, this message translates to:
  /// **'Coupons Left'**
  String get couponsLeft;

  /// No description provided for @yourClubLevel.
  ///
  /// In en, this message translates to:
  /// **'Your Club Level:'**
  String get yourClubLevel;

  /// No description provided for @explorer.
  ///
  /// In en, this message translates to:
  /// **'Explorer'**
  String get explorer;

  /// No description provided for @deliverHere.
  ///
  /// In en, this message translates to:
  /// **'Deliver Here'**
  String get deliverHere;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @defaults.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaults;

  /// No description provided for @areYouSuretoDeleteThisAdd.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to delete this address?'**
  String get areYouSuretoDeleteThisAdd;

  /// No description provided for @onceThisAddress.
  ///
  /// In en, this message translates to:
  /// **'Once this addressed is deleted, it can\'t be used again.'**
  String get onceThisAddress;

  /// No description provided for @yourSpending.
  ///
  /// In en, this message translates to:
  /// **'Your Spending'**
  String get yourSpending;

  /// No description provided for @addNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Add New Address'**
  String get addNewAddress;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @taskCompleted.
  ///
  /// In en, this message translates to:
  /// **'Task Completed'**
  String get taskCompleted;

  /// No description provided for @asAReward.
  ///
  /// In en, this message translates to:
  /// **'As a reward for Browse Latest BX2 Collection , 200 Mapclub Points have been added.Keep it up!'**
  String get asAReward;

  /// No description provided for @backToTaskList.
  ///
  /// In en, this message translates to:
  /// **'Back To Tasks List'**
  String get backToTaskList;

  /// No description provided for @checkNow.
  ///
  /// In en, this message translates to:
  /// **'Check Now'**
  String get checkNow;

  /// No description provided for @mapclubMultiverse.
  ///
  /// In en, this message translates to:
  /// **'MAPCLUB Multiverse'**
  String get mapclubMultiverse;

  /// No description provided for @coupons.
  ///
  /// In en, this message translates to:
  /// **'Coupons'**
  String get coupons;

  /// No description provided for @applyOrViewCoupons.
  ///
  /// In en, this message translates to:
  /// **'Apply or View Coupons'**
  String get applyOrViewCoupons;

  /// No description provided for @applyCouponsToPurchase.
  ///
  /// In en, this message translates to:
  /// **'Apply Coupons to Your Purchase'**
  String get applyCouponsToPurchase;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @areYouSureToUSeCoupon.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to use this coupon?'**
  String get areYouSureToUSeCoupon;

  /// No description provided for @onceThisCouponIsUsedIt.
  ///
  /// In en, this message translates to:
  /// **'Once this coupon is used, it can\'t be used again. Make sure to redeem it before it expires.'**
  String get onceThisCouponIsUsedIt;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notNow;

  /// No description provided for @redeem.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get redeem;

  /// No description provided for @markCouponAsUSed.
  ///
  /// In en, this message translates to:
  /// **'Mark coupon as Used'**
  String get markCouponAsUSed;

  /// No description provided for @thisActionCanNotBe.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. Please have the store staff tap it to mark the coupon as used.'**
  String get thisActionCanNotBe;

  /// No description provided for @pleaseInputTheStoreCode.
  ///
  /// In en, this message translates to:
  /// **'*Please input the store code first to use this coupon'**
  String get pleaseInputTheStoreCode;

  /// No description provided for @storeCode.
  ///
  /// In en, this message translates to:
  /// **'Store Code'**
  String get storeCode;

  /// No description provided for @anotherWaytoGetThis.
  ///
  /// In en, this message translates to:
  /// **'Another Way to Get Points'**
  String get anotherWaytoGetThis;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @cards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get cards;

  /// No description provided for @areyiusuretoRemove.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to remove this item from your wishlist?'**
  String get areyiusuretoRemove;

  /// No description provided for @onceThisItemIs.
  ///
  /// In en, this message translates to:
  /// **'Once this item is deleted, it will no longer be readily available in your cart for a quick checkout'**
  String get onceThisItemIs;

  /// No description provided for @earnPoints.
  ///
  /// In en, this message translates to:
  /// **'Earn Points'**
  String get earnPoints;

  /// No description provided for @validUntill.
  ///
  /// In en, this message translates to:
  /// **'Valid Until'**
  String get validUntill;

  /// No description provided for @remainingPoint.
  ///
  /// In en, this message translates to:
  /// **'Remaining Point:'**
  String get remainingPoint;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @youWillGetExtraPoints.
  ///
  /// In en, this message translates to:
  /// **'You will get extra points in the seventh time you check in each week.'**
  String get youWillGetExtraPoints;

  /// No description provided for @transctionHistory.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get transctionHistory;

  /// No description provided for @sendMapClubGiftPoint.
  ///
  /// In en, this message translates to:
  /// **'Send MAPCLUB Gift Point'**
  String get sendMapClubGiftPoint;

  /// No description provided for @recipent.
  ///
  /// In en, this message translates to:
  /// **'RECIPIENT 1'**
  String get recipent;

  /// No description provided for @remainningPoint.
  ///
  /// In en, this message translates to:
  /// **'Remaining Point'**
  String get remainningPoint;

  /// No description provided for @useAll.
  ///
  /// In en, this message translates to:
  /// **'UseAll'**
  String get useAll;

  /// No description provided for @personalMessage.
  ///
  /// In en, this message translates to:
  /// **'Personal Message'**
  String get personalMessage;

  /// No description provided for @pleaseCompleteAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please complete all field before proceeding. You need to fill out the form to add a  new recipient.'**
  String get pleaseCompleteAllFields;

  /// No description provided for @addNewRecipent.
  ///
  /// In en, this message translates to:
  /// **'Add New Recipient'**
  String get addNewRecipent;

  /// No description provided for @shareTheJoy.
  ///
  /// In en, this message translates to:
  /// **'Share The Joy Of MAPCLUB!'**
  String get shareTheJoy;

  /// No description provided for @inviteFriendsAndFamily.
  ///
  /// In en, this message translates to:
  /// **'Invite Friends & Family, And Enjoy Rewards With Our Referral Program!'**
  String get inviteFriendsAndFamily;

  /// No description provided for @shareYourReferral.
  ///
  /// In en, this message translates to:
  /// **'Share Your Referral Code'**
  String get shareYourReferral;

  /// No description provided for @sendYourUniqueReferralCode.
  ///
  /// In en, this message translates to:
  /// **'Send Your Unique Referral Code And Experience As MAPCLUB Member'**
  String get sendYourUniqueReferralCode;

  /// No description provided for @userRegisterSuccessFully.
  ///
  /// In en, this message translates to:
  /// **'Registered Successfully'**
  String get userRegisterSuccessFully;

  /// No description provided for @userLoginSuccessFully.
  ///
  /// In en, this message translates to:
  /// **'Login Successfully'**
  String get userLoginSuccessFully;

  /// No description provided for @thisEmailAddressIsNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This Email Address is Already Registered.'**
  String get thisEmailAddressIsNotAvailable;

  /// No description provided for @viewBarcode.
  ///
  /// In en, this message translates to:
  /// **'View Barcode'**
  String get viewBarcode;

  /// No description provided for @hideBarcode.
  ///
  /// In en, this message translates to:
  /// **'Hide Barcode'**
  String get hideBarcode;

  /// No description provided for @viewPoints.
  ///
  /// In en, this message translates to:
  /// **'View Points'**
  String get viewPoints;

  /// No description provided for @redeemNow.
  ///
  /// In en, this message translates to:
  /// **'Redeem Now'**
  String get redeemNow;

  /// No description provided for @viewMyPoints.
  ///
  /// In en, this message translates to:
  /// **'View My Points'**
  String get viewMyPoints;

  /// No description provided for @rewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// No description provided for @levelBenefits.
  ///
  /// In en, this message translates to:
  /// **'Level Benefits'**
  String get levelBenefits;

  /// No description provided for @youDontHAveAnyRewards.
  ///
  /// In en, this message translates to:
  /// **'You don’t have any rewards yet'**
  String get youDontHAveAnyRewards;

  /// No description provided for @becameAMapClubMember.
  ///
  /// In en, this message translates to:
  /// **'Become a MAPCLUB member to\nearn points and unlock special\nrewards'**
  String get becameAMapClubMember;

  /// No description provided for @becomeAMember.
  ///
  /// In en, this message translates to:
  /// **'Become a Member'**
  String get becomeAMember;

  /// No description provided for @rewardsDetail.
  ///
  /// In en, this message translates to:
  /// **'Rewards Detail'**
  String get rewardsDetail;

  /// No description provided for @howToUse.
  ///
  /// In en, this message translates to:
  /// **'How to Use'**
  String get howToUse;

  /// No description provided for @fullNameFirstLast.
  ///
  /// In en, this message translates to:
  /// **'Full Name (First and Last Name)*'**
  String get fullNameFirstLast;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @addLine1.
  ///
  /// In en, this message translates to:
  /// **'Address Line 1*'**
  String get addLine1;

  /// No description provided for @addLine2.
  ///
  /// In en, this message translates to:
  /// **'Address Line 2 (Optional)'**
  String get addLine2;

  /// No description provided for @enterAddLine1.
  ///
  /// In en, this message translates to:
  /// **'Enter Address Line 1'**
  String get enterAddLine1;

  /// No description provided for @enterAddLine2.
  ///
  /// In en, this message translates to:
  /// **'Enter Address Line 2'**
  String get enterAddLine2;

  /// No description provided for @makeThisMyDefaultAdd.
  ///
  /// In en, this message translates to:
  /// **'Make this my default address'**
  String get makeThisMyDefaultAdd;

  /// No description provided for @province.
  ///
  /// In en, this message translates to:
  /// **'Province/Region*'**
  String get province;

  /// No description provided for @postalCode.
  ///
  /// In en, this message translates to:
  /// **'Postal Code/Zip Code'**
  String get postalCode;

  /// No description provided for @nameISRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is Required*'**
  String get nameISRequired;

  /// No description provided for @lastNameISRequired.
  ///
  /// In en, this message translates to:
  /// **'Last Name is Required*'**
  String get lastNameISRequired;

  /// No description provided for @addAddress.
  ///
  /// In en, this message translates to:
  /// **'Add Address'**
  String get addAddress;

  /// No description provided for @editAddress.
  ///
  /// In en, this message translates to:
  /// **'Edit Address'**
  String get editAddress;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @enterPostalCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Postal Code/Zip Code'**
  String get enterPostalCode;

  /// No description provided for @selectProvience.
  ///
  /// In en, this message translates to:
  /// **'Select Province/Region'**
  String get selectProvience;

  /// No description provided for @requiresProvince.
  ///
  /// In en, this message translates to:
  /// **'Province/Region Required*'**
  String get requiresProvince;

  /// No description provided for @office.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get office;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @createYourMapClubPin.
  ///
  /// In en, this message translates to:
  /// **'Create your MAPCLUB Pin'**
  String get createYourMapClubPin;

  /// No description provided for @setYourMapClubPin.
  ///
  /// In en, this message translates to:
  /// **'Set your MAPCLUB Pin'**
  String get setYourMapClubPin;

  /// No description provided for @yourMapClubPin.
  ///
  /// In en, this message translates to:
  /// **'Your MAPCLUB Pin'**
  String get yourMapClubPin;

  /// No description provided for @confirmYourMapClubPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm your MAPCLUB Pin'**
  String get confirmYourMapClubPin;

  /// No description provided for @rememberYourMapClubPinEvery.
  ///
  /// In en, this message translates to:
  /// **'Remember your MAPCLUB Pin every time you use our app.'**
  String get rememberYourMapClubPinEvery;

  /// No description provided for @eneterName.
  ///
  /// In en, this message translates to:
  /// **'Enter Full Name'**
  String get eneterName;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @countryRequired.
  ///
  /// In en, this message translates to:
  /// **'Country is Required'**
  String get countryRequired;

  /// No description provided for @cityRequired.
  ///
  /// In en, this message translates to:
  /// **'City is Required'**
  String get cityRequired;

  /// No description provided for @youDontHaveAnything.
  ///
  /// In en, this message translates to:
  /// **'You don’t have anything in\nyour wishlist yet.'**
  String get youDontHaveAnything;

  /// No description provided for @startShopping.
  ///
  /// In en, this message translates to:
  /// **'Start Shopping'**
  String get startShopping;

  /// No description provided for @byCheckingTheAgreement.
  ///
  /// In en, this message translates to:
  /// **'By checking the agreement column, you declare that you have read, understood and agreed to all the provisions of the MAPCLUB Data Agreement information above.'**
  String get byCheckingTheAgreement;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
