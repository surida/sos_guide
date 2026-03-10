import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';
import '../providers/settings_provider.dart';
import '../utils/constants.dart';

/// Bleeding Control Mode
enum BleedingMode {
  general, // 일반 외상 출혈 (4단계)
  severe, // 대량/동맥 출혈 (5단계)
  severeWithAmputation, // 대량출혈 + 절단 (7단계)
  nosebleed, // 코피 (3단계)
}

/// Bleeding Guide Screen - Step-by-Step Layout
class BleedingGuideScreen extends StatefulWidget {
  final BleedingMode initialMode;

  const BleedingGuideScreen({
    super.key,
    this.initialMode = BleedingMode.general,
  });

  @override
  State<BleedingGuideScreen> createState() => _BleedingGuideScreenState();
}

class _BleedingGuideScreenState extends State<BleedingGuideScreen> {
  int _currentStepIndex = 0;
  late BleedingMode _currentMode;

  // Timer state (for compression timing)
  Timer? _compressionTimer;
  bool _isTimerRunning = false;
  int _remainingSeconds = 600; // 10 minutes = 600 seconds
  static const int _totalTimerSeconds = 600;

  @override
  void initState() {
    super.initState();
    _currentMode = widget.initialMode;
  }

  @override
  void dispose() {
    _compressionTimer?.cancel();
    super.dispose();
  }

  // 대량출혈 모드일 때만 절단 동반 토글 버튼 표시
  bool get _showAmputationToggle =>
      _currentMode == BleedingMode.severe ||
      _currentMode == BleedingMode.severeWithAmputation;

  void _toggleAmputationMode() {
    setState(() {
      if (_currentMode == BleedingMode.severe) {
        _currentMode = BleedingMode.severeWithAmputation;
      } else {
        _currentMode = BleedingMode.severe;
      }
      _currentStepIndex = 0;
      _resetTimer();
    });
  }

  List<BleedingStep> get _steps {
    switch (_currentMode) {
      case BleedingMode.general:
        return _generalSteps;
      case BleedingMode.severe:
        return _severeSteps;
      case BleedingMode.severeWithAmputation:
        return _severeWithAmputationSteps;
      case BleedingMode.nosebleed:
        return _nosebleedSteps;
    }
  }

