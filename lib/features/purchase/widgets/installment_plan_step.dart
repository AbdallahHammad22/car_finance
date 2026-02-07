import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../logic/purchase_provider.dart';

class InstallmentPlanStep extends StatelessWidget {
  const InstallmentPlanStep({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PurchaseProvider>(context);
    final l10n = AppLocalizations.of(context)!;
    final plan = provider.calculatedInstallmentPlan;

    if (plan == null) return const SizedBox.shrink();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.installmentPlan,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 24),

          // Duration Selection
          Text(
            '${l10n.duration} (${l10n.months})',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 50,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: provider.durationOptions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final months = provider.durationOptions[index];
                final isSelected = months == provider.selectedDurationMonths;
                return ChoiceChip(
                  label: Text('$months ${l10n.months}'),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected)
                      provider.updateInstallmentPlan(months: months);
                  },
                  selectedColor: AppColors.primaryRed,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textDark,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // Down Payment Slider
          Text(
            '${l10n.downPayment} (${provider.downPaymentPercentage.toStringAsFixed(0)}%)',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.price(provider.downPaymentAmount.toStringAsFixed(0)),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          Slider(
            value: provider.downPaymentPercentage,
            min: 10,
            max: 80,
            divisions: 14, // 10, 15, 20... 80
            activeColor: AppColors.primaryRed,
            label: '${provider.downPaymentPercentage.round()}%',
            onChanged: (value) {
              provider.updateInstallmentPlan(percentage: value);
            },
          ),

          const SizedBox(height: 32),

          // Summary Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.textDark,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _buildSummaryRow(
                  l10n.monthlyInstallment,
                  l10n.price(plan.monthlyInstallment.toStringAsFixed(0)),
                  isLarge: true,
                ),
                const Divider(color: Colors.white24, height: 32),
                _buildSummaryRow(
                  l10n.totalPayable,
                  l10n.price(plan.totalPayable.toStringAsFixed(0)),
                ),
                const SizedBox(height: 12),
                _buildSummaryRow(l10n.apr, '${plan.apr}%'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isLarge = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.white70, fontSize: isLarge ? 16 : 14),
        ),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: isLarge ? 24 : 16,
            fontWeight: isLarge ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
