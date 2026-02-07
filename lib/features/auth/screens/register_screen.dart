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

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: const Scaffold(
        backgroundColor: Color(0xFFF9F9F9), // Light warm off-white
        body: _RegisterBody(),
      ),
    );
  }
}

class _RegisterBody extends StatelessWidget {
  const _RegisterBody();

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
                  AuthHeaderWidget(subtitle: l10n.createAccountTitle),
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
                                        : provider.errorMessage == 'passwordTooShort'
                                            ? l10n.passwordTooShort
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
                          controller: provider.registerNameController,
                          label: l10n.fullName,
                          hint: l10n.enterFullName,
                          icon: Icons.person_outline_rounded,
                        ),
                        const SizedBox(height: 20),
                        AuthTextFieldWidget(
                          controller: provider.registerEmailController,
                          label: l10n.emailAddress,
                          hint: l10n.enterEmail,
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 20),
                        AuthTextFieldWidget(
                          controller: provider.registerPhoneController,
                          label: l10n.phoneNumber,
                          hint: l10n.enterPhone,
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 20),
                        AuthTextFieldWidget(
                          controller: provider.registerPasswordController,
                          label: l10n.password,
                          hint: l10n.createPassword,
                          icon: Icons.lock_outline_rounded,
                          isPassword: true,
                          isPasswordVisible: provider.isPasswordVisible,
                          onVisibilityToggle: provider.togglePasswordVisibility,
                          helperText: l10n.passwordHelper,
                        ),
                        const SizedBox(height: 32),
                        AuthPrimaryButtonWidget(
                          text: l10n.createAccount,
                          isLoading: provider.isLoading,
                          onTap: () async {
                            final success = await provider.register();
                            if (success && context.mounted) {
                              // In a real app, maybe go to OTP or Home. Here Home.
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                Routes.home,
                                (route) => false,
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 24),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context); // Go back to Login
                          },
                          child: Text(
                            l10n.alreadyHaveAccount,
                            style: const TextStyle(
                              color: AppColors.secondaryText,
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
                      l10n.termsPolicyRegister,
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