  List<BleedingStep> get _generalSteps => [
    BleedingStep(
      stepNumber: 1,
      totalSteps: 4,
      title: '안전 확인 및 보호',
      instructions: [
        BleedingInstruction(number: 1, text: '주변 상황의 안전을 먼저 확인합니다.'),
        BleedingInstruction(number: 2, text: '가능하면 일회용 장갑을 착용하여 감염을 예방합니다.'),
        BleedingInstruction(number: 3, text: '장갑이 없다면 비닐봉지나 깨끗한 천으로 손을 감쌉니다.'),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/step1_safety.png',
    ),
    BleedingStep(
      stepNumber: 2,
      totalSteps: 4,
      title: '상처 부위 확인',
      instructions: [
        BleedingInstruction(number: 1, text: '출혈 부위를 확인하고 상처의 크기와 깊이를 파악합니다.'),
        BleedingInstruction(
          number: 2,
          text: '상처에 이물질(유리, 금속 등)이 박혀 있는지 확인합니다.',
        ),
        BleedingInstruction(
          number: 3,
          text: '이물질이 박혀 있다면 제거하지 말고 그 주변을 압박합니다.',
        ),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/step2_check.png',
    ),
    BleedingStep(
      stepNumber: 3,
      totalSteps: 4,
      title: '직접 압박 지혈',
      instructions: [
        BleedingInstruction(number: 1, text: '깨끗한 거즈나 천을 상처 부위에 대고 강하게 누릅니다.'),
        BleedingInstruction(number: 2, text: '최소 10분 이상 지속적으로 압박을 유지합니다.'),
        BleedingInstruction(
          number: 3,
          text: '피가 스며들어도 거즈를 떼지 말고 위에 덧대어 계속 압박합니다.',
        ),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/step3_pressure.png',
      hasTimer: true,
    ),
    BleedingStep(
      stepNumber: 4,
      totalSteps: 4,
      title: '상처 고정 및 관찰',
      instructions: [
        BleedingInstruction(number: 1, text: '출혈이 멈추면 압박 붕대로 상처를 고정합니다.'),
        BleedingInstruction(number: 2, text: '가능하면 상처 부위를 심장보다 높게 올려줍니다.'),
        BleedingInstruction(
          number: 3,
          text: '출혈이 계속되거나 상처가 깊다면 긴급 신고를 하거나 병원을 방문하세요.',
        ),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/step4_bandage.png',
    ),
  ];

  List<BleedingStep> get _severeSteps => [
    BleedingStep(
      stepNumber: 1,
      totalSteps: 5,
      title: '긴급 신고 요청',
      instructions: [
        BleedingInstruction(number: 1, text: '즉시 긴급 신고를 요청하거나 직접 신고합니다.'),
        BleedingInstruction(number: 2, text: '환자를 안전한 장소로 이동시킵니다.'),
        BleedingInstruction(number: 3, text: '가능하면 보호 장갑을 착용합니다.'),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/severe_step1_call.png',
    ),
    BleedingStep(
      stepNumber: 2,
      totalSteps: 5,
      title: '출혈 부위 신속 확인',
      instructions: [
        BleedingInstruction(number: 1, text: '동맥 출혈 특징: 선홍색 피가 맥박에 맞춰 뿜어져 나옴'),
        BleedingInstruction(number: 2, text: '출혈 부위를 신속하게 파악합니다.'),
        BleedingInstruction(number: 3, text: '큰 이물질이 박혀 있다면 제거하지 마세요.'),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/severe_step2_identify.png',
    ),
    BleedingStep(
      stepNumber: 3,
      totalSteps: 5,
      title: '강력한 직접 압박',
      instructions: [
        BleedingInstruction(number: 1, text: '가장 깨끗한 천이나 거즈로 상처를 강하게 압박합니다.'),
        BleedingInstruction(number: 2, text: '체중을 실어 양손으로 세게 누릅니다.'),
        BleedingInstruction(number: 3, text: '최소 10분 이상 절대 압박을 풀지 마세요.'),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/severe_step3_pressure.png',
      hasTimer: true,
    ),
    BleedingStep(
      stepNumber: 4,
      totalSteps: 5,
      title: '지혈대 사용',
      instructions: [
        BleedingInstruction(number: 1, text: '직접 압박으로 지혈이 안 되면 지혈대를 고려합니다.'),
        BleedingInstruction(
          number: 2,
          text: '상처 부위보다 심장에 가까운 쪽(5~7cm 위)에 지혈대를 감습니다.',
        ),
        BleedingInstruction(number: 3, text: '피가 멈출 때까지 조입니다.'),
        BleedingInstruction(number: 4, text: '중요: 지혈대 적용 시간을 반드시 기록하세요.'),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/severe_step4_tourniquet.png',
      warningText: '지혈대는 최후의 수단입니다. 잘못 사용하면 조직 손상을 유발할 수 있습니다.',
    ),
    BleedingStep(
      stepNumber: 5,
      totalSteps: 5,
      title: '쇼크 예방',
      instructions: [
        BleedingInstruction(number: 1, text: '환자를 눕히고 다리를 15~30cm 높여줍니다.'),
        BleedingInstruction(number: 2, text: '담요 등으로 체온을 유지시켜 줍니다.'),
        BleedingInstruction(
          number: 3,
          text: '의식이 없어지면 심폐소생술을 준비하세요.',
          actionRoute: '/cpr_guide',
          actionLabel: 'CPR 이동',
        ),
        BleedingInstruction(number: 4, text: '구급대가 도착할 때까지 환자 상태를 계속 관찰합니다.'),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/severe_step5_shock.png',
    ),
  ];

  List<BleedingStep> get _nosebleedSteps => [
    BleedingStep(
      stepNumber: 1,
      totalSteps: 3,
      title: '올바른 자세',
      instructions: [
        BleedingInstruction(number: 1, text: '고개를 약간 앞으로 숙입니다. (뒤로 젖히면 안 됨!)'),
        BleedingInstruction(number: 2, text: '입으로 숨을 쉬게 합니다.'),
        BleedingInstruction(number: 3, text: '피를 삼키지 않도록 뱉어내게 합니다.'),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/nose_step1_position.png',
      warningText: '고개를 뒤로 젖히면 피가 목으로 넘어가 구역질이나 구토를 유발할 수 있습니다.',
    ),
    BleedingStep(
      stepNumber: 2,
      totalSteps: 3,
      title: '코 압박 지혈',
      instructions: [
        BleedingInstruction(number: 1, text: '엄지와 검지로 코의 부드러운 부분(콧볼)을 잡습니다.'),
        BleedingInstruction(number: 2, text: '최소 10~15분간 지속적으로 압박합니다.'),
        BleedingInstruction(number: 3, text: '중간에 확인하려고 손을 떼지 마세요.'),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/nose_step2_pinch.png',
    ),
    BleedingStep(
      stepNumber: 3,
      totalSteps: 3,
      title: '후속 조치 및 주의사항',
      instructions: [
        BleedingInstruction(number: 1, text: '출혈이 멈추면 코를 풀거나 만지지 않습니다.'),
        BleedingInstruction(number: 2, text: '냉찜질을 코 위(콧등)에 해주면 도움이 됩니다.'),
        BleedingInstruction(
          number: 3,
          text: '20분 이상 출혈이 계속되거나 머리 부상 후 코피가 나면 병원을 방문하세요.',
        ),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/nose_step3_aftercare.png',
    ),
  ];

  // 대량/동맥출혈 + 절단 통합 가이드 (7단계)
  List<BleedingStep> get _severeWithAmputationSteps => [
    // Step 1-5: 대량/동맥출혈 기본 단계 (severe와 동일)
    BleedingStep(
      stepNumber: 1,
      totalSteps: 7,
      title: '긴급 신고 및 안전 조치',
      instructions: [
        BleedingInstruction(number: 1, text: '즉시 긴급 신고를 합니다.'),
        BleedingInstruction(number: 2, text: '가능한 빨리 출혈을 멈추게 하는 것이 최우선입니다.'),
        BleedingInstruction(number: 3, text: '가능하면 보호 장갑을 착용합니다.'),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/severe_step1_call.png',
    ),
    BleedingStep(
      stepNumber: 2,
      totalSteps: 7,
      title: '출혈 부위 신속 확인',
      instructions: [
        BleedingInstruction(number: 1, text: '동맥 출혈 특징: 선홍색 피가 맥박에 맞춰 뿜어져 나옴'),
        BleedingInstruction(number: 2, text: '출혈 부위를 신속하게 파악합니다.'),
        BleedingInstruction(number: 3, text: '큰 이물질이 박혀 있다면 제거하지 마세요.'),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/severe_step2_identify.png',
    ),
    BleedingStep(
      stepNumber: 3,
      totalSteps: 7,
      title: '강력한 직접 압박',
      instructions: [
        BleedingInstruction(number: 1, text: '가장 깨끗한 천이나 거즈로 상처를 강하게 압박합니다.'),
        BleedingInstruction(number: 2, text: '체중을 실어 양손으로 세게 누릅니다.'),
        BleedingInstruction(number: 3, text: '최소 10분 이상 절대 압박을 풀지 마세요.'),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/severe_step3_pressure.png',
      hasTimer: true,
    ),
    BleedingStep(
      stepNumber: 4,
      totalSteps: 7,
      title: '지혈대 사용',
      instructions: [
        BleedingInstruction(number: 1, text: '직접 압박으로 지혈이 안 되면 지혈대를 고려합니다.'),
        BleedingInstruction(
          number: 2,
          text: '상처 부위보다 심장에 가까운 쪽(5~7cm 위)에 지혈대를 감습니다.',
        ),
        BleedingInstruction(number: 3, text: '피가 멈출 때까지 조입니다.'),
        BleedingInstruction(number: 4, text: '중요: 지혈대 적용 시간을 반드시 기록하세요.'),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/severe_step4_tourniquet.png',
      warningText: '지혈대는 최후의 수단입니다. 잘못 사용하면 조직 손상을 유발할 수 있습니다.',
    ),
    BleedingStep(
      stepNumber: 5,
      totalSteps: 7,
      title: '쇼크 예방',
      instructions: [
        BleedingInstruction(number: 1, text: '환자를 눕히고 다리를 15~30cm 높여줍니다.'),
        BleedingInstruction(number: 2, text: '담요 등으로 체온을 유지시켜 줍니다.'),
        BleedingInstruction(
          number: 3,
          text: '의식이 없어지면 심폐소생술을 준비하세요.',
          actionRoute: '/cpr_guide',
          actionLabel: 'CPR 이동',
        ),
        BleedingInstruction(number: 4, text: '구급대가 도착할 때까지 환자 상태를 계속 관찰합니다.'),
      ],
      imageAsset: 'assets/images/bleeding_illustrations/severe_step5_shock.png',
    ),
    // Step 6-7: 절단 부위 특수 처치
    BleedingStep(
      stepNumber: 6,
      totalSteps: 7,
      title: '절단 부위 보관',
      instructions: [
        BleedingInstruction(
          number: 1,
          text: '절단된 부위는 멸균거즈로 싸서 비닐 주머니에 넣고 밀봉합니다.',
        ),
        BleedingInstruction(
          number: 2,
          text: '그 비닐 주머니를 얼음과 물이 담긴 다른 비닐 주머니에 넣어 냉각시킵니다.',
        ),
        BleedingInstruction(
          number: 3,
          text: '냉각 온도는 0~4℃를 유지합니다. (절단 부위 직접 냉각 금지)',
        ),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/amputation_step2_cooling.png',
      warningText: '절단 부위가 물이나 얼음에 직접 닿으면 조직이 손상되어 접합이 불가능할 수 있습니다.',
    ),
    BleedingStep(
      stepNumber: 7,
      totalSteps: 7,
      title: '이송 주의사항',
      instructions: [
        BleedingInstruction(number: 1, text: '절단면을 씻거나 소독약, 연고 등을 절대 바르지 마세요.'),
        BleedingInstruction(number: 2, text: '절단된 부위와 환자를 함께 신속하게 병원으로 이송합니다.'),
        BleedingInstruction(number: 3, text: '6~7시간 이내 수술 가능한 전문 병원으로 가야 합니다.'),
      ],
      imageAsset:
          'assets/images/bleeding_illustrations/amputation_step3_transport.png',
    ),
  ];

  BleedingStep get _currentStep => _steps[_currentStepIndex];
  bool get _isFirstStep => _currentStepIndex == 0;
  bool get _isLastStep => _currentStepIndex == _steps.length - 1;

  // Timer methods
  void _startTimer() {
    if (_isTimerRunning) return;

    setState(() {
      _isTimerRunning = true;
      if (_remainingSeconds == 0) {
        _remainingSeconds = _totalTimerSeconds;
      }
    });

    _compressionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _stopTimer();
          _showTimerCompleteDialog();
        }
      });
    });
  }

  void _stopTimer() {
    _compressionTimer?.cancel();
    setState(() => _isTimerRunning = false);
  }

  void _resetTimer() {
    _stopTimer();
    setState(() => _remainingSeconds = _totalTimerSeconds);
  }

  void _showTimerCompleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('10분 압박 완료'),
        content: const Text('출혈이 멈췄는지 확인하세요.\n계속 출혈이 있다면 압박을 유지하고 긴급 신고를 하세요.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetTimer();
            },
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void _callSOS() async {
    final emergencyNumber = context
        .read<SettingsProvider>()
        .effectiveEmergencyNumber;
    final Uri phoneUri = Uri(scheme: 'tel', path: emergencyNumber);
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
                          _buildImage(),
                          if (_currentStep.warningText != null) ...[
                            const SizedBox(height: 16),
                            _buildWarning(),
                          ],
                          const SizedBox(height: 24),
                          _buildInstructions(),
                          if (_currentStep.hasTimer) ...[
                            const SizedBox(height: 32),
                            _buildTimer(),
                          ],
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                  // 플로팅 모드 전환 버튼 (우측 상단)
                  if (_showAmputationToggle)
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
              '지혈 가이드',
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

  Widget _buildFloatingModeSwitch() {
    final isAmputationMode = _currentMode == BleedingMode.severeWithAmputation;
    final buttonColor = isAmputationMode
        ? AppColors.alertCrimson
        : const Color(0xFF8B0000); // Dark Red

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _toggleAmputationMode,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: buttonColor, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isAmputationMode ? Icons.water_drop : Icons.content_cut,
                size: 16,
                color: buttonColor,
              ),
              const SizedBox(width: 6),
              Text(
                isAmputationMode ? '출혈만 모드로 변경' : '절단 동반 모드로 변경',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: buttonColor,
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.swap_horiz, size: 16, color: buttonColor),
            ],
          ),
        ),
      ),
    );
  }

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
                  ? AppColors.bleedingRed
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
        color: AppColors.bleedingRed,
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

  Widget _buildTimer() {
    final progress = _remainingSeconds / _totalTimerSeconds;

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: Center(
            child: GestureDetector(
              onTap: _isTimerRunning ? _stopTimer : _startTimer,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 12,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.bleedingRed,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _isTimerRunning ? Icons.pause : Icons.play_arrow,
                        color: AppColors.bleedingRed,
                        size: 40,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _formatTime(_remainingSeconds),
                        style: TextStyle(
                          color: AppColors.bleedingRed,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _isTimerRunning ? '탭하여 일시정지' : '탭하여 시작',
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_remainingSeconds < _totalTimerSeconds)
          TextButton.icon(
            onPressed: _resetTimer,
            icon: const Icon(Icons.refresh),
            label: const Text('다시 시작'),
            style: TextButton.styleFrom(foregroundColor: AppColors.bleedingRed),
          ),
      ],
    );
  }

  Widget _buildWarning() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.warning, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber, color: AppColors.cautionOrange, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _currentStep.warningText!,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[800],
                height: 1.4,
              ),
            ),
          ),
        ],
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
                  color: AppColors.bleedingRed,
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
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: instruction.text,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.black,
                        ),
                      ),
                      if (instruction.actionRoute != null) ...[
                        const WidgetSpan(child: SizedBox(width: 8)),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                instruction.actionRoute!,
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.alertRed,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.alertRed.withValues(
                                      alpha: 0.3,
                                    ),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.favorite,
                                    size: 12,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    instruction.actionLabel ?? 'CPR',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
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
                    foregroundColor: AppColors.bleedingRed,
                    side: const BorderSide(
                      color: AppColors.bleedingRed,
                      width: 2,
                    ),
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
                  backgroundColor: AppColors.bleedingRed,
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
    _stopTimer();

    if (_isLastStep) {
      Navigator.pop(context);
    } else {
      setState(() {
        _currentStepIndex++;
        _resetTimer();
      });
    }
  }

  void _goToPreviousStep() {
    if (!_isFirstStep) {
      _stopTimer();
      setState(() {
        _currentStepIndex--;
        _resetTimer();
      });
    }
  }
}

// Data Models
class BleedingStep {
  final int stepNumber;
  final int totalSteps;
  final String title;
  final List<BleedingInstruction> instructions;
  final String imageAsset;
  final bool hasTimer;
  final String? warningText;

  BleedingStep({
    required this.stepNumber,
    required this.totalSteps,
    required this.title,
    required this.instructions,
    required this.imageAsset,
    this.hasTimer = false,
    this.warningText,
  });
}

class BleedingInstruction {
  final int number;
  final String text;
  final String? actionRoute;
  final String? actionLabel;

  BleedingInstruction({
    required this.number,
    required this.text,
    this.actionRoute,
    this.actionLabel,
  });
}
