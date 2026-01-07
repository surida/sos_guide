import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/settings_provider.dart';
import '../utils/constants.dart';
import '../widgets/emergency_call_button.dart';
import '../widgets/step_indicator.dart';
import '../widgets/timer_widget.dart';
import '../widgets/metronome_widget.dart';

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
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SettingsProvider>().loadSettings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final customContact = context.watch<SettingsProvider>().emergencyContact;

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
      floatingActionButton: EmergencyCallButton(
        customContact: customContact.isNotEmpty ? customContact : null,
        borderColor: widget.situation.id == 's_cpr' ? Colors.white : null,
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: widget.situation.color,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.padding,
        vertical: AppSizes.paddingSmall,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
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
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Step ${_currentStepIndex + 1} / ${widget.situation.steps.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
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
                  _currentStep.title.isNotEmpty
                      ? _currentStep.title
                      : widget.situation.title,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                if (_currentStep.title.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    widget.situation.title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.softText,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
                const SizedBox(height: AppSizes.paddingSmall),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      left: BorderSide(color: widget.situation.color, width: 4),
                    ),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    _currentStep.text,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),
                ),
                if (_currentStep.hasTimer) ...[
                  const SizedBox(height: AppSizes.paddingLarge),
                  TimerWidget(
                    key: ValueKey('timer_$_currentStepIndex'),
                    durationSeconds: _currentStep.timerSeconds,
                    onComplete: _onTimerComplete,
                    color: widget.situation.color,
                  ),
                ],
                if (_currentStep.hasMetronome) ...[
                  const SizedBox(height: AppSizes.paddingLarge),
                  MetronomeWidget(
                    key: ValueKey('metronome_$_currentStepIndex'),
                    targetCount: _currentStep.metronomeCount,
                    bpm: _currentStep.metronomeBpm,
                    onComplete: _onMetronomeComplete,
                    color: widget.situation.color,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageSection() {
    // Determine scale and offset based on specific steps to center content
    double scale = 1.0;
    double offsetX = 0.0;
    double offsetY = 0.0;

    if (widget.situation.id == 's_cpr') {
      if (_currentStepIndex == 0 ||
          _currentStepIndex == 2 ||
          _currentStepIndex == 4) {
        scale = 1.1;
        offsetX = 30.0;
        offsetY = 15.0;
      }
    }

    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: _currentStep.image.isNotEmpty
          ? ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              child: Transform.translate(
                offset: Offset(offsetX, offsetY),
                child: Transform.scale(
                  scale: scale,
                  child: Image.asset(
                    _currentStep.image,
                    fit: BoxFit.contain,
                    width: double.infinity,
                    alignment: Alignment.center,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildPlaceholderImage();
                    },
                  ),
                ),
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
            color: widget.situation.color.withOpacity(0.5),
          ),
          const SizedBox(height: 8),
          Text(
            'Step ${_currentStepIndex + 1}',
            style: TextStyle(
              fontSize: 16,
              color: widget.situation.color.withOpacity(0.5),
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

  Widget _buildNavigation(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.padding),
      decoration: BoxDecoration(
        color: AppColors.medicalWhite,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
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
            activeColor: widget.situation.color,
          ),
          const SizedBox(height: AppSizes.padding),
          Row(
            children: [
              if (!_isFirstStep)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _goToPreviousStep,
                    icon: Icon(Icons.arrow_back, color: widget.situation.color),
                    label: Text(
                      AppStrings.previousStep,
                      style: TextStyle(color: widget.situation.color),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, AppSizes.buttonHeight),
                      side: BorderSide(color: widget.situation.color),
                    ),
                  ),
                ),
              if (!_isFirstStep) const SizedBox(width: AppSizes.padding),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isLastStep
                      ? () => Navigator.pop(context)
                      : _goToNextStep,
                  icon: Icon(
                    _isLastStep ? Icons.check : Icons.arrow_forward,
                    color: Colors.white,
                  ),
                  label: Text(_isLastStep ? '완료' : AppStrings.nextStep),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.situation.color,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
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

  void _onTimerComplete() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('타이머가 완료되었습니다.'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _onMetronomeComplete() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('30회 압박 완료! 인공호흡을 2회 실시하세요.'),
        backgroundColor: AppColors.success,
        duration: Duration(seconds: 2),
      ),
    );
  }
}
