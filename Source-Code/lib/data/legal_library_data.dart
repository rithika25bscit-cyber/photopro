import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class LegalReferenceResource {
  const LegalReferenceResource({
    required this.title,
    required this.category,
    required this.authority,
    required this.summary,
    required this.url,
    required this.icon,
    required this.color,
  });

  final String title;
  final String category;
  final String authority;
  final String summary;
  final String url;
  final IconData icon;
  final Color color;
}

abstract final class LegalLibraryData {
  static const List<String> categories = [
    'All',
    'Statutes',
    'Aviation & Drones',
    'Heritage & Wildlife',
    'Safety & Rights',
  ];

  static const List<LegalReferenceResource> resources = [
    LegalReferenceResource(
      title: 'Constitution of India',
      category: 'Statutes',
      authority: 'Legislative Department, Ministry of Law & Justice',
      summary: 'Official full text covering Article 19(1)(a) freedom of expression, Article 19(2) restrictions, and Article 21 privacy.',
      url: 'https://legislative.gov.in/constitution-of-india/',
      icon: Icons.gavel_rounded,
      color: PhotoraColors.electricPurple,
    ),
    LegalReferenceResource(
      title: 'India Code — Digital Acts Portal',
      category: 'Statutes',
      authority: 'Government of India',
      summary: 'Searchable official repository of Central Acts including the Official Secrets Act 1923, IT Act 2000, BNS 2023, and POCSO Act 2012.',
      url: 'https://www.indiacode.nic.in/',
      icon: Icons.menu_book_rounded,
      color: PhotoraColors.oceanBlue,
    ),
    LegalReferenceResource(
      title: 'Copyright Office of India',
      category: 'Statutes',
      authority: 'DPIIT, Ministry of Commerce & Industry',
      summary: 'Official guidance on the Copyright Act 1957, authorship ownership, and Section 52 Freedom of Panorama exceptions.',
      url: 'https://copyright.gov.in/',
      icon: Icons.copyright_rounded,
      color: PhotoraColors.royalIndigo,
    ),
    LegalReferenceResource(
      title: 'DGCA Digital Sky Platform',
      category: 'Aviation & Drones',
      authority: 'Directorate General of Civil Aviation',
      summary: 'Live interactive Green, Yellow, and Red airspace zone map, drone registration (UIN), and Drone Rules 2021 permissions.',
      url: 'https://digitalsky.dgca.gov.in/',
      icon: Icons.flight_rounded,
      color: PhotoraColors.peacockTeal,
    ),
    LegalReferenceResource(
      title: 'DGCA Official Portal',
      category: 'Aviation & Drones',
      authority: 'Ministry of Civil Aviation',
      summary: 'Civil aviation regulations, circulars, and safety notifications affecting aerial and airport-area photography.',
      url: 'https://www.dgca.gov.in/',
      icon: Icons.airplanemode_active_rounded,
      color: PhotoraColors.oceanBlue,
    ),
    LegalReferenceResource(
      title: 'Bureau of Civil Aviation Security (BCAS)',
      category: 'Aviation & Drones',
      authority: 'Ministry of Civil Aviation',
      summary: 'Aviation security rules governing restricted airport zones, screening checkpoints, and terminal safety.',
      url: 'https://bcasindia.gov.in/',
      icon: Icons.security_rounded,
      color: PhotoraColors.crimsonRestricted,
    ),
    LegalReferenceResource(
      title: 'Archaeological Survey of India (ASI)',
      category: 'Heritage & Wildlife',
      authority: 'Ministry of Culture',
      summary: 'Official rules, monument lists, and permission guidance for handheld, tripod, and commercial shoots under AMASR Rules 1959.',
      url: 'https://asi.nic.in/',
      icon: Icons.account_balance_rounded,
      color: PhotoraColors.sunsetOrange,
    ),
    LegalReferenceResource(
      title: 'MoEFCC — Wildlife & Forest Laws',
      category: 'Heritage & Wildlife',
      authority: 'Ministry of Environment, Forest & Climate Change',
      summary: 'Official policy hub for the Wild Life (Protection) Act 1972, national parks, sanctuaries, and conservation rules.',
      url: 'https://moef.gov.in/',
      icon: Icons.park_rounded,
      color: PhotoraColors.emeraldSafe,
    ),
    LegalReferenceResource(
      title: 'Indian Railways Portal',
      category: 'Heritage & Wildlife',
      authority: 'Ministry of Railways',
      summary: 'Official railway zone contacts and guidance for DRM/PRO commercial and documentary filming permissions.',
      url: 'https://indianrailways.gov.in/',
      icon: Icons.train_rounded,
      color: PhotoraColors.amberCaution,
    ),
    LegalReferenceResource(
      title: 'National Cyber Crime Reporting Portal',
      category: 'Safety & Rights',
      authority: 'Ministry of Home Affairs (Helpline: 1930)',
      summary: 'Official portal to report non-consensual image sharing, online privacy breaches, and cyber harassment.',
      url: 'https://cybercrime.gov.in/',
      icon: Icons.report_gmailerrorred_rounded,
      color: PhotoraColors.neonPink,
    ),
    LegalReferenceResource(
      title: 'Election Commission of India',
      category: 'Safety & Rights',
      authority: 'Constitutional Authority',
      summary: 'Official guidelines on secret ballot protections and photography restrictions inside polling booths.',
      url: 'https://eci.gov.in/',
      icon: Icons.how_to_vote_rounded,
      color: PhotoraColors.electricPurple,
    ),
    LegalReferenceResource(
      title: 'NCPCR — Child Rights & Protection',
      category: 'Safety & Rights',
      authority: 'Ministry of Women & Child Development',
      summary: 'Official child protection frameworks and ethical standards for safeguarding minors online and in public.',
      url: 'https://ncpcr.gov.in/',
      icon: Icons.child_care_rounded,
      color: PhotoraColors.consentPurple,
    ),
  ];
}
