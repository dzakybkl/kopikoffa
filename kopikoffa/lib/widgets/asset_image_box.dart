import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum AssetPlaceholderStyle { logo, banner, menu }

class AssetImageBox extends StatelessWidget {
  const AssetImageBox({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
    this.placeholder = AssetPlaceholderStyle.menu,
  });

  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final AssetPlaceholderStyle placeholder;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      // TODO ASSET: Masukkan file gambar [nama_file] ke folder kopikoffa/assets/images/
      child: Image.asset(
        assetPath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
          return _AssetPlaceholder(
            style: placeholder,
            width: width,
            height: height,
          );
        },
      ),
    );
  }
}

class _AssetPlaceholder extends StatelessWidget {
  const _AssetPlaceholder({
    required this.style,
    this.width,
    this.height,
  });

  final AssetPlaceholderStyle style;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case AssetPlaceholderStyle.logo:
        return Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            color: AppColors.roastBrown,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: FractionallySizedBox(
            widthFactor: 0.55,
            heightFactor: 0.55,
            child: FittedBox(
              fit: BoxFit.contain,
              child: Icon(Icons.coffee, color: AppColors.creamSurface),
            ),
          ),
        );
      case AssetPlaceholderStyle.banner:
        return Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[AppColors.espressoDark, AppColors.roastBrown],
            ),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.local_cafe,
            color: Color(0x66FAF6F0),
            size: 56,
          ),
        );
      case AssetPlaceholderStyle.menu:
        return Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[AppColors.creamSurface, AppColors.warmLatte],
            ),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.coffee,
            color: AppColors.roastBrown,
            size: 40,
          ),
        );
    }
  }
}
