import 'package:flutter/material.dart';
import '../models/models.dart';
import '../utils/constants.dart';
import '../widgets/step_indicator.dart';

class GuideScreen extends StatefulWidget {
  final Situation situation;

  const GuideScreen({super.key, required this.situation});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  int _currentStepIndex = 0;

  GuideStep get _currentStep => widget.situation.steps[_currentStepIndex];
  bool get _isFirstStep => _currentStepIndex == 0;
  bool get _isLastStep =>
      _currentStepIndex == widget.situation.steps.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(child: _buildStepContent(context)),
            _buildNavigation(context),
          ],
        ),
      ),
      floatingActionButton: _buildEmergencyFab(context),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.padding,
        vertical: AppSizes.paddingSmall,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.calmGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Step ${_currentStepIndex + 1} / ${widget.situation.steps.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textBlack,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildImageSection(),
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.situation.title,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: AppSizes.paddingSmall),
                Text(
                  _currentStep.text,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(height: 1.6),
                ),
                if (_currentStep.hasTimer) ...[
                  const SizedBox(height: AppSizes.paddingLarge),
                  _buildTimerSection(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageSection() {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.trustBlue.withValues(alpha: 0.1),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: _currentStep.image.isNotEmpty
          ? ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              child: Image.asset(
                _currentStep.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return _buildPlaceholderImage();
                },
              ),
            )
          : _buildPlaceholderImage(),
    );
  }

  Widget _buildPlaceholderImage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _getStepIcon(),
            size: 80,
            color: AppColors.trustBlue.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 8),
          Text(
            'Step ${_currentStepIndex + 1}',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.trustBlue.withValues(alpha: 0.5),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getStepIcon() {
    switch (widget.situation.id) {
      case 's_cpr':
        return Icons.favorite;
      case 's_bleeding':
        return Icons.water_drop;
      case 's_choking':
        return Icons.air;
      case 's_burn':
        return Icons.local_fire_department;
      case 's_earthquake':
        return Icons.vibration;
      case 's_fire':
        return Icons.whatshot;
      default:
        return Icons.emergency;
    }
  }

  Widget _buildTimerSection() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.padding),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.timer, color: AppColors.warning),
          const SizedBox(width: AppSizes.paddingSmall),
          Text(
            '타이머: ${_formatDuration(_currentStep.timerSeconds)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textBlack,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  Widget _buildNavigation(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.padding),
      decoration: BoxDecoration(
        color: AppColors.medicalWhite,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          StepIndicator(
            currentStep: _currentStepIndex,
            totalSteps: widget.situation.steps.length,
          ),
          const SizedBox(height: AppSizes.padding),
          Row(
            children: [
              if (!_isFirstStep)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _goToPreviousStep,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text(AppStrings.previousStep),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, AppSizes.buttonHeight),
                    ),
                  ),
                ),
              if (!_isFirstStep) const SizedBox(width: AppSizes.padding),
              Expanded(
                flex: _isFirstStep ? 1 : 1,
                child: ElevatedButton.icon(
                  onPressed: _isLastStep
                      ? () => Navigator.pop(context)
                      : _goToNextStep,
                  icon: Icon(_isLastStep ? Icons.check : Icons.arrow_forward),
                  label: Text(_isLastStep ? '완료' : AppStrings.nextStep),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyFab(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () => _showEmergencyCallDialog(context),
      backgroundColor: AppColors.alertRed,
      icon: const Icon(Icons.phone, color: AppColors.medicalWhite),
      label: const Text(
        AppStrings.callEmergency,
        style: TextStyle(
          color: AppColors.medicalWhite,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _goToNextStep() {
    if (!_isLastStep) {
      setState(() => _currentStepIndex++);
    }
  }

  void _goToPreviousStep() {
    if (!_isFirstStep) {
      setState(() => _currentStepIndex--);
    }
  }

  void _showEmergencyCallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('119 신고'),
        content: const Text('119에 전화를 거시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // url_launcher will be implemented in M3
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.alertRed,
            ),
            child: const Text('전화하기'),
          ),
        ],
      ),
    );
  }
}
