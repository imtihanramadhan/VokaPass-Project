import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/job_controller.dart';
import '../routes.dart';

class ProjectDetailPage extends StatelessWidget {
  const ProjectDetailPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Detail Proyek',
    action: ValueListenableBuilder<int>(
      valueListenable: JobController.instance.bookmarkRevision,
      builder: (context, _, _) => IconButton(
        onPressed: () =>
            JobController.instance.toggleBookmark('Landing Page UMKM Lokal'),
        icon: Icon(
          JobController.instance.bookmarks.contains('Landing Page UMKM Lokal')
              ? Icons.bookmark
              : Icons.bookmark_border,
          color: AppColors.blue,
        ),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TagPill('Proyek contoh'),
        const SizedBox(height: 12),
        const Text(
          'Landing Page UMKM Lokal',
          style: TextStyle(
            fontSize: 21,
            color: AppColors.navy,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        const Text('▦  Studio Kreasi Digital'),
        const SizedBox(height: 8),
        const Text('Menengah  ·  2 minggu  ·  Berakhir 12 Jun'),
        const SizedBox(height: 22),
        const SectionTitle('Tentang proyek'),
        const SizedBox(height: 8),
        const Text(
          'Buat landing page responsif yang membantu usaha lokal memperkenalkan produk dan menerima pesanan online.',
        ),
        const SizedBox(height: 18),
        const SectionTitle('Tujuan'),
        const SizedBox(height: 8),
        const Text(
          '• Meningkatkan kehadiran digital\n• Menyusun alur informasi yang jelas\n• Membuat prototipe siap diuji',
        ),
        const SizedBox(height: 18),
        const SectionTitle('Keterampilan yang dibutuhkan'),
        const SizedBox(height: 8),
        const Wrap(
          spacing: 7,
          children: [
            TagPill('UI/UX'),
            TagPill('Figma'),
            TagPill('Responsive Design'),
          ],
        ),
        const SizedBox(height: 18),
        const SectionTitle('Deliverables'),
        const SizedBox(height: 8),
        const AppCard(
          child: Text(
            '□  Wireframe\n\n□  Prototipe high-fidelity\n\n□  Catatan keputusan desain',
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Reward'),
        const SizedBox(height: 8),
        const Text('Poin nilai akademik  ·  Bayaran sesuai kebijakan industri'),
        const SizedBox(height: 18),
        PrimaryButton(
          'Ajukan Job',
          onPressed: () => Navigator.pushNamed(context, Routes.apply),
        ),
      ],
    ),
  );
}
