import 'package:flutter/foundation.dart';
import 'guide_category.dart';
import 'situation.dart';

@immutable
class Content {
  final List<GuideCategory> categories;

  const Content({required this.categories});

  factory Content.fromJson(Map<String, dynamic> json) {
    final categoriesJson = json['categories'] as List<dynamic>? ?? [];
    return Content(
      categories: categoriesJson
          .map((c) => GuideCategory.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'categories': categories.map((c) => c.toJson()).toList()};
  }

  List<Situation> get allSituations {
    return categories.expand((c) => c.situations).toList();
  }

  Situation? getSituationById(String id) {
    for (final category in categories) {
      for (final situation in category.situations) {
        if (situation.id == id) return situation;
      }
    }
    return null;
  }
}
