import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class VerifyAccountPage extends StatelessWidget {
  const VerifyAccountPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: '',
    showBack: false,
    child: Column(
      children: [
        const SizedBox(height: 26),
        const CircleAvatar(
          radius: 28,
          backgroundColor: AppColors.paleBlue,
          child: Icon(Icons.mail_outline, color: AppColors.blue),
        ),
        const SizedBox(height: 18),
        const Text(
          'Verifikasi Akun',
          style: TextStyle(
            fontSize: 22,
            color: AppColors.navy,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Masukkan kode verifikasi yang dikirim ke email terdaftarmu.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        const TextField(
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 6,
          decoration: InputDecoration(hintText: '2  8  4  6  _  _'),
        ),
        const Text(
          'Kode berlaku selama 10 menit',
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 8),
        const Text('Email dikirim ke a***@sekolah.sch.id'),
        const SizedBox(height: 20),
        PrimaryButton(
          'Verifikasi',
          onPressed: () => Navigator.pushNamed(context, Routes.profileSetup),
        ),
        const SizedBox(height: 12),
        const AppCard(
          child: Text(
            '✓  Kode siap diverifikasi.',
            style: TextStyle(color: AppColors.green),
          ),
        ),
        const SizedBox(height: 16),
        const QuietLink('Kirim ulang kode', onTap: _noop),
        const SizedBox(height: 18),
        QuietLink(
          'Ganti email',
          onTap: () => Navigator.pushNamed(context, Routes.register),
        ),
      ],
    ),
  );
}

void _noop() {}
