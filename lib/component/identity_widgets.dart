import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'surface_widgets.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        'assets/brand/vokapass_logo.png',
        width: compact ? 132 : 200,
        height: compact ? 132 : 200,
        fit: BoxFit.contain,
        semanticLabel: 'Logo VokaPass',
      ),
    ],
  );
}

class BrandIcon extends StatelessWidget {
  const BrandIcon({super.key, this.size = 42});

  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: EdgeInsets.all(size * .12),
    decoration: BoxDecoration(
      color: AppColors.paleBlue,
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.border),
    ),
    child: Image.asset(
      'assets/brand/vokapass_icon.png',
      fit: BoxFit.contain,
      semanticLabel: 'Logo VokaPass',
    ),
  );
}

class AvatarBadge extends StatelessWidget {
  const AvatarBadge({super.key, this.initials = 'AP', this.size = 46});

  final String initials;
  final double size;

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: size / 2,
    backgroundColor: AppColors.paleBlue,
    child: Text(
      initials,
      style: TextStyle(
        color: AppColors.blue,
        fontWeight: FontWeight.w700,
        fontSize: size * .32,
      ),
    ),
  );
}

class MetricCard extends StatelessWidget {
  const MetricCard(
    this.value,
    this.label,
    this.icon, {
    super.key,
    this.color = AppColors.blue,
  });

  final String value;
  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: 13,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: color),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            color: AppColors.navy,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.muted, fontSize: 11),
        ),
      ],
    ),
  );
}
