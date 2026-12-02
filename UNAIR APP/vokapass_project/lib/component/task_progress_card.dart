import 'package:flutter/material.dart';

import '../routes.dart';
import 'action_widgets.dart';
import 'app_theme.dart';
import 'surface_widgets.dart';

class TaskProgressCard extends StatelessWidget {
  const TaskProgressCard({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Dashboard Inventori Sederhana',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
            ),
            const StatusBadge('Aktif'),
          ],
        ),
        const SizedBox(height: 10),
        const Row(
          children: [
            Icon(Icons.calendar_today, size: 15, color: AppColors.muted),
            SizedBox(width: 8),
            Text(
              'Deadline 18 Jun',
              style: TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Row(
          children: [
            Text(
              'Progres tugas',
              style: TextStyle(color: AppColors.muted, fontSize: 12),
            ),
            Spacer(),
            Text(
              '46%',
              style: TextStyle(
                color: AppColors.blue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        const LinearProgressIndicator(
          value: .46,
          minHeight: 6,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        if (!compact) ...[
          const SizedBox(height: 14),
          PrimaryButton(
            'Lanjutkan Tugas',
            onPressed: () => Navigator.pushNamed(context, Routes.workroom),
          ),
        ],
      ],
    ),
  );
}
