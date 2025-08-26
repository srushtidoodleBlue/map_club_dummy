import 'package:flutter/material.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

class MapClubPinCreateScreen extends StatefulWidget {
  const MapClubPinCreateScreen({super.key});

  @override
  State<MapClubPinCreateScreen> createState() => _MapClubPinCreateScreenState();
}

class _MapClubPinCreateScreenState extends State<MapClubPinCreateScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBgColor,
      appBar: BackArrowAppBar(
        title: (L10Helper.of(context).createYourMapClubPin),
      ),
      body: Container(child: Column(children: [])),
    );
  }
}
