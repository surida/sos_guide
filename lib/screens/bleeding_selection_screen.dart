import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';
import 'bleeding_guide_screen.dart';

class BleedingSelectionScreen extends StatelessWidget {
  const BleedingSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.calmGrey,
      appBar: AppBar(
        title: const Text('지혈 응급처치'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () => _call119(context),
              icon: const Icon(Icons.phone_in_talk, size: 18),
              label: const Text(
                '119',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.alertRed,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                minimumSize: const Size(0, 0),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '어떤 출혈인가요?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textBlack,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '출혈 유형에 따라 처치법이 다릅니다',
                style: TextStyle(fontSize: 16, color: AppColors.softText),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  children: [
                    _buildSelectionCard(
                      context,
                      title: '일반 외상 출혈',
                      subtitle: '팔, 다리 등 일반적인 상처 출혈',
                      icon: Icons.healing,
                      mode: BleedingMode.general,
                      color: AppColors.bleedingRed,
                    ),
                    const SizedBox(height: 16),
                    _buildSelectionCard(
                      context,
                      title: '대량 / 동맥 출혈',
                      subtitle: '심각한 출혈, 지혈대 사용 등',
                      icon: Icons.warning_amber,
                      mode: BleedingMode.severe,
                      color: AppColors.alertCrimson,
                    ),
                    const SizedBox(height: 16),
                    _buildSelectionCard(
                      context,
                      title: '코피 (비출혈)',
                      subtitle: '코에서 피가 나는 경우',
                      icon: Icons.face,
                      mode: BleedingMode.nosebleed,
                      color: AppColors.cautionOrange,
                    ),
                    const SizedBox(height: 16),
                    _buildSelectionCard(
                      context,
                      title: '신체 절단 사고',
                      subtitle: '신체 일부가 절단된 경우',
                      icon: Icons.content_cut,
                      mode: BleedingMode.amputation,
                      color: const Color(0xFF8B0000), // Dark Red
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required BleedingMode mode,
    required Color color,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      elevation: 2,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            '/bleeding_guide',
            arguments: {'mode': mode},
          );
        },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
            color: color.withValues(alpha: 0.05),
          ),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 32, color: color),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textBlack,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _call119(BuildContext context) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: '119');
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('전화 앱을 실행할 수 없습니다.')));
      }
    }
  }
}
