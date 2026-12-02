import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/common_widgets.dart';
import '../component/page_frame.dart';
import '../controller/task_controller.dart';
import '../routes.dart';

class SubmissionPage extends StatelessWidget {
  const SubmissionPage({super.key});

  @override
  Widget build(BuildContext context) => VokaPage(
    title: 'Kumpulkan Hasil',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Proyek yang dikumpulkan',
                style: TextStyle(color: AppColors.muted, fontSize: 12),
              ),
              SizedBox(height: 7),
              Text(
                'Dashboard Inventori Sederhana',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 7),
              Text(
                '▦  Tenggat 18 Juni 2025',
                style: TextStyle(color: AppColors.muted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const SectionTitle(
          'Berkas hasil pekerjaan',
          trailing: Text('Maks. 25 MB'),
        ),
        const SizedBox(height: 10),
        ValueListenableBuilder<String>(
          valueListenable: TaskController.instance.uploadedFile,
          builder: (context, file, _) => AppCard(
            child: InkWell(
              onTap: () => TaskController.instance.uploadedFile.value =
                  'dashboard-inventori.zip',
              child: Column(
                children: [
                  const Icon(
                    Icons.cloud_upload_outlined,
                    color: AppColors.blue,
                    size: 32,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    file.isEmpty ? 'Unggah hasil pekerjaanmu' : file,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 5),
                  const Text('PDF, PNG, ZIP hingga 25 MB'),
                  const SizedBox(height: 10),
                  const Text(
                    'Pilih File',
                    style: TextStyle(color: AppColors.blue),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const LabeledInput(
          'Tautan repository atau demo',
          hint: 'https://github.com/...',
        ),
        const SizedBox(height: 16),
        const LabeledInput(
          'Deskripsi pekerjaan',
          hint: 'Ceritakan hasil pekerjaanmu...',
          maxLines: 4,
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          'Simpan sebagai Draf',
          onPressed: () => TaskController.instance.draftSaved.value = true,
        ),
        const SizedBox(height: 10),
        PrimaryButton(
          'Kirim untuk Review',
          onPressed: () => Navigator.pushNamed(context, Routes.evaluation),
        ),
      ],
    ),
  );
}
