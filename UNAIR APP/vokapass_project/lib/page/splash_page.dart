import 'package:flutter/material.dart';

import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../component/splash_transition.dart';
import '../routes.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: '',
    showBack: false,
    child: SplashTransition(
      onComplete: () =>
          Navigator.pushReplacementNamed(context, Routes.onboarding),
      child: SizedBox(
        height: 590,
        child: Padding(
          padding: const EdgeInsets.only(top: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const BrandMark(),
              const SizedBox(height: 12),
              const Text(
                'Langkah Nyata Menuju Masa Depan',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              const Text(
                'Menyiapkan pengalaman belajarmu...',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
