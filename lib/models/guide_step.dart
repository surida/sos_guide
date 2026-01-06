import 'package:flutter/foundation.dart';

@immutable
class GuideStep {
  final int order;
  final String text;
  final String image;
  final String voice;
  final int timerSeconds;

  const GuideStep({
    required this.order,
    required this.text,
    required this.image,
    required this.voice,
    required this.timerSeconds,
  });

  factory GuideStep.fromJson(Map<String, dynamic> json) {
    return GuideStep(
      order: json['order'] as int,
      text: json['text'] as String,
      image: json['image'] as String,
      voice: json['voice'] as String? ?? '',
      timerSeconds: json['timer_seconds'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order': order,
      'text': text,
      'image': image,
      'voice': voice,
      'timer_seconds': timerSeconds,
    };
  }

  bool get hasTimer => timerSeconds > 0;
}
