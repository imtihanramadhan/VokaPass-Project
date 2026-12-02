import 'package:flutter/material.dart';

import '../controller/task_controller.dart';
import 'app_theme.dart';
import 'surface_widgets.dart';

class DeliverableChecklist extends StatelessWidget {
  const DeliverableChecklist({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
    valueListenable: TaskController.instance.progressValue,
    builder: (context, _, _) => AppCard(
      child: Column(
        children: List.generate(TaskController.deliverables.length, (index) {
          final checked = TaskController.instance.checkedDeliverables.contains(
            index,
          );
          return Material(
            color: Colors.white,
            child: CheckboxListTile(
              value: checked,
              contentPadding: EdgeInsets.zero,
              dense: true,
              activeColor: AppColors.blue,
              title: Text(
                TaskController.deliverables[index],
                style: const TextStyle(fontSize: 13),
              ),
              onChanged: (_) =>
                  TaskController.instance.toggleDeliverable(index),
            ),
          );
        }),
      ),
    ),
  );
}
