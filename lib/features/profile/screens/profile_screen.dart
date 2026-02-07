import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../logic/profile_provider.dart';
import '../widgets/profile_header_widget.dart';
import '../widgets/contact_info_card_widget.dart';
import '../widgets/settings_item_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileProvider(),
      child: const Scaffold(
        backgroundColor: Color(0xFFF9F9F9),
        body: _ProfileBody(),
      ),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Consumer<ProfileProvider>(
            builder: (context, provider, child) {
              return ProfileHeaderWidget(userProfile: provider.userProfile);
            },
          ),
          Consumer<ProfileProvider>(
            builder: (context, provider, child) {
              return ContactInfoCardWidget(userProfile: provider.userProfile);
            },
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Consumer<ProfileProvider>(
              builder: (context, provider, child) {
                final l10n = AppLocalizations.of(context)!;
                return Column(
                  children: [
                    SettingsItemWidget(
                      icon: Icons.person_outline_rounded,
                      title: l10n.accountSettings,
                      onTap: () {},
                    ),
                    SettingsItemWidget(
                      icon: Icons.notifications_outlined,
                      title: l10n.notifications,
                      onTap: () {},
                      trailing: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryRed,
                          shape: BoxShape.circle,
                        ),
                        child: const Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SettingsItemWidget(
                      icon: Icons.language_outlined,
                      title: l10n.changeLanguage,
                      onTap: () => provider.toggleLanguage(context),
                    ),
                    SettingsItemWidget(
                      icon: Icons.credit_card_outlined,
                      title: l10n.paymentMethods,
                      onTap: () {},
                    ),
                    SettingsItemWidget(
                      icon: Icons.help_outline_rounded,
                      title: l10n.helpSupport,
                      onTap: () {},
                    ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // Logout logic
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primaryRed),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Consumer<ProfileProvider>(
                  builder: (context, provider, child) {
                    return Text(
                      AppLocalizations.of(context)!.logOut,
                      style: const TextStyle(
                        color: AppColors.primaryRed,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Consumer<ProfileProvider>(
              builder: (context, provider, child) {
                return Text(
                  '${AppLocalizations.of(context)!.version} 1.0.0 © 2024 CarFinance',
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 12,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
