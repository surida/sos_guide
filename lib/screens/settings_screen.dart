import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../utils/constants.dart';
import '../widgets/emergency_call_button.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _emergencyContactController = TextEditingController();
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSettings();
    });
  }

  void _loadSettings() {
    final settingsProvider = context.read<SettingsProvider>();
    if (settingsProvider.isLoading) {
      settingsProvider.loadSettings().then((_) {
        _emergencyContactController.text = settingsProvider.emergencyContact;
      });
    } else {
      _emergencyContactController.text = settingsProvider.emergencyContact;
    }
  }

  @override
  void dispose() {
    _emergencyContactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settings)),
      body: Consumer<SettingsProvider>(
        builder: (context, settingsProvider, child) {
          if (settingsProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(AppSizes.padding),
            children: [
              _buildSectionTitle('비상 연락처'),
              const SizedBox(height: AppSizes.paddingSmall),
              TextField(
                controller: _emergencyContactController,
                keyboardType: TextInputType.phone,
                onChanged: (value) => setState(() => _hasChanges = true),
                decoration: InputDecoration(
                  hintText: '010-0000-0000',
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                  ),
                  filled: true,
                  fillColor: AppColors.calmGrey,
                ),
              ),
              const SizedBox(height: AppSizes.paddingSmall),
              Text(
                '119 버튼을 길게 누르면 이 번호로 전화합니다.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSizes.paddingLarge),
              ElevatedButton(
                onPressed: _hasChanges
                    ? () => _saveSettings(settingsProvider)
                    : null,
                child: const Text(AppStrings.save),
              ),
              if (settingsProvider.hasEmergencyContact) ...[
                const SizedBox(height: AppSizes.paddingSmall),
                TextButton(
                  onPressed: () => _clearEmergencyContact(settingsProvider),
                  child: const Text(
                    '비상 연락처 삭제',
                    style: TextStyle(color: AppColors.alertRed),
                  ),
                ),
              ],
              const SizedBox(height: AppSizes.paddingLarge * 2),
              _buildSectionTitle('앱 정보'),
              const SizedBox(height: AppSizes.paddingSmall),
              _buildInfoRow('버전', '1.0.0'),
              _buildInfoRow('개발자', 'SOS Guide Team'),
              const SizedBox(height: AppSizes.paddingLarge),
              _buildOfflineInfoCard(),
            ],
          );
        },
      ),
      floatingActionButton: const EmergencyCallButton(),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textBlack,
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.softText)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildOfflineInfoCard() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.padding),
      decoration: BoxDecoration(
        color: AppColors.trustBlue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: AppColors.trustBlue, size: 20),
              SizedBox(width: 8),
              Text(
                '오프라인 지원',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.trustBlue,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            '이 앱은 인터넷 연결 없이도 모든 기능이 작동합니다. 긴급 상황에서도 안심하고 사용하세요.',
            style: TextStyle(fontSize: 14, color: AppColors.textBlack),
          ),
        ],
      ),
    );
  }

  Future<void> _saveSettings(SettingsProvider provider) async {
    try {
      await provider.setEmergencyContact(
        _emergencyContactController.text.trim(),
      );
      setState(() => _hasChanges = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('설정이 저장되었습니다.'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('설정 저장에 실패했습니다.'),
            backgroundColor: AppColors.alertRed,
          ),
        );
      }
    }
  }

  Future<void> _clearEmergencyContact(SettingsProvider provider) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('비상 연락처 삭제'),
        content: const Text('비상 연락처를 삭제하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.alertRed,
            ),
            child: const Text('삭제'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await provider.clearEmergencyContact();
      _emergencyContactController.clear();
      setState(() => _hasChanges = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('비상 연락처가 삭제되었습니다.'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    }
  }
}
