import 'package:flutter/material.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

import '../../../utiles/colors.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).privacyPolicy,),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
          child: SingleChildScrollView(
            child: Column(
              children: [
                RichText(
                  text: TextSpan(
                    text:
                        "The MAPCLUB Privacy Policy governs the use of personal information "
                        "collected through the www.mapclub.com website, its subdomains, and/or the MAPCLUB "
                        "Application (hereinafter referred to as the“Platform” or “MAPCLUB”). This policy is "
                        "an expression of our commitment to respect and protect the data and privacy of users (hereinafter referred to as",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      height: 1.6,
                      fontSize: 14,
                      color: AppColors.blackColor,
                    ),
                    children: [
                      TextSpan(
                        text: "“You”",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                      TextSpan(
                        text: " or ",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                      TextSpan(
                        text: "“Users”",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                      TextSpan(
                        text:
                            ") of the Platform.\n\nThis Privacy Policy (together with the Terms of Conditions and other"
                            " information displayed on the Platform) explains what types of information (including personal information) "
                            "we collect, how we use this information, with whom we share it, "
                            "and the choices you have regarding the collection, use, and disclosure of this information by us. This policy "
                            "also outlines the steps we take to protect and secure the information we have obtained. The term ",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                      TextSpan(
                        text: "“Personal Information”",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                      TextSpan(
                        text:
                            " "
                                "refers to information that can be used to identify "
                            "a User.\n\nBy clicking “Register” or logging in and/or registering using any other "
                            "method available on the Login and/or Register page on the Platform, Users represent and warrant "
                            "that all personal information you provide is accurate and valid. Users acknowledge and agree that "
                            "they have read, understood, and consented to the terms of this Privacy Policy, and therefore grant"
                            " MAPCLUB the right to obtain, collect, process, display, transmit, open, store, modify, delete, "
                            "manage, and/or use their Personal Information for the purposes outlined in this Privacy Policy.",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
