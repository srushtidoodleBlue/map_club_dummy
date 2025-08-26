import 'package:flutter/material.dart';

import '../utiles/colors.dart';

Widget circle() {
  return const Padding(
    padding: EdgeInsets.only(top: 8),
    child: CircleAvatar(
      radius: 2.3,
      backgroundColor: AppColors.darkTextColor,
    ),
  );
}