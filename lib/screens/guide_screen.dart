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
      decoration: BoxDecoration(
        color: widget.situation.color,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: widget.situation.color.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSizes.padding,
        12,
        AppSizes.padding,
        24,
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  onPressed: () => Navigator.pop(context),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    padding: const EdgeInsets.all(8),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      widget.situation.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                  onPressed: () => Navigator.pop(context),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    padding: const EdgeInsets.all(8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Modern Progress Indicator
            Row(
              children: [
                Text(
                  'Step ${_currentStepIndex + 1}',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const Spacer(),
                Text(
                  '${widget.situation.steps.length}',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (_currentStepIndex + 1) / widget.situation.steps.length,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 24), // Added top spacing
          _buildImageSection(),
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Column(
                    key: ValueKey<int>(_currentStepIndex),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _currentStep.title.isNotEmpty
                            ? _currentStep.title
                            : widget.situation.title,
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(fontSize: 28, height: 1.2),
                      ),
                      if (_currentStep.title.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: widget.situation.color.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            widget.situation.title,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: widget.situation.color,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withValues(alpha: 0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: widget.situation.color.withValues(
                                alpha: 0.1,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.info_outline_rounded,
                              color: widget.situation.color,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              _currentStep.text,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    height: 1.6,
                                    fontSize: 17,
                                    color: const Color(0xFF374151),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
                const SizedBox(height: 40), // Bottom padding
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
            color: Colors.black.withValues(alpha: 0.05),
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
            color: widget.situation.color.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 8),
          Text(
            'Step ${_currentStepIndex + 1}',
            style: TextStyle(
              fontSize: 16,
              color: widget.situation.color.withValues(alpha: 0.5),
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
      case 's_seizure':
        return Icons.psychology;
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
                      backgroundColor: Colors.white,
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
