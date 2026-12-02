import 'package:flutter/material.dart';

import '../component/job_widgets.dart';
import '../component/page_frame.dart';
import '../controller/job_controller.dart';
import '../routes.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Jelajahi Proyek',
    showBack: false,
    showNavigation: true,
    selectedPath: Routes.explore,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Temukan proyek industri yang sesuai dengan keahlianmu.'),
        const SizedBox(height: 14),
        const ProjectSearchField(),
        const SizedBox(height: 12),
        const CategoryChips(),
        const SizedBox(height: 14),
        const Text('24 proyek tersedia'),
        const SizedBox(height: 10),
        ValueListenableBuilder<String>(
          valueListenable: JobController.instance.category,
          builder: (context, _, _) => ValueListenableBuilder<String>(
            valueListenable: JobController.instance.query,
            builder: (context, query, _) => Column(
              children: JobController.instance.visibleJobs
                  .map(
                    (job) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ProjectCard(job: job, bookmark: true),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ],
    ),
  );
}
