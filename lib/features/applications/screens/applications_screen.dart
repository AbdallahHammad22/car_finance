import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../logic/applications_provider.dart';
import '../widgets/application_card_widget.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      lazy: false,
      create: (_) => ApplicationsProvider()..loadApplications(),
      child: const Scaffold(
        backgroundColor: Colors.white, // Ensure white background for the list
        body: _ApplicationsBody(),
      ),
    );
  }
}

class _ApplicationsBody extends StatelessWidget {
  const _ApplicationsBody();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
          decoration: const BoxDecoration(
            color: AppColors.darkBackground,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.myApplications,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.trackApplications,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        // List
        Expanded(
          child: Consumer<ApplicationsProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: provider.applications.length,
                itemBuilder: (context, index) {
                  return ApplicationCardWidget(
                    application: provider.applications[index],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
