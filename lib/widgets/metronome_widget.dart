import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/constants.dart';

class MetronomeWidget extends StatefulWidget {
  final int targetCount;
  final int bpm;
  final VoidCallback? onComplete;
  final Color color;

  const MetronomeWidget({
    super.key,
    required this.targetCount,
    required this.bpm,
    this.onComplete,
    this.color = AppColors.trustBlue,
  });

  @override
  State<MetronomeWidget> createState() => _MetronomeWidgetState();
}

class _MetronomeWidgetState extends State<MetronomeWidget> {
  Timer? _timer;
  int _currentCount = 0;
  bool _isRunning = false;
  bool _isTick = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleMetronome() {
    if (_isRunning) {
      _stopMetronome();
    } else {
      _startMetronome();
    }
  }

  void _startMetronome() {
    if (_currentCount >= widget.targetCount) {
      setState(() => _currentCount = 0);
    }

    setState(() => _isRunning = true);

    // Calculate interval in milliseconds
    final int intervalMs = (60000 / widget.bpm).round();

    _timer = Timer.periodic(Duration(milliseconds: intervalMs), (timer) {
      setState(() {
        _currentCount++;
        _isTick = true;
      });

      // Haptic feedback
      HapticFeedback.selectionClick();

      // Reset tick visual
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) setState(() => _isTick = false);
      });

      if (_currentCount >= widget.targetCount) {
        _stopMetronome();
        widget.onComplete?.call();
      }
    });
  }

  void _stopMetronome() {
    _timer?.cancel();
    setState(() => _isRunning = false);
  }

  void _resetMetronome() {
    _stopMetronome();
    setState(() => _currentCount = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.padding),
      decoration: BoxDecoration(
        color: widget.color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: widget.color.withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '가슴 압박',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: widget.color,
            ),
          ),
          const SizedBox(height: 16),
          // Visual Beat Indicator
          AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            width: _isTick ? 120 : 100,
            height: _isTick ? 120 : 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _isTick ? widget.color : Colors.white,
              border: Border.all(color: widget.color, width: _isTick ? 0 : 4),
              boxShadow: _isTick
                  ? [
                      BoxShadow(
                        color: widget.color.withValues(alpha: 0.5),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ]
                  : [],
            ),
            child: Center(
              child: Text(
                '$_currentCount',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: _isTick ? Colors.white : widget.color,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '/ ${widget.targetCount} 회',
            style: TextStyle(fontSize: 18, color: AppColors.softText),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filled(
                onPressed: _toggleMetronome,
                icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                style: IconButton.styleFrom(
                  backgroundColor: widget.color,
                  iconSize: 32,
                  padding: const EdgeInsets.all(12),
                ),
              ),
              const SizedBox(width: 16),
              IconButton.outlined(
                onPressed: _resetMetronome,
                icon: const Icon(Icons.refresh),
                style: IconButton.styleFrom(
                  foregroundColor: widget.color,
                  side: BorderSide(color: widget.color),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
