import 'package:flutter/material.dart';

import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/job_controller.dart';
import '../routes.dart';

class ApplyPage extends StatelessWidget {
  const ApplyPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Pengajuan Proyek',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Landing Page UMKM Lokal'),
        const SizedBox(height: 8),
        const Text('Studio Kreasi Digital  ·  Menengah  ·  2 minggu'),
        const Divider(height: 28),
        const Text('Ceritakan alasanmu tertarik dengan proyek ini.'),
        const SizedBox(height: 12),
        LabeledInput(
          'Alasan pengajuan',
          hint: 'Jelaskan motivasimu...',
          maxLines: 4,
          controller: JobController.instance.motivation,
        ),
        const SizedBox(height: 16),
        const SectionTitle('Keterampilan relevan'),
        const SizedBox(height: 8),
        const Wrap(
          spacing: 8,
          children: [
            TagPill('UI/UX'),
            TagPill('Figma'),
            TagPill('Responsive Design'),
          ],
        ),
        const SizedBox(height: 16),
        LabeledInput(
          'Tautan portofolio',
          hint: 'https://...',
          controller: JobController.instance.portfolioLink,
        ),
        const SizedBox(height: 16),
        const AppCard(
          child: Text(
            'Saya menyetujui persyaratan proyek dan akan menyelesaikan tugas sebelum tenggat.',
          ),
        ),
        const SizedBox(height: 18),
        PrimaryButton(
          'Ajukan Job',
          onPressed: () {
            JobController.instance.appliedJobs.add('Landing Page UMKM Lokal');
            Navigator.pushNamed(context, Routes.applications);
          },
        ),
      ],
    ),
  );
}
