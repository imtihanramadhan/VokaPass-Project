import 'package:flutter/material.dart';

import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../component/task_widgets.dart';
import '../controller/task_controller.dart';
import '../routes.dart';

class TaskListPage extends StatelessWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Tugas Saya',
    showNavigation: true,
    selectedPath: Routes.tasks,
    showBack: false,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Kelola dan lanjutkan tugas proyekmu',
          style: TextStyle(color: Color(0xFF78869A)),
        ),
        const SizedBox(height: 16),
        const LabeledInput('Cari tugas...', hint: 'Cari tugas...'),
        const SizedBox(height: 14),
        ValueListenableBuilder<String>(
          valueListenable: TaskController.instance.selectedTab,
          builder: (context, selected, _) => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: TaskController.tabs
                  .map(
                    (tab) => Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(tab),
                        selected: selected == tab,
                        onSelected: (_) =>
                            TaskController.instance.selectedTab.value = tab,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const TaskProgressCard(),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Landing Page UMKM Lokal',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 12),
              Text('Menunggu Review  ·  Deadline 12 Jun'),
              SizedBox(height: 9),
              LinearProgressIndicator(value: 1),
            ],
          ),
        ),
      ],
    ),
  );
}
