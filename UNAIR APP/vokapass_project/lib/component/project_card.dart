import 'package:flutter/material.dart';

import '../controller/job_controller.dart';
import '../routes.dart';
import 'app_theme.dart';
import 'action_widgets.dart';
import 'surface_widgets.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.job, this.bookmark = false});

  final (String, String, String, String, String, String) job;
  final bool bookmark;

  @override
  Widget build(BuildContext context) {
    final controller = JobController.instance;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  job.$1,
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (bookmark)
                ValueListenableBuilder<int>(
                  valueListenable: controller.bookmarkRevision,
                  builder: (context, _, _) => IconButton(
                    onPressed: () => controller.toggleBookmark(job.$1),
                    icon: Icon(
                      controller.bookmarks.contains(job.$1)
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                    ),
                    color: AppColors.blue,
                  ),
                )
              else
                const Icon(Icons.open_in_new, size: 16, color: AppColors.muted),
            ],
          ),
          Text(
            job.$2,
            style: const TextStyle(color: AppColors.muted, fontSize: 12),
          ),
          const SizedBox(height: 12),
          TagPill(job.$3),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                job.$4,
                style: const TextStyle(color: AppColors.muted, fontSize: 11),
              ),
              const Spacer(),
              Text(
                job.$5,
                style: const TextStyle(color: AppColors.muted, fontSize: 11),
              ),
              const SizedBox(width: 14),
              Text(
                job.$6,
                style: const TextStyle(color: AppColors.muted, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 12),
          QuietLink(
            'Lihat detail',
            onTap: () => Navigator.pushNamed(context, Routes.projectDetail),
          ),
        ],
      ),
    );
  }
}
