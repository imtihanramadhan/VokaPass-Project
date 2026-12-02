import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'surface_widgets.dart';

class ApplicationCard extends StatelessWidget {
  const ApplicationCard({
    super.key,
    required this.title,
    required this.company,
    required this.status,
    required this.color,
    required this.background,
  });

  final String title, company, status;
  final Color color, background;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        Text(company, style: const TextStyle(color: AppColors.muted)),
        const SizedBox(height: 10),
        StatusBadge(status, color: color, background: background),
        const Divider(height: 24),
        const Text(
          'Dikirim 4 Jun 2025',
          style: TextStyle(color: AppColors.muted, fontSize: 12),
        ),
      ],
    ),
  );
}
