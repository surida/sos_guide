import 'package:flutter/foundation.dart';
import 'situation.dart';

@immutable
class GuideCategory {
  final String id;
  final String title;
  final String icon;
  final List<Situation> situations;

  const GuideCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.situations,
  });

  factory GuideCategory.fromJson(Map<String, dynamic> json) {
    final situationsJson = json['situations'] as List<dynamic>? ?? [];
    return GuideCategory(
      id: json['id'] as String,
      title: json['title'] as String,
      icon: json['icon'] as String,
      situations: situationsJson
          .map((s) => Situation.fromJson(s as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'icon': icon,
      'situations': situations.map((s) => s.toJson()).toList(),
    };
  }
}
