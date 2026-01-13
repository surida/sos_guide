import 'package:flutter/material.dart';
import '../models/models.dart';
import '../utils/constants.dart';

class SituationCard extends StatefulWidget {
  final Situation situation;
  final VoidCallback onTap;

  const SituationCard({
    super.key,
    required this.situation,
    required this.onTap,
  });

  @override
  State<SituationCard> createState() => _SituationCardState();
}

class _SituationCardState extends State<SituationCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = widget.situation.color;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: widget.onTap,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: color.withValues(alpha: 0.1), width: 1),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
                spreadRadius: -4,
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Decorative background gradient
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        color.withValues(alpha: 0.05),
                        color.withValues(alpha: 0.01),
                      ],
                    ),
                  ),
                ),
              ),
              // Large decorative icon in background (faded)
              Positioned(
                right: -20,
                bottom: -20,
                child: Transform.rotate(
                  angle: -0.2,
                  child: Icon(
                    _getIconForSituation(widget.situation.id),
                    size: 100,
                    color: color.withValues(alpha: 0.05),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon Container
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        _getIconForSituation(widget.situation.id),
                        color: color,
                        size: 32,
                      ),
                    ),
                    const Spacer(),
                    // Text Content
                    Text(
                      widget.situation.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.situation.subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        color: AppColors.softText,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconForSituation(String id) {
    switch (id) {
      case 's_cpr':
        return Icons.favorite_rounded;
      case 's_bleeding':
        return Icons.water_drop_rounded;
      case 's_choking':
        return Icons.air_rounded;
      case 's_seizure':
        return Icons.psychology_rounded;
      case 's_burn':
        return Icons.local_fire_department_rounded;
      case 's_fire':
        return Icons.fire_extinguisher_rounded;
      case 's_earthquake':
        return Icons.landscape_rounded;
      default:
        return Icons.medical_services_rounded;
    }
  }
}
