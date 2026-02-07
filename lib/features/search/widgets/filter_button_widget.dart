import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class FilterButtonWidget extends StatelessWidget {
  const FilterButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        color: AppColors.accentTeal,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.tune, color: Colors.white),
    );
  }
}
