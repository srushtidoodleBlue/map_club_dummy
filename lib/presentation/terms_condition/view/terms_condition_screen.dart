import 'package:flutter/material.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

class TermsConditionScreen extends StatefulWidget {
  const TermsConditionScreen({super.key});

  @override
  State<TermsConditionScreen> createState() => _TermsConditionScreenState();
}

class _TermsConditionScreenState extends State<TermsConditionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).termsAndConditions),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
        child: SingleChildScrollView(
          child: Column(
            children: [
              RichText(
                text: TextSpan(
                  text: "The website www.mapclub.com and/or the",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    fontSize: 14,
                    color: AppColors.blackColor,
                  ),

                  children: [
                    TextSpan(
                      text: " MAPCLUB ",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.6,
                      ),
                    ),
                    TextSpan(
                      text: "application (the ",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        height: 1.6,
                        fontSize: 14,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“Platform”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: ") are owned and operated by ",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "PT MAPCLUB Digital Asia",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: " (",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“MAPCLUB”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: " and ",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“MAPCLUB Digital Asia”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "collectively referred to as ",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“we”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: " or ",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“us”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text:
                          "). The terms and conditions of use for this Platform apply to "
                          "all visitors and users of the Platform (",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“you”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: ").\n\n",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text:
                          "Please read these terms and conditions carefully, "
                          "thoroughly, and in full before using our Platform services.\n\nThe terms and conditions set forth below"
                          " constitute the terms of use for the Platform and will serve as an agreement between you and us."
                          " By accessing and/or using the Platform, purchasing products or services available or sold on the "
                          "Platform (",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“Products”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "), or joining as a member (",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“Member”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text:
                          ") of the MAPCLUB Customer "
                          "Loyalty Program (",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text: "“Program”",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      text:
                          "), you acknowledge that you have understood, accepted, agreed to, "
                          "and are bound by all the terms and conditions applicable to this Platform and Program, and you "
                          "provide irrevocable consent to all such terms. If you do not agree with any part or all of these terms and "
                          "conditions, you have the right not to access and/or use the Platform.\n\nWe reserve the right to replace, modify, "
                          "suspend, or terminate all or any part of this Platform at any time or as required by applicable regulations.",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.blackColor,
                      ),
                    ),
                    TextSpan(
                      children: [
                        /// 1. Data Integrity
                        TextSpan(
                          text: "\n\n1. Data Integrity\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "Unless we find otherwise, we consider all data and information you provide us through the Platform accurate and true. "
                              "Therefore, you are responsible for updating or correcting that information and data if there are any changes.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 2. Privacy Policy
                        TextSpan(
                          text: "\n\n2. Privacy Policy\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "You agree that all personal information and data that you transmit to us through the Platform, email, telephone, and "
                              "other forms of communication can be collected, stored, and processed in accordance with our Privacy Policy. We reserve "
                              "the right to modify or update our Privacy Policy at any time and to publish the updated version on the Platform. For "
                              "more detailed information about our Privacy Policy, please refer to our Privacy Policy page.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 3. Licenses, Trademarks, and Intellectual Property Rights
                        TextSpan(
                          text:
                              "\n\n3. Licenses, Trademarks, and Intellectual Property Rights\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "a. This Platform and all content, including but not limited to text, copy, themes, designs, illustrations, photos, artwork, "
                              "and other content or materials (“Content”) contained within the Platform are owned by us, our licensors, or the content "
                              "providers, and are protected by copyright, trademark, and other intellectual property laws of Indonesia and/or other countries "
                              "(if applicable).\n"
                              "b. We do not grant or provide any rights or licenses to you. Use of the Platform does not imply or grant any rights or licenses to you.\n"
                              "c. We reserve the right to remove or stop displaying any Content on the Platform at any time, in accordance with our policies.\n"
                              "d. We strictly prohibit the misuse of Content on the Platform, including but not limited to:\n"
                              "Downloading, copying, or using Content or the Platform for the purpose of competing with the Platform, or for the benefit of vendors or third parties;\n"
                              "Modifying, distributing, disseminating, operating, publishing, uploading, licensing, manipulating, transferring, selling, or creating derivative works, "
                              "of all Content or Products taken from the Platform;\n"
                              "Posting, uploading, or spreading any materials that contain software viruses or computer files, documents, or programs designed to disrupt, destroy, or limit "
                              "the use of computer hardware or software, or to interfere with, disable, or collect information (such as system or personal data) from websites, including but "
                              "not limited to scraping or data collection techniques, spider robots, or similar tools;\n"
                              "Taking any action that may cause or potentially cause excessive or unreasonable use or load, or disrupt the performance of the Platform infrastructure.\n"
                              "e. The trademarks, logos, and service marks displayed on the Platform are owned by us, our licensors, content providers, or other third parties. You are prohibited "
                              "from using the trademarks and/or logos for any purpose, including using them on other websites without our written consent or the written consent of the third-party "
                              "owner of the trademark and/or logo.\n"
                              "f. You are also prohibited from using framing techniques to include any Content on other websites and/or from using Content from the Platform or by using \"text hidden\" "
                              "techniques without our prior written consent. All Content, including software and trademarks related to the Platform, is protected by copyright, trademark, and other "
                              "applicable laws in Indonesia and/or other countries.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        // ... continue similarly for sections 4 through 9
                      ],
                    ),

                    TextSpan(
                      children: [
                        /// 1. Data Integrity
                        TextSpan(
                          text: "\n\n1. Data Integrity\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "Unless we find otherwise, we consider all data and information you provide us through the Platform accurate and true. "
                              "Therefore, you are responsible for updating or correcting that information and data if there are any changes.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 2. Privacy Policy
                        TextSpan(
                          text: "\n\n2. Privacy Policy\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "You agree that all personal information and data that you transmit to us through the Platform, email, telephone, and other forms of communication can be collected, stored, and processed in accordance with our Privacy Policy. "
                              "We reserve the right to modify or update our Privacy Policy at any time and to publish the updated version on the Platform. "
                              "For more detailed information about our Privacy Policy, please refer to our Privacy Policy page.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 3. Licenses, Trademarks, and Intellectual Property Rights
                        TextSpan(
                          text:
                              "\n\n3. Licenses, Trademarks, and Intellectual Property Rights\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "a. This Platform and all content, including but not limited to text, copy, themes, designs, illustrations, photos, artwork, and other content or materials (“Content”) contained within the Platform are owned by us, our licensors, or the content providers, and are protected by copyright, trademark, and other intellectual property laws of Indonesia and/or other countries (if applicable).\n"
                              "b. We do not grant or provide any rights or licenses to you. Use of the Platform does not imply or grant any rights or licenses to you.\n"
                              "c. We reserve the right to remove or stop displaying any Content on the Platform at any time, in accordance with our policies.\n"
                              "d. We strictly prohibit the misuse of Content on the Platform, including but not limited to:\n"
                              "Downloading, copying, or using Content or the Platform for the purpose of competing with the Platform, or for the benefit of vendors or third parties;\n"
                              "Modifying, distributing, disseminating, operating, publishing, uploading, licensing, manipulating, transferring, selling, or creating derivative works, of all Content or Products taken from the Platform;\n"
                              "Posting, uploading, or spreading any materials that contain software viruses or computer files, documents, or programs designed to disrupt, destroy, or limit the use of computer hardware or software, or to interfere with, disable, or collect information (such as system or personal data) from websites, including but not limited to scraping or data collection techniques, spider robots, or similar tools;\n"
                              "Taking any action that may cause or potentially cause excessive or unreasonable use or load, or disrupt the performance of the Platform infrastructure.\n"
                              "e. The trademarks, logos, and service marks displayed on the Platform are owned by us, our licensors, content providers, or other third parties. You are prohibited from using the trademarks and/or logos for any purpose, including using them on other websites without our written consent or the written consent of the third-party owner of the trademark and/or logo.\n"
                              "f. You are also prohibited from using framing techniques to include any Content on other websites and/or from using Content from the Platform or by using \"text hidden\" techniques without our prior written consent. All Content, including software and trademarks related to the Platform, is protected by copyright, trademark, and other applicable laws in Indonesia and/or other countries.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 4. Objection
                        TextSpan(
                          text: "\n\n4. Objection\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "Except as expressly stated in these terms and conditions or as required by applicable law, we make no representations or warranties of any kind, express or implied, regarding anything, including but not limited to the Content and Products available on the Platform, the performance of the Platform, and/or the Products offered on the Platform. "
                              "You understand and agree that you use the Platform at your own risk. We reserve the right to limit or terminate your access to the Platform or any of its features at any time. "
                              "We do not guarantee that there will be no interruptions or errors when accessing and using the Platform, that the Platform is secure, that it is free from viruses or other harmful components, or that the information on the Platform is accurate, truthful, timely, beneficial, reliable, complete, or correct. "
                              "Furthermore, any damage to your electronic system or loss of data caused by downloading Content from the Platform is your own risk.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 5. Limitation of Liability
                        TextSpan(
                          text: "\n\n5. Limitation of Liability\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "The providers of products and services available on the Platform are independent contractors, not our agents or employees. We act as a web portal service provider that facilitates your purchase of products available and sold on the Platform. "
                              "We are not responsible for the actions, errors, omissions, statements, warranties, breaches, or damages, or any costs resulting from damages and/or losses caused by the products or any other damages.\n"
                              "You fully acknowledge, understand, and agree that the information you transmit or receive while you are a Member and/or user of the Platform is not completely secure and can be intercepted by authorized or unauthorized parties.\n"
                              "To the fullest extent permitted by law, we or our licensors, distributors, or third-party content providers shall not be liable or responsible for any loss, or damage (including but not limited to loss of money, reputation, profits, or other intangible losses) caused directly or indirectly by:\n"
                              "a. The Platform or website, application, or other source that you access through links from the Platform;\n"
                              "b. Actions we take or fail to take in connection with information or data you transmit to us;\n"
                              "c. Your membership on the Platform, including but not limited to termination or cancellation of membership;\n"
                              "d. Any products available or purchased from the Platform, including but not limited to injury, damage, or loss caused by use of the products;\n"
                              "e. Delays or inability to use the Platform, information, or products offered on the Platform;\n"
                              "f. Modification, violation, or deletion of any Content on the Platform;\n"
                              "g. Errors and losses caused by individual actions of Members;\n"
                              "h. Product quality;\n"
                              "i. Product delivery;\n"
                              "j. Intellectual property infringement;\n"
                              "k. Disputes between users or Members;\n"
                              "l. Damage to the reputation of third parties;\n"
                              "m. Misuse of products already purchased;\n"
                              "n. Viruses or other harmful software (such as bots, scripts, automation tools) due to accessing or connecting to the Platform;\n"
                              "o. Interference, bugs, errors, or inaccuracies in the Platform;\n"
                              "p. Hacking by third parties of user accounts or the Platform.\n"
                              "We or our licensors, distributors, or third-party content providers are not responsible for the behavior of Platform users.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 6. Compensation
                        TextSpan(
                          text: "\n\n6. Compensation\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "You are responsible and will indemnify us for any losses, as well as release us from any fines, penalties, obligations, and other damages arising from:\n"
                              "a. Your breach of these terms and conditions;\n"
                              "b. Your errors, misrepresentations, or negligence;\n"
                              "c. Your infringement of any third party's rights.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 7. Electronic Communications
                        TextSpan(
                          text: "\n\n7. Electronic Communications\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "You agree that all agreements, notices, and other communications sent to you electronically are legally valid and are considered to have been sent and received by you when sent to the Communication Channel you have provided to us. "
                              "We may communicate with you through mail, email, phone, SMS, the Platform, Over the Top (OTT) services such as WhatsApp, Signal, Telegram, and other channels, or through social media and/or other digital/internet (“Communication Channels”). "
                              "We may use these communication channels to inform you of the status of your Member account, notify you when you meet the requirements for a reward program, inform you of changes to the program, offer special promotions, provide information and offers that we believe may be of interest to you, and inform you of any other information that we deem necessary to communicate to you. "
                              "We will always protect your data in accordance with applicable laws in Indonesia.\n"
                              "You may choose to stop receiving information from your chosen Communication Channel at any time, through the options available on the Platform.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 8. Account
                        TextSpan(
                          text: "\n\n8. Account\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "You must register with a password and provide certain personal information to access the Platform.\n"
                              "You may be able to use your account to access/purchase other products or services that we offer or that are provided by our partners. We are not responsible for the content, functionality, security, services, or privacy policies of the websites or services on those links.\n"
                              "You are responsible for protecting your login details, including your password. If you suspect that your login details have been misused or stolen, you must inform us immediately. Any communication we receive from the Communication Channel or your login account on the Platform is considered to be sent by you unless we receive notification from you stating otherwise.\n"
                              "You can delete or close your account by requesting the account deletion process in the application on the My Account menu, ensuring that there are no unfinished transactions. Once an old account has been deleted, it cannot be activated or accessed again. All transaction data and MAPCLUB points obtained will be deleted and cannot be transferred.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),

                        /// 9. MAPCLUB Loyalty Program
                        TextSpan(
                          text: "\n\n9. MAPCLUB Loyalty Program\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              "Membership Terms\n"
                              "a. If you do not have an account and/or are not registered as a Member, you will automatically be registered as a Member so that you can use and view your MAPCLUB Points.\n"
                              "b. We reserve the right to terminate the Program at any time for any reason.\n"
                              "c. Membership is only for individuals and not for companies, charities, partnerships, or other entities.\n"
                              "d. The Program can be joined by anyone who is at least 17 (seventeen) years old.\n"
                              "e. We reserve the right to suspend or terminate membership in the Program if:\n"
                              "You violate these terms and conditions;\n"
                              "You do not use the card and/or Program account within a 24-month period;\n"
                              "You provide incomplete, inaccurate, false, or fictitious personal information;\n"
                              "You engage in fraudulent or illegal actions against us.\n"
                              "f. The card is our property and will be automatically deactivated when the Program, membership, or Member account ends.\n"
                              "g. Members can have several types of cards from MAPCLUB partners, but all cards are registered under 1 (one) Member ID.\n"
                              "h. If a Member does not use their card for 24 months, membership will be considered inactive and all accumulated MAPCLUB Points will expire.\n"
                              "i. If we cancel or terminate membership for any reason, all MAPCLUB Points of the Member will expire.\n"
                              "j. Lost or damaged physical cards must be reported to us immediately, and we will issue a digital card upon request.\n"
                              "k. Members are prohibited from reproducing the card. Actions to reproduce the card can result in legal action and loss of membership, as well as the deletion of all accumulated MAPCLUB Points.\n"
                              "l. Members are fully responsible for their membership information and card security.\n"
                              "m. Members must promptly notify us of any changes to personal information, such as name, address, mobile number, and email address, by contacting customer service at 0804-1500627 or via email at hello@mapclub.com.\n"
                              "n. Members can terminate their Program membership at any time by contacting customer service at 1500 627.\n\n"
                              "MAPCLUB Points Terms\n"
                              "You can earn MAPCLUB Points, which are customer loyalty points, by making certain transactions on our Platform or at participating offline stores (“Store”) (\"Earn MAPCLUB Points\"). You can also use your MAPCLUB Points for certain purchases on our Platform and at participating stores (\"Burn/Redeem MAPCLUB Points\"). Click here to view a list of participating stores.\n"
                              "MAPCLUB Points have an expiration period with conditions validity for 12 (twelve) months from the date the MAPCLUB Points are earned by the Member, which will expire on the last day of the 12th month.\n\n"
                              "MAPCLUB Member Level\n"
                              "MAPCLUB Level is the status of MAPCLUB members obtained through transactions calculated based on the member’s accumulated spending over the past 12 months. The benefits of the MAPCLUB level are valid for up to 12 months from the date the latest level status is obtained.\n"
                              "Accumulation member spending is categorized into 4 Levels.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.blackColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                maxLines: 600,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
