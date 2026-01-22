import 'package:flutter/material.dart';

class SplashController with ChangeNotifier {
  Future<void> init(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }
}
