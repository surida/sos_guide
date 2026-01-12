import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class SettingsProvider extends ChangeNotifier {
  static const String _keyEmergencyContact = 'user_emergency_contact';
  static const String _keyFirstLaunch = 'app_first_launch';
  static const String _keyLastViewedSituation = 'last_viewed_situation_id';

  String _emergencyContact = '';
  bool _isFirstLaunch = true;
  String? _lastViewedSituationId;
  bool _isLoading = true;

  String get emergencyContact => _emergencyContact;
  bool get isFirstLaunch => _isFirstLaunch;
  String? get lastViewedSituationId => _lastViewedSituationId;
  bool get isLoading => _isLoading;
  bool get hasEmergencyContact => _emergencyContact.isNotEmpty;

  /// 실제 호출에 사용할 비상 연락처 (사용자 설정 또는 기본값)
  String get effectiveEmergencyNumber => _emergencyContact.isNotEmpty
      ? _emergencyContact
      : AppStrings.defaultEmergencyNumber;

  Future<void> loadSettings() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      _emergencyContact = prefs.getString(_keyEmergencyContact) ?? '';
      _isFirstLaunch = prefs.getBool(_keyFirstLaunch) ?? true;
      _lastViewedSituationId = prefs.getString(_keyLastViewedSituation);
    } catch (e) {
      if (kDebugMode) {
        print('Failed to load settings: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> setEmergencyContact(String contact) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyEmergencyContact, contact);
      _emergencyContact = contact;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to save emergency contact: $e');
      }
      rethrow;
    }
  }

  Future<void> setFirstLaunchComplete() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyFirstLaunch, false);
      _isFirstLaunch = false;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to save first launch status: $e');
      }
    }
  }

  Future<void> setLastViewedSituation(String situationId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyLastViewedSituation, situationId);
      _lastViewedSituationId = situationId;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to save last viewed situation: $e');
      }
    }
  }

  Future<void> clearEmergencyContact() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_keyEmergencyContact);
      _emergencyContact = '';
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to clear emergency contact: $e');
      }
    }
  }
}
