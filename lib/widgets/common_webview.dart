import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'custom_loader.dart';

class CommonWebview extends StatefulWidget {
  final String? url;
  final String? title;

  const CommonWebview({super.key, this.url, this.title});

  @override
  State<CommonWebview> createState() => _CommonWebviewState();
}

class _CommonWebviewState extends State<CommonWebview> {
  late WebViewController controller;
  bool isLoading = true; // <-- loader flag

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: BackArrowAppBar(title: widget.title),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: WebViewWidget(controller: controller),
          ),

          // Loader overlay
          if (isLoading)
            Container(
              height: Get.height,
              width: Get.width,
              color: AppColors.whiteColor,
              child: Center(
                child: CustomLoader(),
              ),
            ),
        ],
      ),
    );
  }
}
