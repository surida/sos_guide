import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/data_provider.dart';
import '../utils/constants.dart';
import '../widgets/emergency_call_button.dart';
import '../widgets/situation_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DataProvider>().loadContent();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Consumer<DataProvider>(
        builder: (context, dataProvider, child) {
          if (dataProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (dataProvider.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppColors.alertRed,
                  ),
                  const SizedBox(height: AppSizes.padding),
                  Text(
                    dataProvider.error ?? 'Unknown error',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSizes.padding),
                  ElevatedButton(
                    onPressed: () => dataProvider.loadContent(),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(120, 48),
                    ),
                    child: const Text('다시 시도'),
                  ),
                ],
              ),
            );
          }

          return _buildContent(context, dataProvider);
        },
      ),
      floatingActionButton: const EmergencyCallButton(),
    );
  }

  Widget _buildEmergencyButton(BuildContext context) {
    // Legacy button - kept for reference if needed, but unused in new design
    // Use FloatingActionButton instead
    return const SizedBox.shrink();
  }

  Widget _buildContent(BuildContext context, DataProvider dataProvider) {
    final situations = dataProvider.allSituations;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildOfflineIndicator(),
                  const SizedBox(height: AppSizes.paddingLarge),
                  Text(
                    AppStrings.whatIsEmergency,
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  const SizedBox(height: AppSizes.padding),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.padding),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSizes.padding,
                mainAxisSpacing: AppSizes.padding,
                childAspectRatio: 1.0,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final situation = situations[index];
                return SituationCard(
                  situation: situation,
                  onTap: () => _navigateToGuide(context, situation),
                );
              }, childCount: situations.length),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: AppSizes.paddingLarge),
          ),
        ],
      ),
    );
  }

  Widget _buildOfflineIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, color: AppColors.success, size: 16),
          SizedBox(width: 6),
          Text(
            AppStrings.offlineModeActive,
            style: TextStyle(
              color: AppColors.success,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToGuide(BuildContext context, Situation situation) {
    // Route specialized guides to dedicated screens
    if (situation.id == 's_cpr') {
      Navigator.pushNamed(context, '/cpr_guide');
    } else if (situation.id == 's_choking') {
      Navigator.pushNamed(context, '/choking_selection');
    } else if (situation.id == 's_bleeding') {
      Navigator.pushNamed(context, '/bleeding_selection');
    } else if (situation.id == 's_seizure') {
      Navigator.pushNamed(context, '/seizure_guide');
    } else {
      Navigator.pushNamed(context, '/guide', arguments: situation);
    }
  }

  void _makeEmergencyCall() {
    // Will be implemented with url_launcher in M3
  }
}
