import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/home_recommendations.dart';
import '../component/page_frame.dart';
import '../routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: '',
    showBack: false,
    showNavigation: true,
    selectedPath: Routes.home,
    leading: const BrandIcon(),
    action: IconButton(
      onPressed: () => Navigator.pushNamed(context, Routes.messages),
      icon: const Icon(Icons.notifications_none),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AvatarBadge(size: 40),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Selamat datang kembali'),
                Text(
                  'Halo, Alya Putri',
                  style: TextStyle(
                    fontSize: 17,
                    color: AppColors.navy,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        homeSearch(context),
        const SizedBox(height: 12),
        const CareerBanner(),
        const SizedBox(height: 18),
        const SectionTitle('Ringkasan'),
        const SizedBox(height: 10),
        const DashboardMetrics(),
        const SizedBox(height: 18),
        SectionTitle(
          'Rekomendasi untukmu',
          trailing: QuietLink(
            'Lihat semua',
            onTap: () => Navigator.pushNamed(context, Routes.explore),
          ),
        ),
        const SizedBox(height: 10),
        const HomeRecommendations(),
      ],
    ),
  );
}
