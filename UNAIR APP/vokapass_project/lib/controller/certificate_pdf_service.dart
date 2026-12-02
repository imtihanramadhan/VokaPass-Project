import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import 'certificate_overlay.dart';

class CertificateDocument {
  const CertificateDocument(this.bytes, this.pageFormat);

  final Uint8List bytes;
  final PdfPageFormat pageFormat;
}

class CertificatePdfService {
  CertificatePdfService._();

  static const _templateAsset =
      'assets/certificates/vokapass_certificate_template.pdf';
  static const _rasterDpi = 300.0;

  static Future<CertificateDocument> generate({
    required String studentName,
    required String projectName,
    required int pklScore,
    required String mentorName,
    required DateTime issueDate,
  }) async {
    final capabilities = await Printing.info();
    if (!capabilities.canRaster || !capabilities.canPrint) {
      throw Exception('Fitur cetak sertifikat tidak didukung perangkat ini.');
    }

    final template = await rootBundle.load(_templateAsset);
    final templateBytes = template.buffer.asUint8List(
      template.offsetInBytes,
      template.lengthInBytes,
    );
    final raster = await Printing.raster(
      templateBytes,
      pages: const [0],
      dpi: _rasterDpi,
    ).first;
    final format = PdfPageFormat(
      raster.width * PdfPageFormat.inch / _rasterDpi,
      raster.height * PdfPageFormat.inch / _rasterDpi,
      marginAll: 0,
    );
    final document = pw.Document();
    final background = pw.MemoryImage(await raster.toPng());
    document.addPage(
      pw.Page(
        pageFormat: format,
        margin: pw.EdgeInsets.zero,
        build: (_) => CertificateOverlay.build(
          background: background,
          format: format,
          studentName: studentName,
          projectName: projectName,
          pklScore: pklScore,
          certificateNumber: 'VP-${issueDate.year}-0001',
          issueDate: _formatDate(issueDate),
          mentorName: mentorName,
        ),
      ),
    );

    return CertificateDocument(await document.save(), format);
  }

  static String _formatDate(DateTime date) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
