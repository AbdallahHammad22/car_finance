import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../logic/home_provider.dart';
import '../widgets/car_card.dart';
import '../widgets/home_header.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/section_header.dart';
import '../widgets/wallet_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      lazy: false,
      create: (_) => HomeProvider()..loadData(),
      child: const Scaffold(backgroundColor: Colors.white, body: _HomeBody()),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Header Area with Dark Background
          Container(
            color: AppColors.darkBackground,
            child: const Column(
              children: [
                HomeHeader(),
                SizedBox(height: 20), // Spacing before wallet card if separate
              ],
            ),
          ),
          // Content overlapping or following
          Transform.translate(
            offset: const Offset(
              0,
              -30,
            ), // Pull up to overlap slightly if desired, or just 0
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const WalletCard(),
                  const SizedBox(height: 24),
                  const HomeSearchBar(),
                  const SizedBox(height: 24),
                  // Featured Cars
                  SectionHeader(
                    title: AppLocalizations.of(context)!.featuredNewCars,
                    onSeeAll: () {},
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 240,
                    child: Consumer<HomeProvider>(
                      builder: (context, provider, child) {
                        if (provider.isLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.featuredCars.length,
                          itemBuilder: (context, index) {
                            return CarCard(car: provider.featuredCars[index]);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Popular Models
                  SectionHeader(
                    title: AppLocalizations.of(context)!.popularModels,
                    onSeeAll: () {},
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 240,
                    child: Consumer<HomeProvider>(
                      builder: (context, provider, child) {
                        if (provider.isLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.popularCars.length,
                          itemBuilder: (context, index) {
                            return CarCard(car: provider.popularCars[index]);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
