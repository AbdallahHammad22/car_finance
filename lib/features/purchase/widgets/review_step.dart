import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/widgets/car_image_loader.dart';
import '../logic/purchase_provider.dart';
import '../model/car_purchase_request_model.dart';

class ReviewStep extends StatelessWidget {
  const ReviewStep({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PurchaseProvider>(context);
    final l10n = AppLocalizations.of(context)!;
    final car = provider.car;
    final plan = provider.calculatedInstallmentPlan;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.reviewApplication,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 24),

          // Car Details
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              children: [
                CarImageLoader(
                  imageUrl: car.imageUrl,
                  width: 80,
                  height: 80,
                  borderRadius: BorderRadius.circular(12),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        car.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.price(car.price.toStringAsFixed(0)),
                        style: const TextStyle(
                          color: AppColors.primaryRed,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Payment Details
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRow(
                  l10n.choosePaymentMethod,
                  provider.selectedPaymentMethod == PaymentMethod.cash
                      ? l10n.cash
                      : l10n.installments,
                ),
                if (provider.selectedPaymentMethod ==
                        PaymentMethod.installments &&
                    plan != null) ...[
                  const Divider(height: 24),
                  _buildRow(l10n.bank, provider.selectedBank?.name ?? '-'),
                  const SizedBox(height: 12),
                  _buildRow(
                    l10n.downPayment,
                    l10n.price(plan.downPaymentAmount.toStringAsFixed(0)),
                  ),
                  const SizedBox(height: 12),
                  _buildRow(
                    l10n.duration,
                    '${plan.durationMonths} ${l10n.months}',
                  ),
                  const SizedBox(height: 12),
                  _buildRow(
                    l10n.monthlyInstallment,
                    l10n.price(plan.monthlyInstallment.toStringAsFixed(0)),
                    isBold: true,
                  ),
                  const SizedBox(height: 12),
                  _buildRow(
                    l10n.totalPayable,
                    l10n.price(plan.totalPayable.toStringAsFixed(0)),
                  ),
                ] else if (provider.selectedPaymentMethod ==
                    PaymentMethod.cash) ...[
                  const Divider(height: 24),
                  _buildRow(
                    l10n.totalPayable,
                    l10n.price(car.price.toStringAsFixed(0)),
                    isBold: true,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.secondaryText, fontSize: 14),
        ),
        Text(
          value,
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
