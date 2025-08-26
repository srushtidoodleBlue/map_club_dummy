import 'package:get/get.dart';

class LevelBenefitsController extends GetxController {
  int selectedIndex=0;
  List benefitsLevel = [
    {"title":"Entree","isLock":false,"isTrue":true,"msg":"Great! You have passed Explorer level!"},
    {"title":"Explorer","isLock":false,"isTrue":false,"msg":"Your level valid until 31/07/2025 - 12 months after your level is unlocked."},
    {"title":"Enthusiast","isLock":false,"isTrue":false,"msg":"Your level valid until 31/07/2025 - 12 months after your level is unlocked."},
    {"title":"Esteem","isLock":true,"isTrue":false,"msg":"Your level valid until 31/07/2025 - 12 months after your level is unlocked."},
    {"title":"Elite","isLock":true,"isTrue":false,"msg":"Your level valid until 31/07/2025 - 12 months after your level is unlocked."},
    ];
}
