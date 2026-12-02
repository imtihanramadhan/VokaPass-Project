import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class NewPasswordPage extends StatelessWidget {
  const NewPasswordPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: '',
    showBack: false,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 28),
        const Text(
          'Buat Kata Sandi Baru',
          style: TextStyle(
            fontSize: 22,
            color: AppColors.navy,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Gunakan kata sandi baru yang kuat untuk menjaga akunmu tetap aman.',
        ),
        const SizedBox(height: 26),
        const LabeledInput('Kata sandi baru', hint: '••••••••', obscure: true),
        const SizedBox(height: 18),
        const LabeledInput(
          'Konfirmasi kata sandi',
          hint: '••••••••',
          obscure: true,
        ),
        const SizedBox(height: 18),
        const AppCard(
          child: Text(
            '✓  Minimal 8 karakter\n\n✓  Mengandung huruf besar dan angka\n\n✓  Kata sandi cocok',
            style: TextStyle(height: 1.3, color: AppColors.green),
          ),
        ),
        const SizedBox(height: 22),
        PrimaryButton(
          'Simpan Kata Sandi',
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.login,
            (_) => false,
          ),
        ),
      ],
    ),
  );
}
