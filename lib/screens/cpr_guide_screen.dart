import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';
import '../utils/constants.dart';

/// CPR Guide Screen - Redesigned Step-by-Step Layout
///
/// This screen follows the new design pattern from design/stitch_step_by_step_guide/cpr/
/// with dot progress indicator, numbered lists, and large circular BPM metronome.
class CprGuideScreen extends StatefulWidget {
  const CprGuideScreen({super.key});

  @override
  State<CprGuideScreen> createState() => _CprGuideScreenState();
}

class _CprGuideScreenState extends State<CprGuideScreen> {
  int _currentStepIndex = 0;
  bool _isHandsOnlyMode = true; // Default to Hands-Only (Adult) mode
  bool _didCheckArguments = false;

  // BPM Metronome state (for Step 4 - Chest Compression)
  Timer? _metronomeTimer;
  bool _isMetronomeRunning = false;
  bool _isPulse = false;
  int _compressionCount = 0;
  final int _targetBpm = 110;

  List<CprStep> get _steps {
    final totalSteps = _isHandsOnlyMode ? 5 : 6;

    final commonSteps = [
      CprStep(
        stepNumber: 1,
        totalSteps: totalSteps,
        title: '환자 반응 확인',
        instructions: [
          CprInstruction(number: 1, text: '주변 상황의 위험성을 확인합니다.'),
          CprInstruction(
            number: 2,
            text: '환자의 어깨를 가볍게 두드리며 물어봅니다.',
            dialogue: '"여보세요, 괜찮으세요?"',
          ),
          CprInstruction(number: 3, text: '반응이 없다면 심정지 가능성이 높습니다.'),
        ],
        imageAsset: 'assets/images/cpr_illustrations/step1.png',
      ),
      CprStep(
        stepNumber: 2,
        totalSteps: totalSteps,
        title: '119 신고 요청',
        instructions: [
          CprInstruction(number: 1, text: '큰 소리로 주변 사람에게 119 신고를 요청합니다.'),
          CprInstruction(number: 2, text: '주변에 아무도 없다면 직접 119에 신고합니다.'),
          CprInstruction(number: 3, text: '심장충격기(AED)가 있다면 즉시 가져옵니다.'),
        ],
        imageAsset: 'assets/images/cpr_illustrations/step2.png',
      ),
      CprStep(
        stepNumber: 3,
        totalSteps: totalSteps,
        title: '가슴 압박 준비',
        instructions: [
          CprInstruction(number: 1, text: '환자를 단단하고 평평한 바닥에 눕힙니다.'),
          CprInstruction(number: 2, text: '가슴뼈(흉골) 아래쪽 절반 위치를 확인합니다.'),
          CprInstruction(number: 3, text: '깍지 낀 두 손의 손바닥 뒤꿈치를 위치시킵니다.'),
        ],
        imageAsset: 'assets/images/cpr_illustrations/step3.png',
      ),
      CprStep(
        stepNumber: 4,
        totalSteps: totalSteps,
        title: '가슴 압박 실행',
        instructions: [
          CprInstruction(number: 1, text: '양팔을 쭉 편 상태로 체중을 실어 압박합니다.'),
          CprInstruction(number: 2, text: '분당 100~120회 속도로 강하고 빠르게 압박합니다.'),
          CprInstruction(number: 3, text: '약 5cm 깊이로 30회 압박을 시행합니다.'),
        ],
        // Metronome is shown instead of image, but keeping a valid asset fallback (step3 hand placement)
        imageAsset: 'assets/images/cpr_illustrations/step3.png',
        hasMetronome: true,
      ),
    ];

    if (_isHandsOnlyMode) {
      // Hands-Only Mode: Skip rescue breaths, modified final step
      return [
        ...commonSteps,
        CprStep(
          stepNumber: 5,
          totalSteps: totalSteps,
          title: '가슴 압박 지속',
          instructions: [
            CprInstruction(number: 1, text: '인공호흡 없이 가슴 압박만 계속합니다.'),
            CprInstruction(number: 2, text: '구조자가 2명 이상이면 2분마다 교대합니다.'),
            CprInstruction(number: 3, text: '119 구급대가 도착할 때까지 멈추지 마세요.'),
          ],
          // Use step3 image (correct hand placement) for continuous compression visualization
          imageAsset: 'assets/images/cpr_illustrations/step3.png',
        ),
      ];
    } else {
      // Standard Mode: Include rescue breaths
      return [
        ...commonSteps,
        CprStep(
          stepNumber: 5,
          totalSteps: totalSteps,
          title: '기도 개방 및 인공호흡',
          instructions: [
            CprInstruction(number: 1, text: '머리를 젖히고 턱을 들어 기도를 확보합니다.'),
            CprInstruction(number: 2, text: '코를 막고 입을 완전히 덮어 숨을 불어넣습니다.'),
            CprInstruction(number: 3, text: '가슴이 올라올 정도로 1초간 2회 실시합니다.'),
          ],
          imageAsset: 'assets/images/cpr_illustrations/step5.png',
        ),
        CprStep(
          stepNumber: 6,
          totalSteps: totalSteps,
          title: 'CPR 지속',
          instructions: [
            CprInstruction(number: 1, text: '30회 가슴압박과 2회 인공호흡을 반복합니다.'),
            CprInstruction(number: 2, text: '구조자가 2명 이상이면 2분마다 교대합니다.'),
            CprInstruction(number: 3, text: '119 구급대가 도착할 때까지 계속합니다.'),
          ],
          imageAsset: 'assets/images/cpr_illustrations/step6.png',
        ),
      ];
    }
  }

