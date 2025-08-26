import 'package:flutter/material.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).aboutUs,),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
          child: SingleChildScrollView(

            child: Column(
              children: [
                CustomText(
                  "MAPCLUB is an ecosystem of retail experience with an award-winning reward program "
                      "and the ultimate fashion & lifestyle online shopping destination.\n\n"
                      "In partnership with well-known MAP (Mitra Adiperkasa), MAPCLUB aims to deliver a seamless "
                      "omnichannel customer experience across industries; Including fashion, food & beverages, "
                      "financial services, travel, consumer goods, home & living, also health and beauty.\n\n"
                      "With a reward program dealing with more than just Points, MAPCLUB offers multiple exclusive "
                      "deals using their Points which can be Earned and Redeemed for transactions and promotions "
                      "across all brands and channels, whether online, offline, or phone.\n\n"
                      "Powered by an advanced online to offline (020) technology, online shopping at MAPCLUB is a "
                      "whole new experience with real time store stock, and orders delivered to your home or "
                      "collected at selected stores with our 'Pay & Pick' service.\n\n"
                      "We also have a personalized lifestyle assistant named Milla, designed to provide tailored "
                      "assistance and recommendations just for you.\n"
                      "Enjoy our amazing online shopping and the most beneficial reward program experience.\n\n"
                      "Your new beginning starts with MAPCLUB!",
                  maxLines: 300,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
