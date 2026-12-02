import 'package:flutter/material.dart';

import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/auth_controller.dart';
import '../routes.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthController.instance;
    return VokaPage(
      title: '',
      showBack: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Center(child: BrandMark()),
          const SizedBox(height: 24),
          const Text(
            'Selamat Datang Kembali',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 5),
          const Text('Masuk dan lanjutkan langkahmu menuju masa depan.'),
          const SizedBox(height: 24),
          LabeledInput(
            'Email atau nama pengguna',
            hint: 'Masukkan email atau nama pengguna',
            controller: auth.email,
          ),
          const SizedBox(height: 16),
          LabeledInput(
            'Kata sandi',
            hint: 'Masukkan kata sandi',
            controller: auth.password,
            obscure: true,
          ),
          ValueListenableBuilder<bool>(
            valueListenable: auth.rememberMe,
            builder: (context, remember, _) => Row(
              children: [
                Checkbox(
                  value: remember,
                  onChanged: (value) => auth.rememberMe.value = value ?? false,
                ),
                const Text('Ingat saya'),
                const Spacer(),
                QuietLink(
                  'Lupa Kata Sandi?',
                  onTap: () =>
                      Navigator.pushNamed(context, Routes.forgotPassword),
                ),
              ],
            ),
          ),
          PrimaryButton(
            'Masuk',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.home,
              (_) => false,
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: QuietLink(
              'Belum punya akun? Buat Akun',
              onTap: () => Navigator.pushNamed(context, Routes.register),
            ),
          ),
        ],
      ),
    );
  }
}
