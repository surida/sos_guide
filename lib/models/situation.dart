import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'guide_step.dart';

@immutable
class Situation {
  final String id;
  final String title;
  final String subtitle;
  final String colorHex;
  final List<GuideStep> steps;

  const Situation({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.colorHex,
    required this.steps,
  });

  factory Situation.fromJson(Map<String, dynamic> json) {
    final stepsJson = json['steps'] as List<dynamic>? ?? [];
    return Situation(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      colorHex: json['color'] as String,
      steps: stepsJson
          .map((s) => GuideStep.fromJson(s as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'color': colorHex,
      'steps': steps.map((s) => s.toJson()).toList(),
    };
  }

  Color get color {
    final hex = colorHex.replaceFirst('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  int get totalSteps => steps.length;
}
