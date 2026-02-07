import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../logic/auth_provider.dart';
import '../widgets/auth_header_widget.dart';
import '../widgets/auth_text_field_widget.dart';
import '../widgets/auth_primary_button_widget.dart';
import '../../../../core/widgets/language_switcher_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: const Scaffold(
        backgroundColor: Color(0xFFF9F9F9), // Light warm off-white
        body: _LoginBody(),
      ),
    );
  }
}

class _LoginBody extends StatelessWidget {
  const _LoginBody();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<AuthProvider>(context);

    return SafeArea(
      child: Stack(
        children: [
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AuthHeaderWidget(subtitle: l10n.welcomeBack),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        if (provider.errorMessage != null)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            margin: const EdgeInsets.only(bottom: 20),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.red.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: Colors.red,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    provider.errorMessage == 'fillAllFields'
                                        ? l10n.fillAllFields
                                        : provider.errorMessage!,
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        AuthTextFieldWidget(
                          controller: provider.loginEmailController,
                          label: l10n.emailOrPhone,
                          hint: l10n.enterEmailOrPhone,
                          icon: Icons.person_outline_rounded,
                          helperText: l10n.weNeverShare,
                        ),
                        const SizedBox(height: 20),
                        AuthTextFieldWidget(
                          controller: provider.loginPasswordController,
                          label: l10n.password,
                          hint: l10n.enterPassword,
                          icon: Icons.lock_outline_rounded,
                          isPassword: true,
                          isPasswordVisible: provider.isPasswordVisible,
                          onVisibilityToggle: provider.togglePasswordVisibility,
                        ),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(
                                0xFF18B6A4,
                              ), // Accent teal
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              l10n.forgotPassword,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        AuthPrimaryButtonWidget(
                          text: l10n.logIn,
                          isLoading: provider.isLoading,
                          onTap: () async {
                            final success = await provider.login();
                            if (success && context.mounted) {
                              Navigator.pushReplacementNamed(
                                context,
                                Routes.home,
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.dontHaveAccount,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.secondaryText,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, Routes.register);
                          },
                          child: Text(
                            l10n.createAccount,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.primaryRed,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      l10n.termsPolicyLogin,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.secondaryText.withValues(alpha: 0.7),
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          PositionedDirectional(
            top: 20,
            end: 20,
            child: const LanguageSwitcherButton(),
          ),
        ],
      ),
    );
  }
}
