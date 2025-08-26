import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/strings.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';
import '../widgets/custom_function.dart';

class AppValidators {
  static final AppValidators _instance = AppValidators._internal();

  factory AppValidators() {
    return _instance;
  }

  AppValidators._internal();

  static String? validateName(String? value, String message, {int min = 2, int max = 50}) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }

    final trimmed = value.trim();

    // Allows letters (including accented letters), spaces, hyphens, and apostrophes
    final nameRegex = RegExp(r"^[A-Za-zÀ-ÖØ-öø-ÿĀ-žḀ-ỿ\s'-]+$");

    if (!nameRegex.hasMatch(trimmed)) {
      return L10Helper.of(Get.context!).nameCanOnly;
    }

    if (trimmed.length < min || trimmed.length > max) {
      return "Name must be between $min and $max characters.";
    }

    return null; // valid
  }


  static String? emailValidator(String? val) {
    if (val != null && val.isNotEmpty) {
      if (!RegExp(
              r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
          .hasMatch(val)) {
        return L10Helper.of(Get.context!).emailIsInvalid;
      }
      return null;
    }
    return "${L10Helper.of(Get.context!).emailIsRequired}*";
  }

  static String? passwordValidator(String? val) {
    if (val != null && val.isNotEmpty) {
      if (val.length < 8) {
        print('in if...');
        return L10Helper.of(Get.context!).passwordMustBe8Chars;
      }
      else if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?#&])[A-Za-z\d@$!%*?#&]{8,}$').hasMatch(val)) {
        print('i else if...');
        return L10Helper.of(Get.context!).passwordRequirements;
      }
      return null;
    }
    print('in out....');
    return "${L10Helper.of(Get.context!).passwordIsRequired}*";
  }

  static String? confirmPasswordValidator(String? val, String? password) {
    if (val != null && val.isNotEmpty) {
      if (val != password) {
        return L10Helper.of(Get.context!).passwordDoNotMatch;
      }
      return null;
    }
    return L10Helper.of(Get.context!).confirmPasswordIsRequired;
  }

  static String? emptyValidation(String? val, String message) {
    if (val == null || val.isEmpty) {
      String formattedMessage = capitalizeFirstLetter(message);

      return "$formattedMessage ${L10Helper.of(Get.context!).isRequired}*";
      //"${AppLocalizations.of(Get.context!)!.pleaseEnter} $message";
    } else {
      return null;
    }
  }
  static String? ageValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10Helper.of(Get.context!).dateOfBirtRequired;
    }

    try {
      // Parse date from dd/MM/yyyy format
      final parts = value.trim().split('/');
      if (parts.length != 3) return L10Helper.of(Get.context!).invalidDateFormat;

      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      final dob = DateTime(year, month, day);
      final today = DateTime.now();

      final age = today.year - dob.year -
          ((today.month < dob.month || (today.month == dob.month && today.day < dob.day)) ? 1 : 0);

      if (age < 18) {
        return L10Helper.of(Get.context!).youMustBeAtleast;
      }
    } catch (e) {
      return L10Helper.of(Get.context!).invalidDateFormat;
    }

    return null;
  }


  // static String? emailOrPhoneValidator(String? val) {
  //   if (val != null && val.isNotEmpty) {
  //     if (!RegExp(r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
  //         .hasMatch(val) && (val.length>10 && val.length<15)) {
  //       return AppLocalizations.of(Get.context!)!.enterValidPhoneOrEmail;
  //     }
  //     return null;
  //   }
  //   return AppLocalizations.of(Get.context!)!.enterPhoneOrEmail;
  // }

  // static String? validateMobile(String value) {
  //   if (value.isEmpty) {
  //     return L10Helper.of(Get.context!).mobileNumberIsRequired;
  //   } else if ((value.length<10))
  //   {
  //     return L10Helper.of(Get.context!).mobileNumberIsInvalid;
  //   }
  //   return null;
  // }
  static String? validateMobile({String value="", String? countryCode}) {
    if (value!.isEmpty) {
      return L10Helper.of(Get.context!).mobileNumberIsRequired;
    }

    try {
      final parsed = PhoneNumber.parse(
        value,
        destinationCountry: IsoCode.values.firstWhere(
          (code) => code.name == countryCode!.toUpperCase(),
          orElse: () => IsoCode.IN, // fallback to India
        ),
      );

      if (!parsed.isValid()) {
        return L10Helper.of(Get.context!).mobileNumberIsInvalid;
      }
    } catch (_) {
      return L10Helper.of(Get.context!).mobileNumberIsInvalid;
    }

    return null;
  }

  static String? validateOtp(String value) {
    if (value.isEmpty) {
      return 'OTP is required';
    }
  else  if (value.length<4) {
      return '4 digits OTP is required';
    }
    else if (!RegExp(r'^\d+$').hasMatch(value)) {
      return 'OTP must be digits only';
    }
    return null;
  }
}
