import 'package:flutter/material.dart';

import '../controller/job_controller.dart';
import 'job_widgets.dart';

class HomeRecommendations extends StatelessWidget {
  const HomeRecommendations({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String>(
    valueListenable: JobController.instance.query,
    builder: (context, _, _) => Column(
      children: JobController.instance.visibleJobs
          .take(2)
          .map(
            (job) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ProjectCard(job: job, bookmark: true),
            ),
          )
          .toList(),
    ),
  );
}
