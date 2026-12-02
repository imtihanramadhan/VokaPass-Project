import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/job_controller.dart';
import '../routes.dart';

class ApplicationStatusPage extends StatelessWidget {
  const ApplicationStatusPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Status Pengajuan',
    showNavigation: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder<String>(
          valueListenable: JobController.instance.applicationTab,
          builder: (context, selected, _) => Wrap(
            spacing: 5,
            children: ['Semua', 'Menunggu', 'Diterima', 'Ditolak']
                .map(
                  (tab) => ChoiceChip(
                    label: Text(tab),
                    selected: selected == tab,
                    onSelected: (_) =>
                        JobController.instance.applicationTab.value = tab,
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 16),
        const ApplicationCard(
          title: 'Landing Page UMKM Lokal',
          company: 'Studio Kreasi Digital',
          status: 'Menunggu Seleksi',
          color: AppColors.amber,
          background: AppColors.paleAmber,
        ),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dashboard Inventori Sederhana',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const Text('Mitra Industri Nusantara'),
              const SizedBox(height: 12),
              const StatusBadge(
                'Diterima',
                color: AppColors.green,
                background: AppColors.paleGreen,
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                'Buka proyek',
                onPressed: () => Navigator.pushNamed(context, Routes.workroom),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const ApplicationCard(
          title: 'Katalog Produk Digital',
          company: 'Ruang Karya',
          status: 'Ditolak · Portofolio perlu dilengkapi',
          color: AppColors.red,
          background: AppColors.paleRed,
        ),
      ],
    ),
  );
}
