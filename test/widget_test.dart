import 'package:desa_digital/main.dart';
import 'package:desa_digital/models/letter_request_model.dart';
import 'package:desa_digital/models/user_model.dart';
import 'package:desa_digital/providers/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('AppProvider & Role Separation Tests', () {
    test('Warga cannot perform admin updates and NIK is masked', () {
      final provider = AppProvider();
      expect(provider.isAdmin, isFalse);

      final created = provider.submitLetter(
        fullName: 'Warga Uji',
        nik: '0000111122223333',
        address: 'Dusun Krajan',
        letterType: 'Surat Domisili',
        purpose: 'Administrasi sekolah',
        documentName: 'berkas_contoh.pdf',
      );

      expect(created.trackingNumber, startsWith('SRT-2026-'));
      expect(created.nikMasked, '0000••••••••3333');

      provider.updateLetterStatus(
        letterId: created.id,
        status: LetterStatus.selesai,
      );
      final afterWargaAttempt = provider.findLetterByTracking(created.trackingNumber);
      expect(afterWargaAttempt?.status, LetterStatus.menungguVerifikasi);

      provider.loginAsDemo(UserRole.admin);
      expect(provider.isAdmin, isTrue);

      provider.updateLetterStatus(
        letterId: created.id,
        status: LetterStatus.selesai,
        documentVerified: true,
      );
      final afterAdminUpdate = provider.findLetterByTracking(created.trackingNumber);
      expect(afterAdminUpdate?.status, LetterStatus.selesai);
      expect(afterAdminUpdate?.documentVerified, isTrue);
    });
  });

  group('DESA DIGITAL UI & Responsive Tests', () {
    testWidgets('Mobile layout renders Beranda and navigates to About & Contact',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const DesaDigitalApp());
      await tester.pump();

      expect(find.text('DESA DIGITAL'), findsOneWidget);
      expect(find.text('Beranda'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('Contact'), findsOneWidget);

      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();
      expect(find.text('Sejarah Desa'), findsOneWidget);

      await tester.tap(find.text('Contact'));
      await tester.pumpAndSettle();
      expect(find.text('Kontak Resmi Desa'), findsOneWidget);
    });

    testWidgets('Desktop layout renders horizontal top navbar cleanly',
        (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const DesaDigitalApp());
      await tester.pump();

      expect(find.text('DESA DIGITAL'), findsWidgets);
      expect(find.text('Beranda'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('Contact'), findsOneWidget);
    });
  });
}
