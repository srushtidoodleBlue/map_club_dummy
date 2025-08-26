import 'package:flutter/material.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:shimmer/shimmer.dart';

class CommonShimmerWidget extends StatelessWidget {
  double? height;
  double? width;
  Widget? child;

  CommonShimmerWidget({super.key, this.height, this.width,this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.white70,
        child: child!,
      ),
    );
  }
}
