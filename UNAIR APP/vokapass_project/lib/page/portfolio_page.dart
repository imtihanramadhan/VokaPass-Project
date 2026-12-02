import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Portofolio Saya',
    showNavigation: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AvatarBadge(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Alya Putri',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                  Text('Siswa RPL · SMK Teknologi Nusantara'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Pelajar yang tertarik pada desain produk digital dan pemecahan masalah.',
        ),
        const SizedBox(height: 12),
        const Wrap(
          spacing: 7,
          children: [
            TagPill('Figma'),
            TagPill('HTML'),
            TagPill('CSS'),
            TagPill('JavaScript'),
          ],
        ),
        const SizedBox(height: 22),
        const SectionTitle('Proyek pilihan'),
        const SizedBox(height: 10),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 112,
                decoration: BoxDecoration(
                  color: AppColors.paleBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Icon(
                    Icons.bar_chart_rounded,
                    color: AppColors.blue,
                    size: 55,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Landing Page UMKM Lokal',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Rancangan landing page responsif untuk membantu UMKM menjangkau pelanggan.',
              ),
              const SizedBox(height: 12),
              const StatusBadge('Bukti disetujui'),
              const SizedBox(height: 12),
              PrimaryButton(
                'Lihat bukti pengalaman',
                onPressed: () => Navigator.pushNamed(context, Routes.proof),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
