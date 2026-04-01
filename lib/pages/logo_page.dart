import 'package:flutter/material.dart';
import '../widgets/asset_fallback.dart';
import '../main.dart'; 

class LogoPage extends StatelessWidget {
  const LogoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const AuthWrapper()),
            );
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 140,
                child: AssetImageWithFallback(
                  assetPath: 'assets/images/logo.jpeg',
                  fit: BoxFit.contain,
                  height: 140,
                  fallback: const FlutterLogo(size: 140),
                ),
              ),
              const SizedBox(height: 20),
              const SizedBox(height: 12),
              
            ],
          ),
        ),
      ),
    );
  }
}
