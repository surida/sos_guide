import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/settings_provider.dart';
import '../utils/constants.dart';

class SeizureGuideScreen extends StatefulWidget {
  const SeizureGuideScreen({super.key});

  @override
  State<SeizureGuideScreen> createState() => _SeizureGuideScreenState();
}

class _SeizureGuideScreenState extends State<SeizureGuideScreen> {
  int _currentStepIndex = 0;

  final List<SeizureStep> _steps = [
    SeizureStep(
      stepNumber: 1,
      totalSteps: 4,
      title: '주변 안전 확보',
      instructions: [
        SeizureInstruction(
          number: 1,
          text: '환자가 다칠 수 있는 날카롭거나 딱딱한 물건을 주변에서 멀리 치우세요.',
        ),
        SeizureInstruction(number: 2, text: '머리 밑에 옷이나 부드러운 것을 받쳐 머리를 보호합니다.'),
        SeizureInstruction(
          number: 3,
          text: '넥타이나 단추를 풀어 옷을 느슨하게 하고 숨쉬기 편하게 합니다.',
        ),
      ],
      imageAsset: 'assets/images/seizure_illustrations/step1_safety.png',
    ),
    SeizureStep(
      stepNumber: 2,
      totalSteps: 4,
      title: '옆으로 눕히기',
      instructions: [
        SeizureInstruction(
          number: 1,
          text: '환자를 절대 똑바로 눕히지 마세요. 혀나 구토물이 기도를 막을 수 있습니다.',
        ),
        SeizureInstruction(
          number: 2,
          text: '몸을 옆으로 눕혀 기도를 확보하고, 구토물이 자연스럽게 나오게 합니다.',
        ),
        SeizureInstruction(number: 3, text: '몸을 억지로 잡거나 누르지 말고 자연스럽게 둡니다.'),
      ],
      imageAsset: 'assets/images/seizure_illustrations/step2_side.png',
      warningText: '입에 이물질이 있어도 억지로 벌리거나 손가락을 넣지 마세요.',
    ),
    SeizureStep(
      stepNumber: 3,
      totalSteps: 4,
      title: '관찰 및 금기사항',
      instructions: [
        SeizureInstruction(
          number: 1,
          text: '물이나 약 등 아무것도 먹이지 마세요. (기도로 넘어가 위험할 수 있습니다)',
        ),
        SeizureInstruction(
          number: 2,
          text: '입술이 파래지거나 숨을 잠깐 멈춰도 놀라지 마세요. 발작이 멈추면 회복됩니다.',
        ),
        SeizureInstruction(number: 3, text: '발작 중에는 심폐소생술(CPR)을 하지 않습니다.'),
        SeizureInstruction(number: 4, text: '발작이 시작된 시간을 체크하여 지속 시간을 확인하세요.'),
      ],
      imageAsset: 'assets/images/seizure_illustrations/step3_donts.png',
    ),
    SeizureStep(
      stepNumber: 4,
      totalSteps: 4,
      title: '긴급 신고 및 회복',
      instructions: [
        SeizureInstruction(
          number: 1,
          text: '발작이 5분 이상 지속되면 즉시 긴급 신고를 하고 병원으로 가야 합니다.',
        ),
        SeizureInstruction(
          number: 2,
          text: '발작이 멈추면 환자가 완전히 정신이 들 때까지 옆에서 지켜보세요.',
        ),
        SeizureInstruction(number: 3, text: '의식이 돌아오면 다정하게 안심시켜 줍니다.'),
      ],
      imageAsset: 'assets/images/seizure_illustrations/step4_call.png',
    ),
  ];

  SeizureStep get _currentStep => _steps[_currentStepIndex];
  bool get _isFirstStep => _currentStepIndex == 0;
  bool get _isLastStep => _currentStepIndex == _steps.length - 1;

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
              child: SingleChildScrollView(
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
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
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
              '발작/뇌전증 응급처치',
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
                  ? const Color(0xFF673AB7) // Deep Purple for seizure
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
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Color(0xFF673AB7), // Deep Purple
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
          const Icon(
            Icons.warning_amber,
            color: AppColors.cautionOrange,
            size: 24,
          ),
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
                decoration: const BoxDecoration(
                  color: Color(0xFF673AB7), // Deep Purple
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
                child: Text(
                  instruction.text,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  static const _seizureColor = Color(0xFF673AB7); // Deep Purple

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
                    foregroundColor: _seizureColor,
                    side: const BorderSide(color: _seizureColor, width: 2),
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
                  backgroundColor: _seizureColor,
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
    if (_isLastStep) {
      Navigator.pop(context);
    } else {
      setState(() => _currentStepIndex++);
    }
  }

  void _goToPreviousStep() {
    if (!_isFirstStep) {
      setState(() => _currentStepIndex--);
    }
  }
}

// Data Models
class SeizureStep {
  final int stepNumber;
  final int totalSteps;
  final String title;
  final List<SeizureInstruction> instructions;
  final String imageAsset;
  final String? warningText;

  SeizureStep({
    required this.stepNumber,
    required this.totalSteps,
    required this.title,
    required this.instructions,
    required this.imageAsset,
    this.warningText,
  });
}

class SeizureInstruction {
  final int number;
  final String text;

  SeizureInstruction({required this.number, required this.text});
}
