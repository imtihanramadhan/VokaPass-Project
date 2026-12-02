import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import 'certificate_pdf_service.dart';
import 'evaluation_controller.dart';

class CertificateController {
  CertificateController._();

  static final instance = CertificateController._();
  final isPrinting = ValueNotifier<bool>(false);

  Future<void> printCertificate(BuildContext context) async {
    if (isPrinting.value) return;
    final student = EvaluationController.studentName;
    if (student.isEmpty) {
      _showMessage(context, 'Lengkapi nama pada profil sebelum mencetak.');
      return;
    }

    isPrinting.value = true;
    try {
      final date = DateTime.now();
      final certificate = await CertificatePdfService.generate(
        studentName: student,
        projectName: EvaluationController.projectName,
        pklScore: EvaluationController.score,
        mentorName: EvaluationController.mentorName,
        issueDate: date,
      );
      final printed = await Printing.layoutPdf(
        name: _fileName(student, EvaluationController.projectName),
        format: certificate.pageFormat,
        dynamicLayout: false,
        onLayout: (_) async => certificate.bytes,
      );
      if (context.mounted) {
        _showMessage(
          context,
          printed ? 'Sertifikat siap dicetak.' : 'Pencetakan sertifikat dibatalkan.',
        );
      }
    } on Exception catch (error) {
      if (context.mounted) {
        _showMessage(context, 'Gagal mencetak sertifikat: $error');
      }
    } finally {
      isPrinting.value = false;
    }
  }

  String _fileName(String student, String project) {
    String safe(String value) =>
        value.trim().replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_');
    return 'Sertifikat_${safe(student)}_${safe(project)}.pdf';
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
