import 'package:flutter/material.dart';

class ProfileController {
  ProfileController._();

  static final instance = ProfileController._();
  final profileProgress = ValueNotifier<int>(40);
  final selectedSkills = ValueNotifier<Set<String>>({'UI/UX', 'Figma'});
  final name = TextEditingController(text: 'Alya Putri');
  final school = TextEditingController(text: 'SMK Teknologi Nusantara');

  void toggleSkill(String skill) {
    final updated = {...selectedSkills.value};
    if (!updated.add(skill)) updated.remove(skill);
    selectedSkills.value = updated;
  }
}
