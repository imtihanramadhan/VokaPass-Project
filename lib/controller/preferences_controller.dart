import 'package:flutter/material.dart';

class PreferencesController {
  PreferencesController._();

  static final instance = PreferencesController._();
  final notificationsEnabled = ValueNotifier<bool>(true);
  final privacyEnabled = ValueNotifier<bool>(true);
  final messageDraft = TextEditingController();
  final messages = ValueNotifier<List<String>>([
    'Hai, bagaimana perkembangan dashboard inventori sederhana?',
    'Sudah hampir selesai. Jangan lupa tambahkan kondisi stok minimum ya.',
  ]);

  void sendMessage() {
    final text = messageDraft.text.trim();
    if (text.isEmpty) return;
    messages.value = [...messages.value, text];
    messageDraft.clear();
  }
}
