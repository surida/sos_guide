import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/models.dart';

class DataProvider extends ChangeNotifier {
  Content? _content;
  bool _isLoading = true;
  String? _error;

  Content? get content => _content;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasError => _error != null;

  List<GuideCategory> get categories => _content?.categories ?? [];
  List<Situation> get allSituations => _content?.allSituations ?? [];

  Future<void> loadContent() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final jsonString = await rootBundle.loadString(
        'assets/data/content.json',
      );
      final jsonData = json.decode(jsonString) as Map<String, dynamic>;
      _content = Content.fromJson(jsonData);
      _error = null;
    } catch (e) {
      _error = 'Failed to load content: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Situation? getSituationById(String id) {
    return _content?.getSituationById(id);
  }
}
