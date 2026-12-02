import 'package:flutter/material.dart';

import 'page_registry.dart';

abstract final class Routes {
  static const splash = '/';
  static const tasks = '/tasks';
  static const applications = '/applications';
  static const submission = '/submission';
  static const workroom = '/workroom';
  static const proof = '/proof';
  static const portfolio = '/portfolio';
  static const apply = '/apply';
  static const settings = '/settings';
  static const profile = '/profile';
  static const messages = '/messages';
  static const academic = '/academic';
  static const passport = '/passport';
  static const revision = '/revision';
  static const newPassword = '/new-password';
  static const forgotPassword = '/forgot-password';
  static const verify = '/verify';
  static const register = '/register';
  static const login = '/login';
  static const onboardingDone = '/onboarding-done';
  static const onboardingSkills = '/onboarding-skills';
  static const onboarding = '/onboarding';
  static const profileSetup = '/profile-setup';
  static const evaluation = '/evaluation';
  static const projectDetail = '/project-detail';
  static const explore = '/explore';
  static const home = '/home';

  static final pages = <String, WidgetBuilder>{
    splash: (_) => const SplashPage(),
    tasks: (_) => const TaskListPage(),
    applications: (_) => const ApplicationStatusPage(),
    submission: (_) => const SubmissionPage(),
    workroom: (_) => const WorkroomPage(),
    proof: (_) => const ProofPage(),
    portfolio: (_) => const PortfolioPage(),
    apply: (_) => const ApplyPage(),
    settings: (_) => const SettingsPage(),
    profile: (_) => const ProfilePage(),
    messages: (_) => const MessagesPage(),
    academic: (_) => const AcademicCreditPage(),
    passport: (_) => const SkillPassportPage(),
    revision: (_) => const RevisionPage(),
    newPassword: (_) => const NewPasswordPage(),
    forgotPassword: (_) => const ForgotPasswordPage(),
    verify: (_) => const VerifyAccountPage(),
    register: (_) => const RegisterPage(),
    login: (_) => const LoginPage(),
    onboardingDone: (_) => const OnboardingCompletePage(),
    onboardingSkills: (_) => const OnboardingSkillsPage(),
    onboarding: (_) => const OnboardingWelcomePage(),
    profileSetup: (_) => const ProfileSetupPage(),
    evaluation: (_) => const EvaluationPage(),
    projectDetail: (_) => const ProjectDetailPage(),
    explore: (_) => const ExplorePage(),
    home: (_) => const HomePage(),
  };
}
