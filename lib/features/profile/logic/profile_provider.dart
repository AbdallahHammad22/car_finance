import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/localization_provider.dart';
import '../model/user_profile_model.dart';

class ProfileProvider extends ChangeNotifier {
  final UserProfileModel _userProfile = const UserProfileModel(
    name: 'Mohamed Ahmed',
    email: 'mohamed.ahmed@example.com',
    phone: '+20 123 456 7890',
    memberSince: 'Jan 2024',
  );

  UserProfileModel get userProfile => _userProfile;

  void toggleLanguage(BuildContext context) {
    Provider.of<LocalizationProvider>(context, listen: false).toggleLocale();
  }

  void logout(BuildContext context) {
    // Implement logout logic
  }
}
