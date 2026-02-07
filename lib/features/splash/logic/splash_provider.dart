import 'package:flutter/material.dart';
import '../../../core/routing/routes.dart';

class SplashProvider extends ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Future<void> init(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;
    notifyListeners();
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, Routes.login);
    }
  }
}
