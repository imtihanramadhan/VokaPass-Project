import 'package:flutter/material.dart';

import '../controller/job_controller.dart';

class ProjectSearchField extends StatelessWidget {
  const ProjectSearchField({super.key});

  @override
  Widget build(BuildContext context) => TextField(
    onChanged: (value) => JobController.instance.query.value = value,
    decoration: InputDecoration(
      hintText: 'Cari proyek industri...',
      prefixIcon: const Icon(Icons.search_rounded, size: 20),
    ),
  );
}

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String>(
    valueListenable: JobController.instance.category,
    builder: (context, selected, _) => SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: JobController.categories
            .map(
              (category) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(category),
                  selected: category == selected,
                  onSelected: (_) =>
                      JobController.instance.category.value = category,
                ),
              ),
            )
            .toList(),
      ),
    ),
  );
}
