import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/certificate_controller.dart';
import '../controller/evaluation_controller.dart';
import '../routes.dart';

class EvaluationPage extends StatelessWidget {
  const EvaluationPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Evaluasi Proyek',
    showNavigation: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                EvaluationController.projectName,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            const StatusBadge('Disetujui'),
          ],
        ),
        const Text('Selesai pada 02 Juni 2025'),
        const SizedBox(height: 16),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Skor akhir', style: TextStyle(color: AppColors.muted)),
              Text(
                '${EvaluationController.score}/100',
                style: const TextStyle(
                  fontSize: 34,
                  color: AppColors.blue,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text('Proyek berhasil divalidasi'),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Rubrik penilaian'),
        const SizedBox(height: 8),
        AppCard(
          child: Column(
            children: EvaluationController.rubric
                .map((item) => ScoreRow(item.$1, '${item.$2}/${item.$3}'))
                .toList(),
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Feedback mentor'),
        const SizedBox(height: 8),
        const AppCard(
          child: Text(
            'Hasil pekerjaan sangat baik. Alur jelas dan sesuai kebutuhan proyek.',
          ),
        ),
        const SizedBox(height: 18),
        ValueListenableBuilder<bool>(
          valueListenable: CertificateController.instance.isPrinting,
          builder: (context, isPrinting, _) => PrimaryButton(
            isPrinting ? 'Menyiapkan Sertifikat...' : 'Cetak Sertifikat PDF',
            icon: Icons.print_outlined,
            onPressed: isPrinting
                ? null
                : () =>
                    CertificateController.instance.printCertificate(context),
          ),
        ),
        const SizedBox(height: 10),
        PrimaryButton(
          'Lihat Bukti Pengalaman',
          onPressed: () => Navigator.pushNamed(context, Routes.proof),
        ),
      ],
    ),
  );
}
