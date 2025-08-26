import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_loader.dart';

class CustomCachedNetwork extends StatefulWidget {
  final String? imageUrl;
  final BoxFit? boxFit;
  final Color? color;
  final double? borderRadius;
  final double? width;
  final double? height;
  final Widget? errorWidget;
  final Widget? placeholder;

  const CustomCachedNetwork({
    super.key,
    this.imageUrl,
    this.boxFit,
    this.color,
    this.borderRadius,
    this.width,
    this.height,
    this.errorWidget,
    this.placeholder,
  });

  @override
  State<CustomCachedNetwork> createState() => _CustomCachedNetworkState();
}

class _CustomCachedNetworkState extends State<CustomCachedNetwork> {
  bool _isLoading = true;
  bool _isError = false;
  File? _file;
  bool _isSvg = false;

  @override
  void initState() {
    super.initState();
    print('image.url........ ${widget.imageUrl}');
    _loadImage();
  }

  Future<void> _loadImage() async {
    if (widget.imageUrl == null || widget.imageUrl!.isEmpty) {
      setState(() {
        _isError = true;
        _isLoading = false;
      });
      return;
    }

    try {
      String url = widget.imageUrl!.trim();

      // Fix missing scheme
      if (url.startsWith("//")) {
        url = "https:$url";
      } else if (!url.startsWith("http")) {
        url = "https://$url";
      }

      _isSvg = url.toLowerCase().endsWith(".svg");

      // Attempt to get image from cache or download if not cached
      final cachedFile = await DefaultCacheManager().getSingleFile(url);

      setState(() {
        _file = cachedFile;
        _isError = false;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading image: $e');
      setState(() {
        _isError = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return widget.placeholder ??
          SizedBox(
            width: widget.width ?? 40,
            height: widget.height ?? 40,
            child: Center(child: CustomLoader()),
          );
    }

    if (_isError || _file == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: widget.errorWidget ??
            Image.asset(AppAssets.mapClub, color: AppColors.textColor.withOpacity(0.6)),
      );

    }

    final borderRadius = BorderRadius.circular(widget.borderRadius ?? 0.0);

    return ClipRRect(
      borderRadius: borderRadius,
      child: _isSvg
          ? SvgPicture.file(
              _file!,
              width: widget.width,
              height: widget.height,
              fit: widget.boxFit ?? BoxFit.contain,
              colorFilter: widget.color != null
                  ? ColorFilter.mode(widget.color!, BlendMode.srcIn)
                  : null,
            )
          : Image.file(
              _file!,
              width: widget.width,
              height: widget.height,
              fit: widget.boxFit ?? BoxFit.cover,
              color: widget.color,
            ),
    );
  }
}
