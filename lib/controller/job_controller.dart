import 'package:flutter/material.dart';

class JobController {
  JobController._();

  static final instance = JobController._();
  final query = ValueNotifier<String>('');
  final category = ValueNotifier<String>('Semua');
  final applicationTab = ValueNotifier<String>('Semua');
  final bookmarkRevision = ValueNotifier<int>(0);
  final bookmarks = <String>{};
  final appliedJobs = <String>{};
  final motivation = TextEditingController();
  final portfolioLink = TextEditingController();

  static const categories = ['Semua', 'Teknologi', 'Desain', 'Pemasaran'];
  static const jobs = [
    (
      'Landing Page UMKM Lokal',
      'Studio Kreasi Digital',
      'UI/UX · Figma',
      'Menengah',
      '12 Jun',
      '2 minggu',
    ),
    (
      'Dashboard Inventori Sederhana',
      'Mitra Industri Nusantara',
      'React · API',
      'Pemula',
      '20 Jun',
      '10 hari',
    ),
    (
      'Konten Media Sosial Kreatif',
      'Ruang Karya',
      'Desain · Konten',
      'Pemula',
      '24 Jun',
      '7 hari',
    ),
  ];

  void toggleBookmark(String title) {
    if (!bookmarks.add(title)) bookmarks.remove(title);
    bookmarkRevision.value++;
  }

  List<(String, String, String, String, String, String)> get visibleJobs {
    final text = query.value.toLowerCase();
    return jobs.where((job) {
      final matchesText = '$job'.toLowerCase().contains(text);
      final matchesCategory =
          category.value == 'Semua' ||
          (category.value == 'Desain' &&
              (job.$3.contains('Desain') || job.$3.contains('UI/UX'))) ||
          (category.value == 'Teknologi' && job.$3.contains('API')) ||
          (category.value == 'Pemasaran' && job.$1.contains('Konten'));
      return matchesText && matchesCategory;
    }).toList();
  }
}