  CprStep get _currentStep => _steps[_currentStepIndex];
  bool get _isFirstStep => _currentStepIndex == 0;
  bool get _isLastStep => _currentStepIndex == _steps.length - 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didCheckArguments) {
      _didCheckArguments = true;
      final args = ModalRoute.of(context)?.settings.arguments;
      debugPrint('🔍 CPR Guide - args received: $args');
      debugPrint('🔍 CPR Guide - args type: ${args.runtimeType}');
      if (args is Map<String, dynamic>) {
        debugPrint(
          '🔍 CPR Guide - startInPediatricMode: ${args['startInPediatricMode']}',
        );
        // startInPediatricMode: true면 소아/익수 모드로 시작
        if (args['startInPediatricMode'] == true) {
          debugPrint('✅ CPR Guide - Setting to Pediatric Mode!');
          _isHandsOnlyMode = false;
        }
      }
      debugPrint('🔍 CPR Guide - Final _isHandsOnlyMode: $_isHandsOnlyMode');
    }
  }

  @override
  void dispose() {
    _metronomeTimer?.cancel();
    super.dispose();
  }

  void _startMetronome() {
    if (_isMetronomeRunning) return;

    setState(() {
      _isMetronomeRunning = true;
      _compressionCount = 0;
    });

    final intervalMs = (60000 / _targetBpm).round();

    _metronomeTimer = Timer.periodic(Duration(milliseconds: intervalMs), (
      timer,
    ) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        _isPulse = true;
        _compressionCount++;
      });

      HapticFeedback.selectionClick();

      Future.delayed(const Duration(milliseconds: 150), () {
        if (mounted) setState(() => _isPulse = false);
      });

      if (_compressionCount >= 30) {
        _stopMetronome();
        _showCompletionDialog();
      }
    });
  }

  void _stopMetronome() {
    _metronomeTimer?.cancel();
    setState(() => _isMetronomeRunning = false);
  }

  void _resetMetronome() {
    _stopMetronome();
    setState(() => _compressionCount = 0);
  }

  void _showCompletionDialog() {
    final message = _isHandsOnlyMode
        ? '30회 압박 완료.\n119 도착 시까지 계속 압박하세요.'
        : '30회 압박 완료.\n이제 인공호흡 2회를 실시하세요.';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('30회 압박 완료'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetMetronome();
            },
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  void _callSOS() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: AppStrings.defaultEmergencyNumber,
    );
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('전화 앱을 실행할 수 없습니다.')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            // _buildModeSwitch() removed to save space
            _buildDotProgress(),
            Expanded(
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          _buildStepLabel(),
                          const SizedBox(height: 8),
                          _buildTitle(),
                          const SizedBox(height: 24),
                          // For Step 4, show metronome instead of image
                          if (_currentStep.hasMetronome)
                            _buildMetronome()
                          else
                            _buildImage(),
                          const SizedBox(height: 24),
                          _buildInstructions(),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                  // Floating Mode Switch Button (Overlay)
                  Positioned(
                    top: 0,
                    right: 24,
                    child: _buildFloatingModeSwitch(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildNavigationButtons(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildFloatingModeSwitch() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _isHandsOnlyMode = !_isHandsOnlyMode;
            _currentStepIndex = 0;
            _stopMetronome();
          });
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isHandsOnlyMode ? Colors.grey[300]! : AppColors.alertRed,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _isHandsOnlyMode ? Icons.child_care : Icons.person,
                size: 16,
                color: _isHandsOnlyMode ? Colors.grey[600] : AppColors.alertRed,
              ),
              const SizedBox(width: 6),
              Text(
                _isHandsOnlyMode ? '소아/익수 모드로 변경' : '성인(일반) 모드로 변경',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: _isHandsOnlyMode
                      ? Colors.grey[700]
                      : AppColors.alertRed,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.swap_horiz,
                size: 16,
                color: _isHandsOnlyMode ? Colors.grey[500] : AppColors.alertRed,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              'CPR 가이드',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ElevatedButton.icon(
            onPressed: _callSOS,
            icon: const Icon(Icons.phone_in_talk, size: 18),
            label: const Text(
              'SOS',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.alertRed,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              minimumSize: const Size(0, 0),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildModeSwitch() removed

  Widget _buildDotProgress() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_steps.length, (index) {
          final isActive = index == _currentStepIndex;
          final isCompleted = index < _currentStepIndex;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: isActive ? 32 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: isActive || isCompleted
                  ? AppColors.alertRed
                  : Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildStepLabel() {
    return Text(
      'STEP ${_currentStep.stepNumber} / ${_currentStep.totalSteps}',
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppColors.alertRed,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      _currentStep.title,
      style: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        height: 1.3,
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 120, maxHeight: 220),
        decoration: BoxDecoration(color: Colors.grey[50]),
        child: Image.asset(
          _currentStep.imageAsset,
          fit: BoxFit.fitWidth,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 160,
              color: Colors.grey[200],
              child: const Center(
                child: Icon(
                  Icons.image_not_supported,
                  size: 64,
                  color: Colors.grey,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInstructions() {
    return Column(
      children: _currentStep.instructions.map((instruction) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.alertRed,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${instruction.number}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      instruction.text,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                    ),
                    if (instruction.dialogue != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        instruction.dialogue!,
                        style: TextStyle(
                          fontSize: 15,
                          fontStyle: FontStyle.italic,
                          color: Colors.grey[600],
                          height: 1.4,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMetronome() {
    return Column(
      children: [
        // Fixed height container to prevent bouncing layout shift
        SizedBox(
          height: 200,
          child: Center(
            child: GestureDetector(
              onTap: _isMetronomeRunning ? _stopMetronome : _startMetronome,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: _isPulse ? 200 : 180,
                height: _isPulse ? 200 : 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.alertRed,
                  boxShadow: _isPulse
                      ? [
                          BoxShadow(
                            color: AppColors.alertRed.withValues(alpha: 0.4),
                            blurRadius: 30,
                            spreadRadius: 10,
                          ),
                        ]
                      : [],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _isMetronomeRunning ? Icons.pause : Icons.favorite,
                        color: Colors.white,
                        size: 48,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$_targetBpm BPM',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '$_compressionCount / 30',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_compressionCount > 0)
          TextButton.icon(
            onPressed: _resetMetronome,
            icon: const Icon(Icons.refresh),
            label: const Text('다시 시작'),
            style: TextButton.styleFrom(foregroundColor: AppColors.alertRed),
          ),
      ],
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      width: MediaQuery.of(context).size.width - 48,
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          // 이전 버튼 (첫 스텝이 아닐 때만 표시) - 1/4 비율
          if (!_isFirstStep) ...[
            Expanded(
              flex: 1,
              child: SizedBox(
                height: 56,
                child: OutlinedButton(
                  onPressed: _goToPreviousStep,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.alertRed,
                    side: const BorderSide(color: AppColors.alertRed, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Icon(Icons.arrow_back, size: 24),
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
          // 다음 버튼 - 3/4 비율 (첫 스텝에서는 전체 너비)
          Expanded(
            flex: _isFirstStep ? 1 : 3,
            child: SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _goToNextStep,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.alertRed,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _isLastStep ? '완료' : '다음 단계',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (!_isLastStep) ...[
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, size: 24),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _goToNextStep() {
    // Stop any active metronome from previous step (safety check)
    _stopMetronome();

    if (_isLastStep) {
      Navigator.pop(context);
    } else {
      setState(() => _currentStepIndex++);

      // Auto-start metronome if the new step has it (e.g., Step 4)
      if (_steps[_currentStepIndex].hasMetronome) {
        _startMetronome();
      }
    }
  }

  void _goToPreviousStep() {
    if (!_isFirstStep) {
      // Stop metronome when going back
      _stopMetronome();
      setState(() => _currentStepIndex--);
    }
  }
}

// Data Models
class CprStep {
  final int stepNumber;
  final int totalSteps;
  final String title;
  final List<CprInstruction> instructions;
  final String imageAsset;
  final bool hasMetronome;

  CprStep({
    required this.stepNumber,
    required this.totalSteps,
    required this.title,
    required this.instructions,
    required this.imageAsset,
    this.hasMetronome = false,
  });
}

class CprInstruction {
  final int number;
  final String text;
  final String? dialogue;

  CprInstruction({required this.number, required this.text, this.dialogue});
}
