import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/transaction/controller/transaction_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../const/app_constant.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_app_bar.dart';

class AllTransactionScreen extends StatefulWidget {
  const AllTransactionScreen({super.key});

  @override
  AllTransactionScreenState createState() => AllTransactionScreenState();
}

class AllTransactionScreenState extends State<AllTransactionScreen>
    with TickerProviderStateMixin {
  TabController? _tabController;
  TabController? _tabController1;
  TransactionController controller = Get.put(TransactionController());

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController1 = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    _tabController1?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).allTransaction),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            TabBar(
              padding: EdgeInsets.zero,
              unselectedLabelColor: AppColors.hintColor,
              dividerColor: AppColors.dividerColor,
              indicatorAnimation: TabIndicatorAnimation.linear,
              labelPadding: const EdgeInsets.symmetric(horizontal: 10),
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: EdgeInsets.zero,
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                fontFamily: AppConstant.dmSans,
              ),
              labelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                fontFamily: AppConstant.dmSans,
              ),
              controller: _tabController,
              tabs: [
                tabs(name: L10Helper.of(context).onlineOrders),
                tabs(name: L10Helper.of(context).offLineTransaction),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [onlineOrders(), offlineTrackers()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tabs({String? name}) => Tab(text: name);

  Widget onlineOrders() {
    return Column(
      children: [
        TabBar(
          padding: EdgeInsets.zero,
          unselectedLabelColor: AppColors.hintColor,
          dividerColor: AppColors.dividerColor,
          indicatorAnimation: TabIndicatorAnimation.linear,
          labelPadding: const EdgeInsets.symmetric(horizontal: 10),
          indicatorSize: TabBarIndicatorSize.tab,
          indicatorPadding: EdgeInsets.zero,
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            fontFamily: AppConstant.dmSans,
          ),
          labelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            fontFamily: AppConstant.dmSans,
          ),
          controller: _tabController1,
          tabs: [
            tabs(name: L10Helper.of(context).all),
            tabs(name: L10Helper.of(context).toPay),
            tabs(name: L10Helper.of(context).toShip),
          ],
        ),
        SizedBox(height: 20),
        Expanded(
          child: TabBarView(
            controller: _tabController1,
            children: [
              Container(
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 24);
                  },
                  itemCount: controller.transactionList.length,
                  itemBuilder: (context, index) {
                    Map data = controller.transactionList[index];
                    return shippedContainer(data);
                  },
                ),
              ),
              Container(),
              Container(),
            ],
          ),
        ),
      ],
    );
  }

  Widget shippedContainer(Map data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomText(
              data['status'],
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(width: 8),
            (data['status'] == "Shipped")
                ? Image.asset(AppAssets.shipped, width: 18, height: 18)
                : Image.asset(AppAssets.delivered, height: 18, width: 18),
          ],
        ),
        SizedBox(height: 12),
        CustomText(
          (data['status'] == "Shipped")
              ? "${L10Helper.of(context).expected} On ${data['date']}"
              : "${L10Helper.of(context).delivered} On ${data['date']}",
          color: AppColors.textColor,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 12),
        Container(
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 3,
                offset: Offset(0, 3),
              ),
            ],
            border: Border.all(color: AppColors.lightBorderColorColor),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  "assets/static/img_product_bg.png",
                  width: 48,
                  height: 63,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "Mango",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 4),
                    CustomText(
                      "Elegant Full Length Strapless Jumpsuit",
                      maxLines: 4,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: 7),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomText(
                          "Size: L",
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                        SizedBox(width: 10),
                        CustomText(
                          "Qty: 1",
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                        SizedBox(width: 24),
                        CustomText(
                          "Rp890.000",
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10),
              Image.asset(
                AppAssets.arrowNextSharp,
                color: Color(0xFF434343),
                height: 13,
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
        (data['status'] == "Shipped")
            ? CustomButton(
                text: L10Helper.of(context).trackOrder,
                onPressed: () {},
                color: AppColors.whiteColor,
                borderColor: AppColors.themeColor,
                textColor: AppColors.themeColor,
                isBorder: true,
                width: 125,
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomButton(
                    text: L10Helper.of(context).buyAgain,
                    onPressed: () {},
                    width: 98,
                  ),
                  CustomButton(
                    text: L10Helper.of(context).requestReturn,
                    onPressed: () {},
                    width: 140,
                    color: AppColors.whiteColor,
                    borderColor: AppColors.themeColor,
                    textColor: AppColors.themeColor,
                    isBorder: true,
                  ),
                  CustomButton(
                    text: L10Helper.of(context).rate,
                    onPressed: () {},
                    width: 60,
                    color: AppColors.whiteColor,
                    borderColor: AppColors.themeColor,
                    textColor: AppColors.themeColor,
                    isBorder: true,
                  ),
                ],
              ),
      ],
    );
  }

  Widget offlineTrackers() {
    return Container(
      child: ListView.separated(
        itemCount: 20,
        separatorBuilder: (context, index) {
          return SizedBox(height: 16);
        },
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(7),
            ),
            height: 147,

            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "13 June 2025",
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xFF101828),
                ),

                SizedBox(height: 12),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFFEAECF0)),
                    color: Color(0xFFF9FAFB),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomText(
                          "Earn Daily Foodhall Istana Sahid Sudirman Jakarta"
                              .toUpperCase(),
                          fontSize: 14,
                          maxLines: 3,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 18),
                      CustomText(
                        "+25",
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xFF43C311),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.only(left: 5, right: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.dialog(
                            Dialog(
                              child: Container(

                                padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Align(
                                        alignment: Alignment.topRight,
                                        child: InkWell(
                                          hoverColor: AppColors.transparentColor,
                                            focusColor: AppColors.transparentColor,
                                            splashColor: AppColors.transparentColor,
                                            onTap: (){
                                              Get.back();

                                            },
                                            child: Image.asset(AppAssets.closeIcon,height: 10,))),
                                    SizedBox(height: 2,),
                                    CustomText(
                                      L10Helper.of(context).viewReceipt,
                                      color: Color(0xFF0F2851),
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                    ),
                                    Container( height: 100,)
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        child: CustomText(
                          L10Helper.of(context).viewReceipt,
                          height: 1,
                          color: AppColors.themeColor,
                          fontWeight: FontWeight.w700,
                          textDecoration: TextDecoration.underline,
                        ),
                      ),
                      Image.asset(
                        AppAssets.arrowNextSharp,
                        height: 12,
                        color: Color(0xFF434343),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
