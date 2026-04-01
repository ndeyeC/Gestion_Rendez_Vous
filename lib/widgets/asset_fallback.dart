import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AssetImageWithFallback extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final Widget? fallback;

  const AssetImageWithFallback({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit,
    this.fallback,
  });

  Future<bool> _exists(BuildContext context) async {
    try {
      await rootBundle.load(assetPath);
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _exists(context),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return SizedBox(width: width, height: height);
        }
        if (snap.hasData && snap.data == true) {
          return Image.asset(assetPath, width: width, height: height, fit: fit);
        }
        return fallback ?? FlutterLogo(size: height ?? 48);
      },
    );
  }
}
