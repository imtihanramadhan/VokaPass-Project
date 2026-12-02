import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Profil Saya',
    showBack: false,
    showNavigation: true,
    selectedPath: Routes.profile,
    action: IconButton(
      onPressed: () => Navigator.pushNamed(context, Routes.settings),
      icon: const Icon(Icons.settings_outlined),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AvatarBadge(initials: 'AP', size: 60),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Alya Putri',
                    style: TextStyle(
                      fontSize: 19,
                      color: AppColors.navy,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text('SMK Teknologi Nusantara'),
                  Text('Kelas XI · Rekayasa Perangkat Lunak'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const SectionTitle('Tentang saya'),
        const SizedBox(height: 8),
        const Text(
          'Siswa Rekayasa Perangkat Lunak yang tertarik pada desain digital dan pengembangan produk teknologi yang bermanfaat.',
        ),
        const SizedBox(height: 22),
        const SectionTitle('Keterampilan'),
        const Wrap(
          spacing: 7,
          runSpacing: 7,
          children: [
            TagPill('UI/UX'),
            TagPill('Figma'),
            TagPill('HTML/CSS'),
            TagPill('Komunikasi'),
          ],
        ),
        const SizedBox(height: 22),
        const SectionTitle('Ringkasan pengalaman'),
        const SizedBox(height: 10),
        const Row(
          children: [
            Expanded(
              child: MetricCard(
                '4',
                'proyek selesai',
                Icons.assignment_turned_in_outlined,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: MetricCard(
                '3',
                'skill tervalidasi',
                Icons.verified_outlined,
                color: AppColors.purple,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        PrimaryButton(
          'Edit Profil',
          onPressed: () => Navigator.pushNamed(context, Routes.profileSetup),
        ),
        const SizedBox(height: 10),
        PrimaryButton(
          'Portofolio publik',
          onPressed: () => Navigator.pushNamed(context, Routes.portfolio),
        ),
      ],
    ),
  );
}
