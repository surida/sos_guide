import 'package:flutter/foundation.dart';

@immutable
class GuideStep {
  final int order;
  final String title; // Added title field
  final String text;
  final String image;
  final String voice;
  final int timerSeconds;
  final int metronomeCount;
  final int metronomeBpm;

  const GuideStep({
    required this.order,
    this.title = '', // Default to empty string
    required this.text,
    required this.image,
    required this.voice,
    required this.timerSeconds,
    this.metronomeCount = 0,
    this.metronomeBpm = 110,
  });

  factory GuideStep.fromJson(Map<String, dynamic> json) {
    return GuideStep(
      order: json['order'] as int,
      title: json['title'] as String? ?? '', // Handle missing title
      text: json['text'] as String,
      image: json['image'] as String,
      voice: json['voice'] as String? ?? '',
      timerSeconds: json['timer_seconds'] as int? ?? 0,
      metronomeCount: json['metronome_count'] as int? ?? 0,
      metronomeBpm: json['metronome_bpm'] as int? ?? 110,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order': order,
      'title': title,
      'text': text,
      'image': image,
      'voice': voice,
      'timer_seconds': timerSeconds,
      'metronome_count': metronomeCount,
      'metronome_bpm': metronomeBpm,
    };
  }

  bool get hasTimer => timerSeconds > 0;
  bool get hasMetronome => metronomeCount > 0;
}
