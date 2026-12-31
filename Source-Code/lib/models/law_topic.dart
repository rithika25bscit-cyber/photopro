import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum LegalStatus {
  allowed,
  permitRequired,
  consentRequired,
  restricted;

  String get label {
    switch (this) {
      case LegalStatus.allowed:
        return 'Generally Allowed';
      case LegalStatus.permitRequired:
        return 'Permit Needed';
      case LegalStatus.consentRequired:
        return 'Consent Required';
      case LegalStatus.restricted:
        return 'Restricted';
    }
  }

  String get shortLabel {
    switch (this) {
      case LegalStatus.allowed:
        return 'Allowed';
      case LegalStatus.permitRequired:
        return 'Permit';
      case LegalStatus.consentRequired:
        return 'Consent';
      case LegalStatus.restricted:
        return 'Restricted';
    }
  }

  Color get color {
    switch (this) {
      case LegalStatus.allowed:
        return PhotoraColors.emeraldSafe;
      case LegalStatus.permitRequired:
        return PhotoraColors.amberCaution;
      case LegalStatus.consentRequired:
        return PhotoraColors.consentPurple;
      case LegalStatus.restricted:
        return PhotoraColors.crimsonRestricted;
    }
  }

  IconData get icon {
    switch (this) {
      case LegalStatus.allowed:
        return Icons.check_circle_rounded;
      case LegalStatus.permitRequired:
        return Icons.assignment_rounded;
      case LegalStatus.consentRequired:
        return Icons.handshake_rounded;
      case LegalStatus.restricted:
        return Icons.block_rounded;
    }
  }
}

class LawTopic {
  const LawTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.status,
    required this.citation,
    required this.simpleSummary,
    required this.realLifeExample,
    required this.summary,
    required this.dos,
    required this.donts,
    required this.practicalTip,
    required this.icon,
    required this.accentColor,
    required this.tags,
  });

  final String id;
  final String title;
  final String category;
  final LegalStatus status;
  final String citation;
  final String simpleSummary;
  final String realLifeExample;
  final String summary;
  final List<String> dos;
  final List<String> donts;
  final String practicalTip;
  final IconData icon;
  final Color accentColor;
  final List<String> tags;
}

class LawByte {
  const LawByte({
    required this.headline,
    required this.detail,
    required this.tag,
  });

  final String headline;
  final String detail;
  final String tag;
}

class DeEscalationScript {
  const DeEscalationScript({
    required this.situation,
    required this.english,
    required this.hinglish,
    required this.color,
  });

  final String situation;
  final String english;
  final String hinglish;
  final Color color;
}

class HelplineInfo {
  const HelplineInfo({
    required this.name,
    required this.number,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String name;
  final String number;
  final String description;
  final IconData icon;
  final Color color;
}
