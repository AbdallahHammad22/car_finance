import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../data/models/car_model.dart';
import '../logic/purchase_provider.dart';
import '../widgets/payment_method_step.dart';
import '../widgets/bank_selection_step.dart';
import '../widgets/installment_plan_step.dart';
import '../widgets/review_step.dart';

class PurchaseScreen extends StatelessWidget {
  final CarModel car;

  const PurchaseScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PurchaseProvider(car: car),
      child: const _PurchaseScreenBody(),
    );
  }
}

class _PurchaseScreenBody extends StatelessWidget {
  const _PurchaseScreenBody();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PurchaseProvider>(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.startPurchase),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Custom Stepper Header
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStepIndicator(
                  context,
                  0,
                  Icons.payment,
                  provider.currentStep >= 0,
                ),
                _buildConnector(provider.currentStep >= 1),
                _buildStepIndicator(
                  context,
                  1,
                  Icons.account_balance,
                  provider.currentStep >= 1,
                ),
                _buildConnector(provider.currentStep >= 2),
                _buildStepIndicator(
                  context,
                  2,
                  Icons.calendar_today,
                  provider.currentStep >= 2,
                ),
                _buildConnector(provider.currentStep >= 3),
                _buildStepIndicator(
                  context,
                  3,
                  Icons.check_circle,
                  provider.currentStep >= 3,
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _buildCurrentStep(context, provider),
            ),
          ),
          // Navigation Buttons
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                if (provider.currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: provider.previousStep,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(l10n.back),
                    ),
                  ),
                if (provider.currentStep > 0) const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: provider.canProceed
                        ? () async {
                            if (provider.currentStep == 3) {
                              final success = await provider
                                  .submitApplication();
                              if (success && context.mounted) {
                                Navigator.pop(context); // Go back home
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.applicationSubmitted),
                                  ),
                                );
                              }
                            } else {
                              provider.nextStep();
                            }
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryRed,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      provider.currentStep == 3
                          ? l10n.submitApplication
                          : l10n.next,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStep(BuildContext context, PurchaseProvider provider) {
    switch (provider.currentStep) {
      case 0:
        return const PaymentMethodStep();
      case 1:
        return const BankSelectionStep();
      case 2:
        return const InstallmentPlanStep();
      case 3:
        return const ReviewStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStepIndicator(
    BuildContext context,
    int step,
    IconData icon,
    bool isActive,
  ) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryRed : Colors.grey[200],
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: isActive ? Colors.white : Colors.grey[400],
        size: 20,
      ),
    );
  }

  Widget _buildConnector(bool isActive) {
    return Container(
      width: 30,
      height: 2,
      color: isActive ? AppColors.primaryRed : Colors.grey[200],
    );
  }
}
