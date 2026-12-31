import 'dart:convert';
import 'dart:io';

import 'package:abdallah_ali_rehab_portfolio/core/portfolio_data.dart';
import 'package:abdallah_ali_rehab_portfolio/core/site_links.dart';
import 'package:abdallah_ali_rehab_portfolio/features/projects/widgets/featured_project_card.dart';
import 'package:abdallah_ali_rehab_portfolio/main.dart';
import 'package:abdallah_ali_rehab_portfolio/features/ai/certificate_proof.dart';
import 'package:abdallah_ali_rehab_portfolio/features/recommendations/recommendations_section.dart';
import 'package:abdallah_ali_rehab_portfolio/features/services/services_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../tool/build_case_pages.dart';

void main() {
  // The decoded config is cached in a static future; create it outside any
  // single test's fake-async zone so every test can read it.
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await PortfolioData.projects();
  });

  Future<void> pumpApp(WidgetTester tester, Size size, ThemeMode mode) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pumpWidget(PortfolioApp(initialThemeMode: mode));
    // Case studies load from the asset bundle.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  for (final (name, size, mode) in [
    ('desktop, dark', const Size(1440, 900), ThemeMode.dark),
    ('tablet, light', const Size(820, 1180), ThemeMode.light),
    ('phone, dark', const Size(390, 844), ThemeMode.dark),
  ]) {
    testWidgets('home lays out without errors: $name', (tester) async {
      await pumpApp(tester, size, mode);

      expect(tester.takeException(), isNull);
      expect(find.text('Selected work'), findsOneWidget);
      expect(find.byType(FeaturedProjectCard), findsOneWidget);
    });
  }

  testWidgets('the featured card opens its case study', (tester) async {
    await pumpApp(tester, const Size(1440, 900), ThemeMode.dark);

    await tester.ensureVisible(find.byType(FeaturedProjectCard));
    await tester.pump();
    await tester.tap(find.byType(FeaturedProjectCard));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('MY CONTRIBUTION'), findsOneWidget);
  });

  testWidgets('choosing a claim shows its certificate', (tester) async {
    await pumpApp(tester, const Size(1440, 900), ThemeMode.dark);

    expect(find.text('Claude 101'), findsNothing);
    await tester.ensureVisible(find.text('Working with Claude'));
    await tester.pump();
    await tester.tap(find.text('Working with Claude'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Claude 101'), findsOneWidget);
  });

  testWidgets('a trail stop opens its detail on a phone', (tester) async {
    await pumpApp(tester, const Size(390, 844), ThemeMode.dark);

    expect(find.text('Read the briefing'), findsNothing);
    await tester.ensureVisible(find.text('Rules'));
    await tester.pump();
    await tester.tap(find.text('Rules'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Read the briefing'), findsOneWidget);
  });

  test('every service cites a real project', () async {
    final names = {for (final p in await PortfolioData.projects()) p['name']};
    for (final service in ServicesSection.services) {
      expect(names, contains(service.project));
    }
  });

  test('every excerpt is quoted exactly from its recommendation', () {
    for (final r in recommendations) {
      expect(r.text, contains(r.excerpt), reason: r.name);
    }
  });

  test('every certificate image exists', () {
    for (final certificate in certificates) {
      expect(File(certificate.asset).existsSync(), isTrue);
    }
  });

  test('static case pages match config.json', () {
    for (final MapEntry(key: path, value: content) in buildPages().entries) {
      expect(
        File(path).readAsStringSync(),
        content,
        reason: '$path is stale: fvm dart run tool/build_case_pages.dart',
      );
    }
  });

  test('every image named in config.json exists', () {
    final config =
        json.decode(File('assets/config.json').readAsStringSync())
            as Map<String, dynamic>;
    for (final project in (config['projects'] as List).cast<Map>()) {
      for (final path in [
        ?project['cover'],
        ...?project['gallery'] as List?,
        ...?project['featureShots'] as List?,
      ]) {
        expect(File(path as String).existsSync(), isTrue, reason: path);
      }
    }
  });

  test('the WhatsApp number has no trunk zero after the country code', () {
    expect(SiteLinks.whatsApp, matches(RegExp(r'^https://wa\.me/201\d{9}$')));
  });
}
