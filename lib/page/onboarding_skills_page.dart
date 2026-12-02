import 'package:flutter/material.dart';

import '../component/onboarding_slide.dart';
import '../routes.dart';

class OnboardingSkillsPage extends StatelessWidget {
  const OnboardingSkillsPage({super.key});

  @override
  Widget build(BuildContext context) => OnboardingSlide(
    image: 'assets/images/onboarding_skills.png',
    title: 'Kembangkan Keterampilanmu',
    description:
        'Kerjakan proyek nyata, dapatkan masukan mentor, dan tingkatkan kemampuanmu.',
    buttonLabel: 'Berikutnya  →',
    onPressed: () => Navigator.pushNamed(context, Routes.onboardingDone),
    onSkip: () => Navigator.pushNamed(context, Routes.login),
  );
}
