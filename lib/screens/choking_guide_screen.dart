import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';

/// Choking Guide Screen - Based on CPR Guide Design
class ChokingGuideScreen extends StatefulWidget {
  final bool isInfantMode;
  const ChokingGuideScreen({super.key, required this.isInfantMode});

  @override
  State<ChokingGuideScreen> createState() => _ChokingGuideScreenState();
}

class _ChokingGuideScreenState extends State<ChokingGuideScreen> {
  int _currentStepIndex = 0;
  late bool _isInfantMode; // false = Adult/Child (>1yr), true = Infant (<1yr)

  @override
  void initState() {
    super.initState();
    _isInfantMode = widget.isInfantMode;
  }

  List<ChokingStep> get _steps {
    if (_isInfantMode) {
      // Infant Mode (< 1yr)
      return [
        ChokingStep(
          stepNumber: 1,
          totalSteps: 3,
          title: '등 두드리기 5회',
          instructions: [
            ChokingInstruction(
              number: 1,
              text:
                  '먼저 구조자의 팔 위에 아이의 얼굴이 아래를 향하도록 올려 떠받칩니다. 이때 아이의 얼굴이 가슴보다 낮은 위치에 오도록 합니다.',
            ),
            ChokingInstruction(
              number: 2,
              text: '손바닥으로 아이의 등을 5번 정도 연속해서 두드립니다.',
            ),
          ],
          imageAsset: 'assets/images/heimlich_illustrations/step4.png',
        ),
        ChokingStep(
          stepNumber: 2,
          totalSteps: 3,
          title: '가슴 밀어내기 5회',
          instructions: [
            ChokingInstruction(
              number: 1,
              text: '아이를 앞으로 돌려 양쪽 젖꼭지를 잇는 선의 바로 아래 가운데 지점을 두 손가락으로 5번 압박합니다.',
            ),
          ],
          imageAsset: 'assets/images/heimlich_illustrations/step5.png',
        ),
        ChokingStep(
          stepNumber: 3,
          totalSteps: 3,
          title: '반복 및 확인',
          instructions: [
            ChokingInstruction(
              number: 1,
              text: '이물질이 나올 때까지 반복하고 이물질이 확인되면 제거합니다.',
            ),
            ChokingInstruction(
              number: 2,
              text: '환자의 의식이 없어진 경우에는 환자를 눕힌 상태에서 심폐소생술을 시행해야 합니다.',
              actionRoute: '/cpr_guide',
              actionLabel: 'CPR 이동',
            ),
          ],
          imageAsset: 'assets/images/heimlich_illustrations/step4.png',
        ),
      ];
    } else {
      // Adult/Child Mode (> 1yr)
      return [
        ChokingStep(
          stepNumber: 1,
          totalSteps: 4,
          title: '상태 확인 및 기침 유도',
          instructions: [
            ChokingInstruction(
              number: 1,
              text: '환자가 소리를 낼 수 있거나 기침을 크게 한다면 방해하지 말고 지켜봅니다.',
            ),
            ChokingInstruction(
              number: 2,
              text: '소리를 못 내거나 기침을 못하면 즉시 119에 신고를 요청합니다.',
            ),
          ],
          imageAsset: 'assets/images/heimlich_illustrations/step1.png',
        ),
        ChokingStep(
          stepNumber: 2,
          totalSteps: 4,
          title: '등 두드리기 5회',
          instructions: [
            ChokingInstruction(number: 1, text: '환자의 등 뒤에 서서 허리를 약간 숙이게 합니다.'),
            ChokingInstruction(
              number: 2,
              text: '손바닥 꿈치로 등(양 날개뼈 사이)을 강하게 5회 두드립니다.',
            ),
          ],
          imageAsset: 'assets/images/heimlich_illustrations/step2.jpg',
        ),
        ChokingStep(
          stepNumber: 3,
          totalSteps: 4,
          title: '복부 밀어내기 5회',
          instructions: [
            ChokingInstruction(
              number: 1,
              text: '환자 뒤에서 허리를 감싸 안고, 배꼽과 명치 중간에 주먹 쥔 손의 엄지 면을 댑니다.',
            ),
            ChokingInstruction(
              number: 2,
              text: '다른 손으로 주먹을 감싸 쥐고, 안쪽 위쪽으로 강하게 5회 당겨 올립니다.',
            ),
            ChokingInstruction(number: 3, text: '명치나 갈비뼈를 압박하지 않도록 주의합니다.'),
          ],
          imageAsset: 'assets/images/heimlich_illustrations/step3.jpg',
        ),
        ChokingStep(
          stepNumber: 4,
          totalSteps: 4,
          title: '반복 및 주의사항',
          instructions: [
            ChokingInstruction(
              number: 1,
              text: '이물질이 나올 때까지 [등 두드리기]와 [복부 밀어내기]를 5회씩 반복합니다.',
            ),
            ChokingInstruction(
              number: 2,
              text: '환자가 의식을 잃으면 즉시 심폐소생술(CPR)을 시행하세요.',
              actionRoute: '/cpr_guide',
              actionLabel: 'CPR 이동',
            ),
            ChokingInstruction(
              number: 3,
              text: '회복 후에도 장기 손상 확인을 위해 반드시 병원에 가야 합니다.',
            ),
          ],
          imageAsset: 'assets/images/heimlich_illustrations/step3.jpg',
        ),
      ];
    }
  }

