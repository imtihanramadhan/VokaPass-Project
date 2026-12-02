import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/auth_controller.dart';
import '../routes.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: '',
    showBack: false,
    child: Column(
      children: [
        const SizedBox(height: 34),
        const CircleAvatar(
          radius: 28,
          backgroundColor: AppColors.paleBlue,
          child: Icon(Icons.lock_outline, color: AppColors.blue),
        ),
        const SizedBox(height: 18),
        const Text(
          'Lupa Kata Sandi?',
          style: TextStyle(
            fontSize: 22,
            color: AppColors.navy,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Masukkan email terdaftar untuk menerima petunjuk pemulihan akun.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 28),
        LabeledInput(
          'Email',
          hint: 'alya.putri@email.com',
          controller: AuthController.instance.email,
        ),
        const SizedBox(height: 18),
        PrimaryButton(
          'Kirim Tautan Pemulihan',
          onPressed: () => Navigator.pushNamed(context, Routes.verify),
        ),
        const SizedBox(height: 16),
        const AppCard(
          child: Text(
            '✓  Tautan pemulihan telah dikirim. Periksa kotak masukmu.',
            style: TextStyle(color: AppColors.green),
          ),
        ),
        const SizedBox(height: 26),
        QuietLink(
          'Kembali ke Login',
          onTap: () => Navigator.pushNamed(context, Routes.login),
        ),
      ],
    ),
  );
}
