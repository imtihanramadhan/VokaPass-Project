import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class AcademicCreditPage extends StatelessWidget {
  const AcademicCreditPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Pengakuan Akademik',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppCard(
          child: Text(
            'ⓘ  Persetujuan bergantung pada verifikasi perwakilan sekolah yang berwenang.',
            style: TextStyle(color: AppColors.blue),
          ),
        ),
        const SizedBox(height: 20),
        const SectionTitle('Proyek yang memenuhi syarat'),
        const SizedBox(height: 10),
        const AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Pemetaan Proses Produksi',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  StatusBadge(
                    'Layak diajukan',
                    color: AppColors.green,
                    background: AppColors.paleGreen,
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text('PKL / Produktif RPL'),
              SizedBox(height: 10),
              Text('▤  2 dokumen'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const SectionTitle('Dokumen pendukung'),
        const SizedBox(height: 10),
        const AppCard(
          child: Text('Unggah surat atau dokumen sekolah     Pilih File'),
        ),
        const SizedBox(height: 8),
        const AppCard(child: Text('Surat_Pengantar_PKL.pdf     ✓')),
        const SizedBox(height: 16),
        const Text(
          '☐  Saya menyatakan bahwa dokumen dan informasi yang diajukan benar.',
        ),
        const SizedBox(height: 16),
        PrimaryButton('Ajukan untuk Verifikasi', onPressed: () {}),
        const SizedBox(height: 20),
        const SectionTitle('Status pengajuan'),
        const SizedBox(height: 12),
        const Text(
          '🟢  Draf\n\n🔵  Menunggu Verifikasi\n\n◉  Keputusan Sekolah',
          style: TextStyle(height: 1.8),
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          'Lihat proyek',
          onPressed: () => Navigator.pushNamed(context, Routes.workroom),
        ),
      ],
    ),
  );
}
