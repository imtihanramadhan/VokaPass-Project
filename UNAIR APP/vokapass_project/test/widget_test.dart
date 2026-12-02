import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vokapass_project/main.dart';
import 'package:vokapass_project/routes.dart';

void main() {
  testWidgets('Splash navigates through onboarding to registration', (
    tester,
  ) async {
    await tester.pumpWidget(const VokaPassApp());
    expect(find.text('Langkah Nyata Menuju Masa Depan'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Temukan Peluang Nyata'), findsOneWidget);
    await tester.ensureVisible(find.text('Berikutnya  →'));
    await tester.tap(find.text('Berikutnya  →'));
    await tester.pumpAndSettle();
    expect(find.text('Kembangkan Keterampilanmu'), findsOneWidget);
    await tester.ensureVisible(find.text('Berikutnya  →'));
    await tester.tap(find.text('Berikutnya  →'));
    await tester.pumpAndSettle();
    expect(find.text('Bangun Bukti Keahlianmu'), findsOneWidget);
    await tester.ensureVisible(find.text('Mulai Sekarang'));
    await tester.tap(find.text('Mulai Sekarang'));
    await tester.pumpAndSettle();
    expect(find.text('Buat Akun VokaPass'), findsOneWidget);
  });

  testWidgets('Main routes render task, explore, and home screens', (
    tester,
  ) async {
    await tester.pumpWidget(const VokaPassApp());
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushReplacementNamed('/tasks');
    await tester.pumpAndSettle();
    expect(find.text('Tugas Saya'), findsOneWidget);
    navigator.pushNamed('/explore');
    await tester.pumpAndSettle();
    expect(find.text('Jelajahi Proyek'), findsOneWidget);
    navigator.pushNamed('/home');
    await tester.pumpAndSettle();
    expect(find.text('Halo, Alya Putri'), findsOneWidget);
  });

  testWidgets('Every registered page builds without layout errors', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(440, 900);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(const VokaPassApp());
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    for (final route in Routes.pages.keys.where(
      (path) => path != Routes.splash,
    )) {
      navigator.pushNamed(route);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Route $route failed');
      navigator.pop();
      await tester.pumpAndSettle();
    }
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('Evaluation displays certificate action and project score', (
    tester,
  ) async {
    await tester.pumpWidget(const VokaPassApp());
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushNamed(Routes.evaluation);
    await tester.pumpAndSettle();
    expect(find.text('Pemetaan Proses Produksi'), findsOneWidget);
    expect(find.text('92/100'), findsOneWidget);
    expect(find.text('Cetak Sertifikat PDF'), findsOneWidget);
  });

  testWidgets('Messages open a conversation and send locally', (tester) async {
    tester.view.physicalSize = const Size(440, 900);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(const VokaPassApp());
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushReplacementNamed(Routes.messages);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rina Maheswari'));
    await tester.pumpAndSettle();
    expect(
      find.text('Jangan lupa tambahkan kondisi stok minimum ya.'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byKey(const Key('message-composer')),
      'Pesan lokal dari saya',
    );
    await tester.tap(find.byKey(const Key('send-message')));
    await tester.pumpAndSettle();
    expect(find.text('Pesan lokal dari saya'), findsOneWidget);

    await tester.tap(find.byKey(const Key('back-to-conversations')));
    await tester.pumpAndSettle();
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    expect(find.text('Pesan'), findsOneWidget);
    await tester.tap(find.text('Rina Maheswari'));
    await tester.pumpAndSettle();
    expect(find.text('Pesan lokal dari saya'), findsOneWidget);
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('Brand logo and career event artwork load on home', (
    tester,
  ) async {
    await tester.pumpWidget(const VokaPassApp());
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushNamed(Routes.home);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Logo VokaPass'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Peserta mengikuti acara pengembangan karier'),
      findsOneWidget,
    );
    expect(find.text('Career & Skill Development Day'), findsOneWidget);
    navigator.pushNamed(Routes.login);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Logo VokaPass'), findsOneWidget);
  });
}
