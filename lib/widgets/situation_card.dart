import 'package:flutter/material.dart';
import '../models/models.dart';
import '../utils/constants.dart';

class SituationCard extends StatelessWidget {
  final Situation situation;
  final VoidCallback onTap;

  const SituationCard({
    super.key,
    required this.situation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        side: BorderSide(color: situation.color.withOpacity(0.3), width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        child: Container(
          padding: const EdgeInsets.all(AppSizes.padding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: AppSizes.iconSize,
                height: AppSizes.iconSize,
                decoration: BoxDecoration(
                  color: situation.color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getIconForSituation(situation.id),
                  color: situation.color,
                  size: 28,
                ),
              ),
              const SizedBox(height: AppSizes.paddingSmall),
              Text(
                situation.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textBlack,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                situation.subtitle,
                style: const TextStyle(fontSize: 12, color: AppColors.softText),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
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
}
