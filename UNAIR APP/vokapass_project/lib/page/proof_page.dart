import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class ProofPage extends StatelessWidget {
  const ProofPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Bukti Keahlian',
    showBack: false,
    showNavigation: true,
    selectedPath: Routes.proof,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.menu_book_rounded,
                color: AppColors.purple,
                size: 30,
              ),
              const SizedBox(height: 18),
              const Text(
                'BUKTI PENGALAMAN DIGITAL',
                style: TextStyle(
                  color: AppColors.blue,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'UI/UX Design',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Bukti pengalaman ini diterbitkan melalui proyek VokaPass dan bukan merupakan sertifikat akreditasi resmi.',
              ),
              const Divider(height: 26),
              const ProofDetail('Proyek terkait', 'Landing Page UMKM Lokal'),
              const ProofDetail(
                'Penerbit/verifikator',
                'Studio Kreasi Digital',
              ),
              const ProofDetail(
                'Keterampilan',
                'UI/UX Design · Figma · Responsive Design',
              ),
              const ProofDetail('Tanggal terbit', '12 Juni 2025'),
              const StatusBadge(
                'Terverifikasi',
                color: AppColors.green,
                background: AppColors.paleGreen,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Ringkasan evaluasi'),
        const SizedBox(height: 10),
        const AppCard(
          child: Text('Skor akhir 92/100  ·  Kualitas hasil sangat baik'),
        ),
        const SizedBox(height: 14),
        PrimaryButton(
          'Lihat portofolio',
          onPressed: () => Navigator.pushNamed(context, Routes.portfolio),
        ),
      ],
    ),
  );
}
