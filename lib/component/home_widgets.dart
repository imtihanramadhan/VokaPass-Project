import 'package:flutter/material.dart';

import '../routes.dart';
import 'app_theme.dart';
import 'identity_widgets.dart';
import 'job_widgets.dart';

class DashboardMetrics extends StatelessWidget {
  const DashboardMetrics({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    children: [
      Row(
        children: [
          Expanded(
            child: MetricCard('2', 'Tugas Aktif', Icons.assignment_outlined),
          ),
          SizedBox(width: 8),
          Expanded(
            child: MetricCard(
              '1',
              'Menunggu Review',
              Icons.schedule,
              color: AppColors.amber,
            ),
          ),
        ],
      ),
      SizedBox(height: 8),
      Row(
        children: [
          Expanded(
            child: MetricCard(
              '4',
              'Proyek Selesai',
              Icons.check_circle_outline,
              color: AppColors.green,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: MetricCard(
              '3',
              'Lencana Keahlian',
              Icons.workspace_premium_outlined,
              color: AppColors.purple,
            ),
          ),
        ],
      ),
    ],
  );
}

Widget homeSearch(BuildContext context) => InkWell(
  onTap: () => Navigator.pushNamed(context, Routes.explore),
  child: const ProjectSearchField(),
);
