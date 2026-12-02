import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/profile_controller.dart';
import '../routes.dart';

class ProfileSetupPage extends StatelessWidget {
  const ProfileSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = ProfileController.instance;
    return VokaPage(
      title: 'Lengkapi Profilmu',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LinearProgressIndicator(value: .4),
          const SizedBox(height: 8),
          const Align(
            alignment: Alignment.centerRight,
            child: Text('Profil 40% lengkap'),
          ),
          const SizedBox(height: 20),
          const Center(
            child: CircleAvatar(
              radius: 38,
              backgroundColor: AppColors.paleBlue,
              child: Icon(
                Icons.camera_alt_outlined,
                color: AppColors.blue,
                size: 28,
              ),
            ),
          ),
          const Center(child: Text('Tambah foto (opsional)')),
          const SizedBox(height: 18),
          LabeledInput('Nama lengkap', controller: profile.name),
          const SizedBox(height: 14),
          LabeledInput('Nama sekolah', controller: profile.school),
          const SizedBox(height: 14),
          const Text('Kelas'),
          const SizedBox(height: 6),
          const StatusBadge('XI  ⌄'),
          const SizedBox(height: 14),
          const Text('Jurusan atau kompetensi keahlian'),
          const SizedBox(height: 6),
          const StatusBadge('Rekayasa Perangkat Lunak  ⌄'),
          const SizedBox(height: 18),
          const SectionTitle('Minat keterampilan'),
          const SizedBox(height: 8),
          ValueListenableBuilder<Set<String>>(
            valueListenable: profile.selectedSkills,
            builder: (context, selected, _) => Wrap(
              spacing: 7,
              children: ['UI/UX', 'Figma', 'HTML/CSS', 'Komunikasi']
                  .map(
                    (skill) => FilterChip(
                      label: Text(skill),
                      selected: selected.contains(skill),
                      onSelected: (_) => profile.toggleSkill(skill),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            'Simpan dan Lanjutkan',
            onPressed: () {
              profile.profileProgress.value = 100;
              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.home,
                (_) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
