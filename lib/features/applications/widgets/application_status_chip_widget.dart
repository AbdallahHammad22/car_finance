import 'package:flutter/material.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../model/application_model.dart';

class ApplicationStatusChipWidget extends StatelessWidget {
  final ApplicationStatus status;

  const ApplicationStatusChipWidget({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color iconColor;
    String label;
    IconData icon;

    final l10n = AppLocalizations.of(context)!;

    switch (status) {
      case ApplicationStatus.pending:
        backgroundColor = const Color(0xFFFFF3E0); // Soft orange
        iconColor = const Color(0xFFFF9800);
        label = l10n.statusPending;
        icon = Icons.access_time_rounded;
        break;
      case ApplicationStatus.approved:
        backgroundColor = const Color(0xFFE8F5E9); // Soft green
        iconColor = const Color(0xFF4CAF50);
        label = l10n.statusApproved;
        icon = Icons.check_circle_outline_rounded;
        break;
      case ApplicationStatus.rejected:
        backgroundColor = const Color(0xFFFFEBEE); // Soft red
        iconColor = const Color(0xFFF44336);
        label = l10n.statusRejected;
        icon = Icons.cancel_outlined;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: iconColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
