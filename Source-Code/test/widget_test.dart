import 'package:flutter_test/flutter_test.dart';
import 'package:photora/app.dart';
import 'package:photora/data/legal_library_data.dart';
import 'package:photora/data/photora_data.dart';
import 'package:photora/data/real_life_situations.dart';
import 'package:photora/models/law_topic.dart';
import 'package:photora/models/scenario_check.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Photora flows from splash to login, guest, and main tabs', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const PhotoraApp());
    expect(find.text('Photora'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back!'), findsOneWidget);
    expect(find.text('Continue as Guest'), findsOneWidget);

    await tester.ensureVisible(find.text('Continue as Guest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Explore as Guest'), findsOneWidget);
    await tester.ensureVisible(find.text('Enter Photora as Guest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enter Photora as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Laws'), findsOneWidget);
    expect(find.text('Check'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Toolkit'), findsOneWidget);
  });

  test('Scenario checker flags defence sites as restricted', () {
    final verdict = PhotoraData.evaluateScenario(
      location: ShootLocation.airportDefence,
      purpose: ShootPurpose.personal,
      subject: ShootSubject.architecture,
    );
    expect(verdict.status, LegalStatus.restricted);
  });

  test('Scenario checker requires consent for minors', () {
    final verdict = PhotoraData.evaluateScenario(
      location: ShootLocation.streetMarket,
      purpose: ShootPurpose.personal,
      subject: ShootSubject.minors,
    );
    expect(verdict.status, LegalStatus.consentRequired);
  });

  test('Scenario checker allows handheld public street architecture', () {
    final verdict = PhotoraData.evaluateScenario(
      location: ShootLocation.streetMarket,
      purpose: ShootPurpose.personal,
      subject: ShootSubject.architecture,
    );
    expect(verdict.status, LegalStatus.allowed);
  });

  test('Photora content datasets are populated and complete', () {
    expect(PhotoraData.lawTopics.length, greaterThanOrEqualTo(15));
    expect(PhotoraData.myths.length, greaterThanOrEqualTo(15));
    expect(PhotoraData.quizQuestions.length, greaterThanOrEqualTo(10));
    expect(RealLifeSituationsData.items.length, 15);
    expect(LegalLibraryData.resources.length, 12);
    expect(PhotoraData.lawCategories.length, 7); // All + 6 categories
  });
}
