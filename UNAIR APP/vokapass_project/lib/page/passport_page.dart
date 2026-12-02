import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class SkillPassportPage extends StatelessWidget {
  const SkillPassportPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Skill Passport',
    showNavigation: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Bukti perjalanan keterampilan dan pengalaman industrimu.'),
        const SizedBox(height: 16),
        const AppCard(
          child: Row(
            children: [
              Text(
                '72%',
                style: TextStyle(
                  fontSize: 29,
                  color: AppColors.blue,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Perkembangan hebat!',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text('4 proyek disetujui'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const SectionTitle('Keterampilan tervalidasi'),
        const SizedBox(height: 10),
        const Wrap(
          spacing: 7,
          runSpacing: 7,
          children: [
            TagPill('UI/UX Design'),
            TagPill('Figma'),
            TagPill('Analisis Proses'),
            TagPill('Komunikasi'),
          ],
        ),
        const SizedBox(height: 20),
        const SectionTitle('Pengalaman industri'),
        const SizedBox(height: 10),
        const AppCard(
          child: Text(
            'Pemetaan Proses Produksi\nMitra Industri Nusantara\n✓ Tervalidasi · selesai 02 Jun 2025',
          ),
        ),
        const SizedBox(height: 10),
        const AppCard(
          child: Text(
            'Landing Page UMKM Lokal\nStudio Kreasi Digital\n✓ Tervalidasi · selesai 12 Jun 2025',
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          'Lihat Portofolio',
          onPressed: () => Navigator.pushNamed(context, Routes.portfolio),
        ),
        const SizedBox(height: 10),
        PrimaryButton(
          'Bagikan Profil',
          onPressed: () => Navigator.pushNamed(context, Routes.profile),
        ),
      ],
    ),
  );
}
