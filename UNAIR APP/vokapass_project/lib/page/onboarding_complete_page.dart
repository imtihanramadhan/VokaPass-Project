import 'package:flutter/material.dart';

import '../component/onboarding_slide.dart';
import '../routes.dart';

class OnboardingCompletePage extends StatelessWidget {
  const OnboardingCompletePage({super.key});

  @override
  Widget build(BuildContext context) => OnboardingSlide(
    image: 'assets/images/onboarding_portfolio.png',
    title: 'Bangun Bukti Keahlianmu',
    description: 'Kumpulkan pengalaman, validasi keterampilan, dan bangun portofolio untuk masa depan.',
    buttonLabel: 'Mulai Sekarang',
    onPressed: () => Navigator.pushNamed(context, Routes.register),
    onSkip: () => Navigator.pushNamed(context, Routes.login),
  );
}
