import 'package:flutter/material.dart';

import '../component/onboarding_slide.dart';
import '../routes.dart';

class OnboardingWelcomePage extends StatelessWidget {
  const OnboardingWelcomePage({super.key});

  @override
  Widget build(BuildContext context) => OnboardingSlide(
    image: 'assets/images/onboarding_opportunities.png',
    title: 'Temukan Peluang Nyata',
    description:
        'Jelajahi proyek industri yang sesuai dengan minat dan keterampilanmu.',
    buttonLabel: 'Berikutnya  →',
    onPressed: () => Navigator.pushNamed(context, Routes.onboardingSkills),
    onSkip: () => Navigator.pushNamed(context, Routes.login),
  );
}
