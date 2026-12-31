import 'package:material_ui/material_ui.dart';

import 'law_topic.dart';

enum ShootLocation {
  streetMarket('Street / Market', Icons.storefront_rounded),
  asiMonument('ASI Monument', Icons.account_balance_rounded),
  railwayMetro('Railway / Metro', Icons.train_rounded),
  airportDefence('Airport / Defence', Icons.shield_rounded),
  courtHospital('Court / Hospital', Icons.local_hospital_rounded),
  privateMall('Private Mall / Cafe', Icons.shopping_bag_rounded),
  wildlifeForest('Wildlife / Forest', Icons.park_rounded),
  droneAerial('Drone / Aerial', Icons.flight_rounded);

  const ShootLocation(this.label, this.icon);

  final String label;
  final IconData icon;
}

enum ShootPurpose {
  personal('Personal / Hobby'),
  socialMedia('Social / Vlog'),
  editorial('News / Editorial'),
  commercial('Commercial / Ad');

  const ShootPurpose(this.label);

  final String label;
}

enum ShootSubject {
  architecture('Architecture / Scenery'),
  adults('Adults in Public'),
  minors('Children / Minors'),
  security('Police / Security');

  const ShootSubject(this.label);

  final String label;
}

class ScenarioVerdict {
  const ScenarioVerdict({
    required this.status,
    required this.headline,
    required this.explanation,
    required this.citation,
    required this.checklist,
  });

  final LegalStatus status;
  final String headline;
  final String explanation;
  final String citation;
  final List<String> checklist;
}

class SavedCheck {
  const SavedCheck({
    required this.id,
    required this.locationLabel,
    required this.purposeLabel,
    required this.subjectLabel,
    required this.statusName,
    required this.headline,
    required this.timestampIso,
  });

  final String id;
  final String locationLabel;
  final String purposeLabel;
  final String subjectLabel;
  final String statusName;
  final String headline;
  final String timestampIso;

  LegalStatus get status => LegalStatus.values.firstWhere(
        (value) => value.name == statusName,
        orElse: () => LegalStatus.permitRequired,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'locationLabel': locationLabel,
        'purposeLabel': purposeLabel,
        'subjectLabel': subjectLabel,
        'statusName': statusName,
        'headline': headline,
        'timestampIso': timestampIso,
      };

  factory SavedCheck.fromJson(Map<String, dynamic> json) => SavedCheck(
        id: json['id'] as String? ?? '',
        locationLabel: json['locationLabel'] as String? ?? '',
        purposeLabel: json['purposeLabel'] as String? ?? '',
        subjectLabel: json['subjectLabel'] as String? ?? '',
        statusName: json['statusName'] as String? ?? LegalStatus.permitRequired.name,
        headline: json['headline'] as String? ?? '',
        timestampIso: json['timestampIso'] as String? ?? '',
      );
}
