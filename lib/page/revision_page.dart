import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class RevisionPage extends StatelessWidget {
  const RevisionPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Review dan Revisi',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Expanded(
              child: Text(
                'Dashboard Inventori Sederhana',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            StatusBadge(
              'Perlu Revisi',
              color: AppColors.amber,
              background: AppColors.paleAmber,
            ),
          ],
        ),
        const SizedBox(height: 7),
        const Text('Diperbarui 10 Juni 2025'),
        const SizedBox(height: 14),
        const AppCard(
          child: Text(
            'Rina Maheswari · Mentor Proyek\n\nAlur sudah jelas, tambahkan kondisi stok minimum dan perbaiki kontras label.',
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Checklist revisi'),
        const SizedBox(height: 8),
        const AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('☐  Tambahkan status stok minimum'),
              SizedBox(height: 12),
              Text('☐  Naikkan kontras teks label'),
              SizedBox(height: 12),
              Text('☑  Perbarui catatan keputusan desain'),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Komentar reviewer'),
        const SizedBox(height: 8),
        const AppCard(
          child: Text(
            'Alur sudah jelas, tambahkan kondisi stok minimum dan perbaiki kontras label.',
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Pengumpulan sebelumnya'),
        const SizedBox(height: 8),
        const AppCard(
          child: Text('▤  dashboard-inventori-v1.zip             Lihat'),
        ),
        const SizedBox(height: 18),
        const AppCard(child: Text('☁  Unggah file revisi')),
        const SizedBox(height: 12),
        PrimaryButton(
          'Kirim revisi',
          onPressed: () => Navigator.pushNamed(context, Routes.submission),
        ),
      ],
    ),
  );
}
