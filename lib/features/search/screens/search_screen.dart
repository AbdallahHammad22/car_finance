import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../logic/search_provider.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/filter_button_widget.dart';
import '../widgets/car_vertical_card_widget.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      lazy: false,
      create: (_) => SearchProvider()..loadData(),
      child: const Scaffold(backgroundColor: Colors.white, body: _SearchBody()),
    );
  }
}

class _SearchBody extends StatelessWidget {
  const _SearchBody();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
          decoration: const BoxDecoration(
            color: AppColors.darkBackground,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.exploreCars,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: SearchBarWidget(
                      onChanged: (query) {
                        context.read<SearchProvider>().search(query);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  const FilterButtonWidget(),
                ],
              ),
            ],
          ),
        ),
        // List
        Expanded(
          child: Consumer<SearchProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: provider.cars.length,
                itemBuilder: (context, index) {
                  return CarVerticalCardWidget(car: provider.cars[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
