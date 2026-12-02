import 'package:flutter/material.dart';

import '../routes.dart';
import 'app_theme.dart';

class VokaBottomNavigation extends StatelessWidget {
  const VokaBottomNavigation({super.key, required this.selectedPath});

  final String selectedPath;

  static const _items = [
    (Icons.home_outlined, Routes.home),
    (Icons.explore_outlined, Routes.explore),
    (Icons.assignment_outlined, Routes.tasks),
    (Icons.workspace_premium_outlined, Routes.proof),
    (Icons.person_outline, Routes.profile),
  ];

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(18, 8, 18, 10),
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppRadii.pill),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(color: Color(0x0D243B68), blurRadius: 22, offset: Offset(0, 6)),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: _items.map((item) {
        final active = selectedPath == item.$2;
        return Expanded(
          child: Center(
            child: IconButton(
              tooltip: _label(item.$2),
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, item.$2),
              style: IconButton.styleFrom(
                backgroundColor: active ? AppColors.paleBlue : Colors.white,
                foregroundColor: active ? AppColors.blue : AppColors.muted,
                minimumSize: const Size(44, 44),
                maximumSize: const Size(44, 44),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.control),
                ),
              ),
              icon: Icon(item.$1, size: active ? 23 : 21),
            ),
          ),
        );
      }).toList(),
    ),
  );

  String _label(String path) => switch (path) {
    Routes.home => 'Beranda',
    Routes.explore => 'Jelajahi',
    Routes.tasks => 'Tugas',
    Routes.proof => 'Bukti',
    _ => 'Profil',
  };
}
