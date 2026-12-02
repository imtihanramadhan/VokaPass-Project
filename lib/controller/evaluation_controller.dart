import 'profile_controller.dart';

class EvaluationController {
  EvaluationController._();

  static const projectName = 'Pemetaan Proses Produksi';
  static const mentorName = 'Rina Maheswari';
  static const rubric = [
    ('Kualitas hasil', 28, 30),
    ('Pemecahan masalah', 23, 25),
    ('Ketepatan waktu', 20, 20),
    ('Dokumentasi', 21, 25),
  ];

  static int get score => rubric.fold(0, (total, item) => total + item.$2);

  static String get studentName => ProfileController.instance.name.text.trim();
}
