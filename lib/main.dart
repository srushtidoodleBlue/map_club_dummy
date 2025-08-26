import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:sizer/sizer.dart';
import 'common_controller/lannguage_controller.dart';
import 'l10n/app_localizations.dart';
import 'splash_screen/view/splash_screen.dart';
import 'utiles/theme.dart';

GetStorage localStorage = GetStorage('localStorage');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ✅ This is essential

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await GetStorage.init('localStorage');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final LanguageController languageController = Get.put(LanguageController());
    return GetBuilder<LanguageController>(
      id: 'changeLanguage',
      builder: (controller) {
        return Sizer(
          builder: (context, orientation, deviceType) {
            return GetMaterialApp(
              debugShowCheckedModeBanner: false,
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: [Locale('en'), Locale('hi')],
              locale: languageController.selectedLocale,
              // Default locale
              title: '',
              theme: AppTheme.lightTheme,
              // apply light theme
              darkTheme: AppTheme.lightTheme,
              // optional dark theme
              themeMode: ThemeMode.light,
              home:
                  //LoginScreen(),
                  //  DashBoardScreen());
                  SplashScreen(),
            );
          },
        );
      },
    );
  }
}
