import 'package:material_ui/material_ui.dart';

import '../models/law_topic.dart';

class RealLifeSituation {
  const RealLifeSituation({
    required this.number,
    required this.title,
    required this.scenario,
    required this.status,
    required this.explanation,
    required this.whatToDo,
    required this.citation,
    required this.icon,
  });

  final int number;
  final String title;
  final String scenario;
  final LegalStatus status;
  final String explanation;
  final String whatToDo;
  final String citation;
  final IconData icon;
}

abstract final class RealLifeSituationsData {
  static const List<RealLifeSituation> items = [
    RealLifeSituation(
      number: 1,
      title: 'Sunset Photo at Marine Drive or Beach',
      scenario: 'You are clicking a wide sunset photo from a public promenade with people walking in the background.',
      status: LegalStatus.allowed,
      explanation: 'Public promenades and beaches are open spaces where handheld photography is generally allowed as creative expression.',
      whatToDo: 'Keep walkways clear and avoid zooming into individuals who look uncomfortable.',
      citation: 'Art. 19(1)(a), Constitution of India',
      icon: Icons.wb_twilight_rounded,
    ),
    RealLifeSituation(
      number: 2,
      title: 'Pre-Wedding Shoot at an ASI Monument',
      scenario: 'A couple hires you with a DSLR, tripod, and reflector for a paid shoot at a heritage fort.',
      status: LegalStatus.permitRequired,
      explanation: 'Commercial, pre-wedding, tripod, and lighting shoots at ASI-protected monuments require prior written approval and fee payment.',
      whatToDo: 'Apply online or at the ASI circle office before scheduling the shoot.',
      citation: 'AMASR Rules, 1959 — Rule 8',
      icon: Icons.account_balance_rounded,
    ),
    RealLifeSituation(
      number: 3,
      title: 'Taking a Close-Up of a Street Vendor',
      scenario: 'You want a sharp portrait of a tea or flower seller working at a busy morning market.',
      status: LegalStatus.consentRequired,
      explanation: 'Even in a public market, identifiable close-up portraits deserve respect and permission under privacy norms.',
      whatToDo: 'Smile, ask briefly, show them the shot on your screen, and respect a "no".',
      citation: 'Art. 21 — Right to Privacy',
      icon: Icons.storefront_rounded,
    ),
    RealLifeSituation(
      number: 4,
      title: 'Photographing Children Playing in a Park',
      scenario: 'You notice kids laughing on swings and want to take a close-up photo for Instagram.',
      status: LegalStatus.consentRequired,
      explanation: 'Children enjoy heightened privacy and safety protection. Never photograph identifiable minors without a parent or guardian’s permission.',
      whatToDo: 'Ask the parent/guardian first — or shoot wide back-lit silhouettes without identifiable faces.',
      citation: 'POCSO Principles & Art. 21',
      icon: Icons.child_care_rounded,
    ),
    RealLifeSituation(
      number: 5,
      title: 'Selfie at an Airport Security Lane',
      scenario: 'You try to vlog while passing through CISF frisking, X-ray baggage scanners, or immigration.',
      status: LegalStatus.restricted,
      explanation: 'Aviation security checkpoints, screening monitors, immigration, and customs counters are strictly restricted for photography.',
      whatToDo: 'Put your camera/phone away until you clear security and enter public seating areas.',
      citation: 'BCAS / CISF Security Rules',
      icon: Icons.local_airport_rounded,
    ),
    RealLifeSituation(
      number: 6,
      title: 'Filming Inside a City Metro Train',
      scenario: 'You pull out your camera to record a transition reel inside a Metro station or coach.',
      status: LegalStatus.restricted,
      explanation: 'Most Indian Metro networks prohibit photography and filming on platforms and inside trains for passenger safety and security.',
      whatToDo: 'Look for station signage and obtain formal Metro corporate permission for shoots.',
      citation: 'Metro Rail Security Guidelines',
      icon: Icons.subway_rounded,
    ),
    RealLifeSituation(
      number: 7,
      title: 'DSLR Shoot on a Railway Platform',
      scenario: 'You bring a tripod and microphone to record a short documentary at a railway junction.',
      status: LegalStatus.permitRequired,
      explanation: 'While casual phone snaps may be tolerated, professional cameras, tripods, and commercial filming require DRM/PRO approval.',
      whatToDo: 'Request permission from the Divisional Railway Manager (DRM) and stay behind yellow safety lines.',
      citation: 'Indian Railways Photography Guidelines',
      icon: Icons.train_rounded,
    ),
    RealLifeSituation(
      number: 8,
      title: 'Clicking Photos Inside a Hospital Ward',
      scenario: 'You record a busy emergency room or a patient bed to share on social media.',
      status: LegalStatus.restricted,
      explanation: 'Hospitals protect patient dignity, confidentiality, and medical privacy under Article 21. Unconsented recording is intrusive and restricted.',
      whatToDo: 'Get written hospital PRO permission and explicit patient consent before filming.',
      citation: 'Art. 21 — Patient Privacy Norms',
      icon: Icons.local_hospital_rounded,
    ),
    RealLifeSituation(
      number: 9,
      title: 'Shooting Past a Military Base Gate',
      scenario: 'You zoom your telephoto lens toward an army cantonment gate or naval dockyard.',
      status: LegalStatus.restricted,
      explanation: 'Photographing prohibited defence, border, radar, or strategic sites can lead to serious criminal action under the Official Secrets Act.',
      whatToDo: 'Keep your camera inside your bag and obey "Prohibited Area" boards immediately.',
      citation: 'Official Secrets Act, 1923 — Sec. 3',
      icon: Icons.shield_rounded,
    ),
    RealLifeSituation(
      number: 10,
      title: 'Flying a Drone Over a Hill Station',
      scenario: 'You want an aerial sunset shot with your drone near a tourist viewpoint.',
      status: LegalStatus.permitRequired,
      explanation: 'India divides airspace into Green, Yellow, and Red zones. Even small drones must respect Digital Sky maps, altitude caps, and private homes.',
      whatToDo: 'Check and screenshot the live Digital Sky zone status before every takeoff.',
      citation: 'DGCA Drone Rules, 2021',
      icon: Icons.flight_rounded,
    ),
    RealLifeSituation(
      number: 11,
      title: 'Brand Product Shoot in a Shopping Mall',
      scenario: 'You set up a fashion shoot with models inside a popular mall atrium without asking.',
      status: LegalStatus.permitRequired,
      explanation: 'Malls, cafes, and hotels are privately owned spaces open to visitors by invitation. Management can restrict cameras and ask you to stop.',
      whatToDo: 'Get written permission from mall management before bringing lights or models.',
      citation: 'Private Property Policy',
      icon: Icons.shopping_bag_rounded,
    ),
    RealLifeSituation(
      number: 12,
      title: 'Photographing a Public Sculpture or Building',
      scenario: 'You click an architectural shot of a famous permanent public monument or statue to post online.',
      status: LegalStatus.allowed,
      explanation: 'India’s Copyright Act provides a Freedom of Panorama exception allowing photos of permanent public architecture and sculptures.',
      whatToDo: 'Post your original shot freely — just avoid copying another photographer’s image.',
      citation: 'Copyright Act, 1957 — Sec. 52(1)(t) & (u)',
      icon: Icons.location_city_rounded,
    ),
    RealLifeSituation(
      number: 13,
      title: 'Taking a Photo Inside a Voting Booth',
      scenario: 'You try to snap a picture of the EVM screen while casting your vote.',
      status: LegalStatus.restricted,
      explanation: 'Secret ballot rules strictly prohibit photographing your vote or filming inside a polling booth during elections.',
      whatToDo: 'Keep your phone away inside — take a proud inked-finger selfie outside the centre instead!',
      citation: 'Election Commission Secrecy Norms',
      icon: Icons.how_to_vote_rounded,
    ),
    RealLifeSituation(
      number: 14,
      title: 'Tiger Sighting on a Forest Safari',
      scenario: 'A rare tiger walks past your jeep and you want to shoot with flash and share the exact GPS pin.',
      status: LegalStatus.permitRequired,
      explanation: 'National parks require entry and camera permits. Flash disturbs wildlife, and exact GPS pins help poachers locate endangered species.',
      whatToDo: 'Turn off flash and shutter beeps, pay the camera fee, and strip GPS EXIF before posting.',
      citation: 'Wild Life (Protection) Act, 1972',
      icon: Icons.park_rounded,
    ),
    RealLifeSituation(
      number: 15,
      title: 'Using a Stranger’s Face in a Paid Ad',
      scenario: 'You picked a candid street photo of a smiling commuter to feature on a brand billboard.',
      status: LegalStatus.consentRequired,
      explanation: 'Commercial ads using an identifiable person’s likeness generally require signed consent to respect privacy and publicity rights.',
      whatToDo: 'Use a signed model release for any commercial campaign or stock licensing.',
      citation: 'Art. 21 Privacy & Commercial Law',
      icon: Icons.campaign_rounded,
    ),
  ];
}
