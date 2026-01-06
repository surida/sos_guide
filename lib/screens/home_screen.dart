import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/data_provider.dart';
import '../utils/constants.dart';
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
          _buildEmergencyButton(context),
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
    );
  }

  Widget _buildEmergencyButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ElevatedButton.icon(
        onPressed: () => _showEmergencyCallDialog(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.alertRed,
          foregroundColor: AppColors.medicalWhite,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          minimumSize: const Size(0, 36),
        ),
        icon: const Icon(Icons.phone, size: 18),
        label: const Text('119', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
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
    Navigator.pushNamed(context, '/guide', arguments: situation);
  }

  void _showEmergencyCallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('119 신고'),
        content: const Text('119에 전화를 거시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _makeEmergencyCall();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.alertRed,
            ),
            child: const Text('전화하기'),
          ),
        ],
      ),
    );
  }

  void _makeEmergencyCall() {
    // Will be implemented with url_launcher in M3
  }
}
