import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../component/task_widgets.dart';
import '../controller/task_controller.dart';
import '../routes.dart';

class WorkroomPage extends StatelessWidget {
  const WorkroomPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Ruang Pengerjaan',
    showNavigation: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Expanded(
              child: Text(
                'Dashboard Inventori Sederhana',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
            ),
            StatusBadge('Sedang Dikerjakan'),
          ],
        ),
        const SizedBox(height: 8),
        const Text('Tenggat 18 Juni 2025'),
        const SizedBox(height: 18),
        ValueListenableBuilder<int>(
          valueListenable: TaskController.instance.progressValue,
          builder: (context, progress, _) => AppCard(
            child: Column(
              children: [
                Row(
                  children: [
                    const Text('Progres tugas'),
                    const Spacer(),
                    Text(
                      '$progress%',
                      style: const TextStyle(color: AppColors.blue),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: progress / 100, minHeight: 6),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Instruksi tugas'),
        const SizedBox(height: 8),
        const Text(
          'Buat dashboard inventori sederhana untuk membantu pengguna memantau stok produk secara cepat dan teratur.',
        ),
        const SizedBox(height: 18),
        const SectionTitle('Deliverables'),
        const SizedBox(height: 8),
        const DeliverableChecklist(),
        const SizedBox(height: 18),
        PrimaryButton(
          'Kumpulkan hasil',
          onPressed: () => Navigator.pushNamed(context, Routes.submission),
        ),
      ],
    ),
  );
}
