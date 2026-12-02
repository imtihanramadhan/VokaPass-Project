import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class CertificateOverlay {
  CertificateOverlay._();

  static pw.Widget build({
    required pw.MemoryImage background,
    required PdfPageFormat format,
    required String studentName,
    required String projectName,
    required int pklScore,
    required String certificateNumber,
    required String issueDate,
    required String mentorName,
  }) =>
      pw.Stack(children: [
        pw.Positioned.fill(
          child: pw.Image(background, fit: pw.BoxFit.fill),
        ),
        _field(format, .235, .432, .53, .060, studentName, 22, PdfColors.blue900),
        _field(format, .30, .588, .40, .037, projectName, 13, PdfColors.indigo700),
        _field(format, .30, .674, .40, .031, 'NILAI PKL: $pklScore/100', 10, PdfColors.blue900),
        _field(format, .32, .732, .17, .032, certificateNumber, 8, PdfColors.blue900),
        _field(format, .53, .732, .23, .032, issueDate, 8, PdfColors.blue900),
        _field(format, .245, .855, .24, .032, mentorName, 8, PdfColors.blue900),
        _field(format, .565, .855, .25, .032, 'VokaPass', 8, PdfColors.blue900),
      ]);

  static pw.Widget _field(
    PdfPageFormat format,
    double x,
    double y,
    double width,
    double height,
    String value,
    double fontSize,
    PdfColor color,
  ) =>
      pw.Positioned(
        left: format.width * x,
        top: format.height * y,
        child: pw.SizedBox(
          width: format.width * width,
          height: format.height * height,
          child: pw.Container(
            alignment: pw.Alignment.center,
            color: PdfColors.white,
            child: pw.FittedBox(
              fit: pw.BoxFit.scaleDown,
              child: pw.Text(
                value,
                maxLines: 1,
                style: pw.TextStyle(
                  font: pw.Font.helveticaBold(),
                  fontSize: fontSize,
                  color: color,
                ),
              ),
            ),
          ),
        ),
      );
}
