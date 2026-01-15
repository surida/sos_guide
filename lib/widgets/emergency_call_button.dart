import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';

class EmergencyCallButton extends StatelessWidget {
  final String? customContact;
  final bool extended;
  final Color? borderColor;

  const EmergencyCallButton({
    super.key,
    this.customContact,
    this.extended = true,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    // 119 Call Icon (Phone with SOS or similar)
    // Using a simple phone icon for now, but wrapped in a distinctive circular container
    // Positioned slightly higher (bottom padding handled by Padding widget where used, or we can use margin here)

    final String label = AppStrings.callEmergency;
    final String hint = customContact != null
        ? AppStrings.callEmergencyHintLongPress
        : AppStrings.callEmergencyHintTap;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 80.0,
      ), // Raise position significantly to avoid bottom nav bar
      child: Semantics(
        button: true,
        label: label,
        hint: hint,
        excludeSemantics: true,
        onTap: () => _showCallDialog(context),
        onLongPress: customContact != null
            ? () => _callNumber(context, customContact!)
            : null,
        child: GestureDetector(
          onTap: () => _showCallDialog(context),
          onLongPress: customContact != null
              ? () => _callNumber(context, customContact!)
              : null,
          child: Container(
            width:
                64, // Slightly smaller than extended FAB but large enough for tap
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.alertRed.withOpacity(0.8), // Semi-transparent
              border: Border.all(
                color: borderColor ?? Colors.white.withOpacity(0.5),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.alertRed.withOpacity(0.4),
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.phone_in_talk, color: Colors.white, size: 28),
                SizedBox(height: 2),
                Text(
                  'SOS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showCallDialog(BuildContext context) {
    // customContact가 있으면 사용, 없으면 기본 비상 번호 사용
    final effectiveNumber = (customContact != null && customContact!.isNotEmpty)
        ? customContact!
        : AppStrings.defaultEmergencyNumber;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('긴급 전화'),
        content: const Text('긴급 전화를 거시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _callNumber(context, effectiveNumber);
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
