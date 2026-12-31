import 'package:flutter_test/flutter_test.dart';
import 'package:photora/app.dart';
import 'package:photora/data/photora_data.dart';
import 'package:photora/models/law_topic.dart';
import 'package:photora/models/scenario_check.dart';

void main() {
  testWidgets('Photora splash screen renders and transitions to tabs', (tester) async {
    await tester.pumpWidget(const PhotoraApp());
    expect(find.text('Photora'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Skip'));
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
}
