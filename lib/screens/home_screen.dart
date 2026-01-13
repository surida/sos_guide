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
      backgroundColor: const Color(0xFFFAFAFA), // Slightly off-white background
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(
              Icons.shield_outlined,
              color: AppColors.trustBlue,
              size: 28,
            ),
            const SizedBox(width: 8),
            const Text(AppStrings.appName),
          ],
        ),
        titleSpacing: 24,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              icon: const Icon(Icons.settings_outlined, size: 28),
              onPressed: () => Navigator.pushNamed(context, '/settings'),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                shape: const CircleBorder(),
                elevation: 2,
                shadowColor: Colors.black12,
              ),
            ),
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
                    Icons.error_outline_rounded,
                    size: 64,
                    color: AppColors.alertRed,
                  ),
                  const SizedBox(height: AppSizes.padding),
                  Text(
                    dataProvider.error ?? 'Unknown error',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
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

  Widget _buildContent(BuildContext context, DataProvider dataProvider) {
    final situations = dataProvider.allSituations;

    return SafeArea(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildOfflineIndicator(),
                  const SizedBox(height: 24),
                  Text(
                    '응급 상황인가요?',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: const Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '상황에 맞는 카드를 선택하세요',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: AppColors.softText),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85, // Taller cards
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final situation = situations[index];
                // Staggered Animation Wrapper
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutQuart,
                  builder: (context, value, child) {
                    return Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: Opacity(opacity: value, child: child),
                    );
                  },
                  child: SituationCard(
                    situation: situation,
                    onTap: () => _navigateToGuide(context, situation),
                  ),
                );
              }, childCount: situations.length),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 100), // Bottom padding for FAB
          ),
        ],
      ),
    );
  }

  Widget _buildOfflineIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.2)),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'Offline Ready',
            style: TextStyle(
              color: AppColors.success,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToGuide(BuildContext context, Situation situation) {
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
}