  ChokingStep get _currentStep => _steps[_currentStepIndex];
  bool get _isLastStep => _currentStepIndex == _steps.length - 1;

  void _call119() async {
    final Uri phoneUri = Uri(scheme: 'tel', path: '119');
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
                          const SizedBox(height: 24),
                          _buildInstructions(),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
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
      floatingActionButton: _buildNextButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildFloatingModeSwitch() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _isInfantMode = !_isInfantMode;
            _currentStepIndex = 0;
          });
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isInfantMode
                  ? AppColors.trustBlue
                  : AppColors.cautionOrange,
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
                _isInfantMode ? Icons.child_care : Icons.person,
                size: 16,
                color: _isInfantMode
                    ? AppColors.trustBlue
                    : AppColors.cautionOrange,
              ),
              const SizedBox(width: 6),
              Text(
                _isInfantMode ? '영아(<1세) 모드' : '성인/소아 모드',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: _isInfantMode
                      ? AppColors.trustBlue
                      : AppColors.cautionOrange,
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.swap_horiz, size: 16, color: Colors.grey[500]),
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
              '기도폐쇄 가이드',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          TextButton(
            onPressed: _call119,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.alertRed,
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            child: const Text(
              '119 호출',
              style: TextStyle(fontWeight: FontWeight.bold),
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
                  ? AppColors.airwayBlue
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
        color: AppColors.airwayBlue,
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
        height: 240,
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.grey[50]),
        child: Image.asset(
          _currentStep.imageAsset,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 200,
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
                  color: AppColors.airwayBlue,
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

  Widget _buildNextButton() {
    return Container(
      width: MediaQuery.of(context).size.width - 48,
      height: 56,
      margin: const EdgeInsets.only(bottom: 16),
      child: ElevatedButton(
        onPressed: () {
          if (_isLastStep) {
            Navigator.pop(context);
          } else {
            setState(() => _currentStepIndex++);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.airwayBlue,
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
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            if (!_isLastStep) ...[
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, size: 24),
            ],
          ],
        ),
      ),
    );
  }
}

class ChokingStep {
  final int stepNumber;
  final int totalSteps;
  final String title;
  final List<ChokingInstruction> instructions;
  final String imageAsset;

  ChokingStep({
    required this.stepNumber,
    required this.totalSteps,
    required this.title,
    required this.instructions,
    required this.imageAsset,
  });
}

class ChokingInstruction {
  final int number;
  final String text;
  final String? actionRoute;
  final String? actionLabel;

  ChokingInstruction({
    required this.number,
    required this.text,
    this.actionRoute,
    this.actionLabel,
  });
}
