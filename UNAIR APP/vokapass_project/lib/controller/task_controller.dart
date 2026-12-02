import 'package:flutter/material.dart';

class TaskController {
  TaskController._();

  static final instance = TaskController._();
  final selectedTab = ValueNotifier<String>('Semua');
  final progressValue = ValueNotifier<int>(46);
  final checkedDeliverables = <int>{0};
  final draftSaved = ValueNotifier<bool>(false);
  final uploadedFile = ValueNotifier<String>('');

  static const tabs = [
    'Semua',
    'Aktif',
    'Menunggu Review',
    'Revisi',
    'Selesai',
  ];
  static const deliverables = [
    'Alur pengguna',
    'Wireframe dashboard',
    'Prototipe interaktif',
  ];

  void toggleDeliverable(int index) {
    if (!checkedDeliverables.add(index)) checkedDeliverables.remove(index);
    progressValue.value =
        checkedDeliverables.length * 100 ~/ deliverables.length;
  }

  int get progress => progressValue.value;
}
