import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/preferences_controller.dart';
import '../routes.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Pengaturan',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Akun'),
        const SizedBox(height: 8),
        const _SettingsTile(
          Icons.person_outline,
          'Informasi akun',
          subtitle: 'siswa@vokapass.id',
        ),
        const _SettingsTile(Icons.lock_outline, 'Ubah kata sandi'),
        _SettingsTile(
          Icons.devices_outlined,
          'Kelola sesi aktif',
          onTap: () => Navigator.pushNamed(context, Routes.newPassword),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Preferensi'),
        ValueListenableBuilder<bool>(
          valueListenable: PreferencesController.instance.notificationsEnabled,
          builder: (context, value, _) => SwitchListTile(
            value: value,
            title: const Text('Notifikasi'),
            onChanged: (enabled) =>
                PreferencesController.instance.notificationsEnabled.value =
                    enabled,
          ),
        ),
        const _SettingsTile(
          Icons.privacy_tip_outlined,
          'Privasi dan visibilitas portofolio',
        ),
        const SizedBox(height: 18),
        const SectionTitle('Bantuan'),
        const _SettingsTile(Icons.help_outline, 'Pusat Bantuan'),
        const _SettingsTile(Icons.question_answer_outlined, 'Pertanyaan Umum'),
        const _SettingsTile(Icons.chat_bubble_outline, 'Hubungi dukungan'),
        const SizedBox(height: 18),
        const SectionTitle('Legal'),
        const _SettingsTile(Icons.description_outlined, 'Syarat Layanan'),
        const _SettingsTile(Icons.policy_outlined, 'Kebijakan Privasi'),
        const SizedBox(height: 16),
        PrimaryButton(
          'Keluar',
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.login,
            (_) => false,
          ),
        ),
      ],
    ),
  );
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile(this.icon, this.title, {this.subtitle, this.onTap});
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, size: 19, color: AppColors.muted),
    title: Text(
      title,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    ),
    subtitle: subtitle == null ? null : Text(subtitle!),
    trailing: const Icon(Icons.chevron_right, size: 18),
    onTap: onTap,
  );
}
