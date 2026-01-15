import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color medicalWhite = Color(0xFFFFFFFF);
  static const Color trustBlue = Color(0xFF0052CC);
  static const Color alertRed = Color(0xFFFF3B30);
  static const Color calmGrey = Color(0xFFF5F7FA);
  static const Color textBlack = Color(0xFF171717);
  static const Color softText = Color(0xFF666666);
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFFCC00);
  static const Color error = Color(0xFFFF3B30);

  // Situational Colors
  static const Color vitalRed = Color(0xFFFF3B30);
  static const Color airwayBlue = Color(0xFF007AFF);
  static const Color bleedingRed = Color(0xFFDC2626); // 지혈 가이드용
  static const Color alertCrimson = Color(0xFFD70015);
  static const Color cautionOrange = Color(0xFFFF9500);
  static const Color flameOrange = Color(0xFFFF453A);
  static const Color smokeDark = Color(0xFF2C2C2E);
  static const Color safetyGreen = Color(0xFF30D158);
  static const Color supportIndigo = Color(0xFF5856D6);
  static const Color trafficYellow = Color(0xFFFFCC00);
}

abstract final class AppSizes {
  static const double h1 = 32.0;
  static const double h2 = 28.0;
  static const double body = 18.0;
  static const double button = 20.0;
  static const double cardRadius = 16.0;
  static const double iconSize = 48.0;
  static const double buttonHeight = 56.0;
  static const double padding = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingSmall = 8.0;
}

abstract final class AppStrings {
  static const String appName = 'SOS Guide';
  static const String emergencyNumber = '119'; // 표시용
  // 개발(debug): 118, 배포(release): 119
  static String get defaultEmergencyNumber => kDebugMode ? '118' : '119';
  static const String offlineModeActive = 'Offline Mode Active';
  static const String whatIsEmergency = '어떤 상황인가요?';
  static const String nextStep = '다음 단계';
  static const String previousStep = '이전 단계';
  static const String callEmergency = 'SOS 호출';
  static const String settings = '설정';
  static const String emergencyContact = '비상 연락처';
  static const String save = '저장';

  // Accessibility Hints
  static const String callEmergencyHintTap = '누르면 119 또는 설정된 번호로 전화 연결을 확인합니다';
  static const String callEmergencyHintLongPress = '길게 누르면 설정된 번호로 바로 전화합니다';
}
