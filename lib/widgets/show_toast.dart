import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

import '../utiles/colors.dart';

void showToast(int error, {required String msg, required BuildContext? context}) {
  final overlay = Overlay.of(context ?? Get.context!);
  late OverlayEntry overlayEntry; // Declare first

  overlayEntry = OverlayEntry(
    builder: (context) => Positioned(
      top: 100,
      left: 16,
      right: 16,
      child: SlideInToast(
        message: msg!,
        error: error,
        onClose: () => overlayEntry.remove(),
      ),
    ),
  );

  overlay.insert(overlayEntry);
  // Fluttertoast.showToast(
  //   msg: msg!,
  //   toastLength: Toast.LENGTH_SHORT,
  //   gravity: ToastGravity.SNACKBAR,
  //   timeInSecForIosWeb: 3,
  //   backgroundColor: (error == 1) ? AppColors.lightRedColor : AppColors.green,
  //   textColor:(error == 1) ? AppColors.themeColor:AppColors.whiteColor,
  //   fontSize: 12,
  // );
}

class SlideInToast extends StatefulWidget {
  final String message;
  final int error;
  final VoidCallback? onClose;

  const SlideInToast({
    Key? key,
    required this.message,
    required this.error,
    this.onClose,
  }) : super(key: key);

  @override
  State<SlideInToast> createState() => _SlideInToastState();
}

class _SlideInToastState extends State<SlideInToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0), // Start from right
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();

    // Auto dismiss after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _controller.reverse().then((_) {
          widget.onClose?.call();
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation,
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.2),
                offset: Offset(0, 3),
                blurRadius: 4,
              ),
            ],
            color: (widget.error == 1)
                ? AppColors.lightRedColor
                : Color(0xFFA0D464), // green shade
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: CustomText(
                  widget.message,
                  fontSize: 14,
                  maxLines: 4,
                  fontWeight: FontWeight.w500,
                ),
              ),
              GestureDetector(
                onTap: () {
                  _controller.reverse().then((_) {
                    widget.onClose?.call();
                  });
                },
                child: const Icon(Icons.close, size: 20, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
