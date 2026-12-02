import 'package:flutter/material.dart';

import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/auth_controller.dart';
import '../routes.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthController.instance;
    return VokaPage(
      title: '',
      showBack: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: BrandMark(compact: true)),
          const SizedBox(height: 22),
          const Text(
            'Buat Akun VokaPass',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const Text(
            'Mulai perjalananmu membangun keterampilan dan pengalaman.',
          ),
          const SizedBox(height: 18),
          LabeledInput(
            'Nama lengkap',
            hint: 'Masukkan nama lengkap',
            controller: auth.fullName,
          ),
          const SizedBox(height: 14),
          LabeledInput('Email', hint: 'nama@email.com', controller: auth.email),
          const SizedBox(height: 14),
          LabeledInput(
            'Kata sandi',
            hint: 'Minimal 8 karakter',
            controller: auth.password,
            obscure: true,
          ),
          const SizedBox(height: 14),
          LabeledInput(
            'Konfirmasi kata sandi',
            hint: 'Ulangi kata sandi',
            controller: auth.confirmPassword,
            obscure: true,
          ),
          const SizedBox(height: 8),
          ValueListenableBuilder<bool>(
            valueListenable: auth.acceptedTerms,
            builder: (context, accepted, _) => Material(
              color: Colors.white,
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: accepted,
                title: const Text(
                  'Saya menyetujui Syarat Layanan dan Kebijakan Privasi',
                ),
                onChanged: (value) => auth.acceptedTerms.value = value ?? false,
              ),
            ),
          ),
          PrimaryButton(
            'Buat Akun',
            onPressed: () => Navigator.pushNamed(context, Routes.verify),
          ),
          const SizedBox(height: 12),
          Center(
            child: QuietLink(
              'Sudah punya akun? Masuk',
              onTap: () => Navigator.pushNamed(context, Routes.login),
            ),
          ),
        ],
      ),
    );
  }
}
