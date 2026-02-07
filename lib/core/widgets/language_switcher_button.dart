import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../localization/localization_provider.dart';
import '../theme/app_colors.dart';

class LanguageSwitcherButton extends StatelessWidget {
  const LanguageSwitcherButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocalizationProvider>(
      builder: (context, provider, child) {
        final isEnglish = provider.locale.languageCode == 'en';
        return TextButton.icon(
          onPressed: () => provider.toggleLocale(),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primaryRed,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: AppColors.primaryRed.withValues(alpha: 0.1)),
            ),
            backgroundColor: AppColors.primaryRed.withValues(alpha: 0.05),
          ),
          icon: const Icon(Icons.language, size: 20),
          label: Text(
            isEnglish ? 'العربية' : 'English',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        );
      },
    );
  }
}
