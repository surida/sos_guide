import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';

class EmergencyCallButton extends StatelessWidget {
  final String? customContact;
  final bool extended;

  const EmergencyCallButton({
    super.key,
    this.customContact,
    this.extended = true,
  });

  @override
  Widget build(BuildContext context) {
    final Widget fab = extended
        ? FloatingActionButton.extended(
            onPressed: () => _showCallDialog(context),
            backgroundColor: AppColors.alertRed,
            icon: const Icon(Icons.phone, color: AppColors.medicalWhite),
            label: const Text(
              AppStrings.callEmergency,
              style: TextStyle(
                color: AppColors.medicalWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        : FloatingActionButton(
            onPressed: () => _showCallDialog(context),
            backgroundColor: AppColors.alertRed,
            child: const Icon(Icons.phone, color: AppColors.medicalWhite),
          );

    if (customContact != null) {
      return GestureDetector(
        onLongPress: () => _callNumber(context, customContact!),
        child: fab,
      );
    }

    return fab;
  }

  void _showCallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('119 신고'),
        content: const Text('119에 전화를 거시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _callNumber(context, AppStrings.emergencyNumber);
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

  Future<void> _callNumber(BuildContext context, String number) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: number);

    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
      } else {
        if (context.mounted) {
          _showErrorSnackBar(context, '전화 앱을 실행할 수 없습니다.');
        }
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackBar(context, '전화 연결 중 오류가 발생했습니다.');
      }
    }
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.alertRed,
        action: SnackBarAction(
          label: '확인',
          textColor: AppColors.medicalWhite,
          onPressed: () {},
        ),
      ),
    );
  }
}
