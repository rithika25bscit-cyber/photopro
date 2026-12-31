import 'package:material_ui/material_ui.dart';

import '../models/law_topic.dart';
import '../models/quiz_item.dart';
import '../models/scenario_check.dart';
import '../theme/app_theme.dart';

abstract final class PhotoraData {
  static const List<String> lawCategories = [
    'All',
    'Street',
    'Public Events',
    'Privacy',
    'Social Media',
    'Restrictions',
    'Commercial',
  ];

  static const List<LawByte> lawBytes = [
    LawByte(
      tag: 'CONSTITUTION',
      headline: 'Your lens is part of free expression',
      detail:
          'Article 19(1)(a) protects creative expression in public spaces — subject to reasonable restrictions for security, public order, decency, and privacy.',
    ),
    LawByte(
      tag: 'ASI HERITAGE',
      headline: 'Handheld vs. Tripod at monuments',
      detail:
          'At most ASI monuments, handheld personal cameras are allowed without fees, while tripods, drones, lighting rigs, and commercial shoots need prior written permission.',
    ),
    LawByte(
      tag: 'DRONE RULES 2021',
      headline: 'Green zone means check Digital Sky first',
      detail:
          'Under DGCA Drone Rules 2021, always verify Green, Yellow, or Red zone status on the Digital Sky map before lifting off — Red zones require Central Govt approval.',
    ),
    LawByte(
      tag: 'PRIVACY FIRST',
      headline: 'Legal does not always mean respectful',
      detail:
          'Article 21 recognizes privacy as a fundamental right. Ask before taking close-ups of individuals, and never photograph minors without parent or guardian consent.',
    ),
  ];

  static const List<LawTopic> lawTopics = [
    LawTopic(
      id: 'art-19-expression',
      title: 'Freedom of Photography in Public',
      category: 'Constitution',
      status: LegalStatus.allowed,
      citation: 'Article 19(1)(a) & 19(2), Constitution of India',
      simpleSummary:
          'If you can see it from a normal public road, you can usually click it — as long as it is safe, respectful, and not restricted.',
      realLifeExample:
          'Taking sunset photos of Marine Drive or a colourful Diwali street market from the footpath is generally okay.',
      summary:
          'Citizens generally have the freedom to photograph scenes, streets, and events visible from public spaces as a form of expression and documentation. However, Article 19(2) allows reasonable restrictions for sovereignty, security, public order, decency, morality, and defamation.',
      dos: [
        'Photograph streets, festivals, architecture, and daily life openly from public areas.',
        'Respect local barricades, temporary police advisories, and signage.',
        'Carry ID and stay calm if questioned by authorities.',
      ],
      donts: [
        'Do not obstruct traffic, emergency services, or public movement.',
        'Do not treat Article 19(1)(a) as unlimited — privacy and security laws still apply.',
        'Do not enter fenced or private property without permission.',
      ],
      practicalTip:
          'If someone politely asks not to be photographed, lowering your camera builds trust and avoids conflict.',
      icon: Icons.gavel_rounded,
      accentColor: PhotoraColors.royalIndigo,
      tags: ['constitution', 'rights', 'public', 'expression', 'street'],
    ),
    LawTopic(
      id: 'art-21-privacy',
      title: 'Right to Privacy & Dignity',
      category: 'Privacy',
      status: LegalStatus.consentRequired,
      citation: 'Article 21 (K.S. Puttaswamy v. Union of India, 2017)',
      simpleSummary:
          'Everyone has a right to personal space. Ask before clicking close-ups of strangers, and never shoot inside someone’s private home.',
      realLifeExample:
          'If you want a portrait of a flower seller, smile and ask first — and don’t post someone’s photo in an ad without written permission.',
      summary:
          'The Supreme Court affirmed privacy as an intrinsic part of the right to life and personal liberty. Capturing people in vulnerable, private, or intimate moments — or publishing identifiable portraits for profit without permission — can breach privacy and civil law.',
      dos: [
        'Ask verbal consent for recognizable close-up portraits.',
        'Get written model releases before using identifiable photos in ads or campaigns.',
        'Delete a photo kindly if a subject reasonably objects to being captured.',
      ],
      donts: [
        'Never photograph through windows, balconies, restrooms, or changing rooms.',
        'Never film accident victims, hospital patients, or grieving families without consent.',
        'Do not stalk or repeatedly pursue someone who has declined.',
      ],
      practicalTip:
          'Carry simple bilingual consent cards (English + local language) for street portraits you plan to publish widely.',
      icon: Icons.privacy_tip_rounded,
      accentColor: PhotoraColors.lotusPink,
      tags: ['privacy', 'consent', 'puttaswamy', 'portrait', 'ethics'],
    ),
    LawTopic(
      id: 'streets-markets',
      title: 'Streets, Parks & Public Markets',
      category: 'Public Spaces',
      status: LegalStatus.allowed,
      citation: 'Article 19(1)(a) & Local Municipal Bye-laws',
      simpleSummary:
          'Handheld cameras and phones are welcome on public streets, parks, and beaches — just don’t block people or set up big gear without permission.',
      realLifeExample:
          'Walking through a local bazaar with your phone or mirrorless camera is fine, but bringing lights and a film crew needs local clearance.',
      summary:
          'Public roads, beaches, ghats, and open markets are generally open for handheld personal and street photography. Commercial shoots with crews, tripods, reflectors, or blocking footpaths usually need municipal or police clearance.',
      dos: [
        'Use compact handheld gear to keep walkways clear.',
        'Check with shopkeepers before photographing inside their stalls.',
        'Keep valuable gear secure in crowded bazaars.',
      ],
      donts: [
        'Do not set up light stands or tripods on busy footpaths without permits.',
        'Do not use aggressive flash close to drivers or vendors.',
        'Do not assume a private mall or gated park follows public-street rules.',
      ],
      practicalTip:
          'Showing vendors a quick preview on your screen often turns hesitation into warm hospitality.',
      icon: Icons.storefront_rounded,
      accentColor: PhotoraColors.emeraldSafe,
      tags: ['street', 'market', 'park', 'beach', 'festival'],
    ),
    LawTopic(
      id: 'asi-monuments',
      title: 'ASI Monuments & Heritage Sites',
      category: 'Heritage',
      status: LegalStatus.permitRequired,
      citation: 'AMASR Rules, 1959 (Rule 8) — Archaeological Survey of India',
      simpleSummary:
          'You can take normal handheld photos at most monuments, but tripods, drones, flash, and paid shoots need written permission first.',
      realLifeExample:
          'Clicking the Taj Mahal or Mahabalipuram with your phone is fine, while a pre-wedding shoot with tripods and lights needs an ASI permit.',
      summary:
          'Non-flash handheld personal photography is permitted at most ASI-protected monuments, though some inner sanctums, caves, and museum galleries prohibit cameras. Tripods, studio lights, drones, and commercial filming require prior written permission and fees from ASI.',
      dos: [
        'Look for "No Photography" signs at cave interiors, murals, and museums.',
        'Apply online via ASI for pre-wedding, tripod, or commercial shoots.',
        'Switch off camera flash to protect ancient pigments and carvings.',
      ],
      donts: [
        'Do not climb ruins, railings, or fragile stone carvings for angles.',
        'Do not fly drones near protected heritage monuments without explicit clearance.',
        'Do not ignore heritage guards managing sensitive zones.',
      ],
      practicalTip:
          'Arrive right at opening time for cleaner light, fewer crowds, and smoother tripod-free shooting.',
      icon: Icons.account_balance_rounded,
      accentColor: PhotoraColors.saffron,
      tags: ['asi', 'monument', 'heritage', 'temple', 'tripod', 'commercial'],
    ),
    LawTopic(
      id: 'defence-osa',
      title: 'Defence, Borders & Sensitive Sites',
      category: 'Security',
      status: LegalStatus.restricted,
      citation: 'Official Secrets Act, 1923 (Section 3)',
      simpleSummary:
          'Never photograph army bases, border posts, dockyards, or places with "No Photography" security boards — the law is very strict here.',
      realLifeExample:
          'If you drive past a cantonment gate or naval base showing a "Prohibited Area" sign, keep your camera inside your bag.',
      summary:
          'Photographing prohibited military bases, naval dockyards, border posts, radar installations, nuclear facilities, or sensitive government infrastructure is strictly restricted and can lead to serious criminal prosecution under the Official Secrets Act.',
      dos: [
        'Always obey "Prohibited Area / No Photography" boards immediately.',
        'Check local advisories when travelling near international borders or coastal installations.',
        'Verify with officials before shooting near any cantonment or strategic site.',
      ],
      donts: [
        'Never photograph military convoys, checkpoints, or base gates.',
        'Never use telephoto lenses or drones toward defence perimeters.',
        'Never argue with security personnel enforcing a prohibited zone.',
      ],
      practicalTip:
          'When in doubt near government or strategic buildings, put the camera away inside your bag before passing.',
      icon: Icons.shield_rounded,
      accentColor: PhotoraColors.crimsonRestricted,
      tags: ['defence', 'military', 'border', 'osa', 'security', 'restricted'],
    ),
    LawTopic(
      id: 'drones-dgca',
      title: 'Drones & Aerial Photography',
      category: 'Drones',
      status: LegalStatus.permitRequired,
      citation: 'DGCA Drone Rules, 2021 (Digital Sky Platform)',
      simpleSummary:
          'Always check India’s Digital Sky map before flying a drone. Green zones are generally okay; Yellow and Red zones need permission.',
      realLifeExample:
          'Before launching a drone over a hill viewpoint, check Digital Sky to confirm you are not inside an airport or Red zone.',
      summary:
          'India categorizes airspace into Green, Yellow, and Red zones. Most non-nano drones must be registered with a Unique Identification Number (UIN) on Digital Sky. Yellow and Red zones (such as near airports, borders, and sensitive sites) require prior official permission.',
      dos: [
        'Check the live Digital Sky interactive airspace map before every flight.',
        'Register your drone if above 250g and keep documents accessible.',
        'Maintain visual line of sight and avoid flying directly over crowds.',
      ],
      donts: [
        'Never fly in Red zones or near airport approach paths without Central Govt clearance.',
        'Never fly over private homes or backyards to record residents.',
        'Never exceed permitted altitude limits for Green zones (400 ft AGL).',
      ],
      practicalTip:
          'Screenshot your Digital Sky zone check before heading out in case mobile signal drops at the location.',
      icon: Icons.flight_rounded,
      accentColor: PhotoraColors.peacockTeal,
      tags: ['drone', 'aerial', 'dgca', 'digital sky', 'uav', 'permit'],
    ),
    LawTopic(
      id: 'railways-metro',
      title: 'Railway Stations & Metro',
      category: 'Transit',
      status: LegalStatus.permitRequired,
      citation: 'Indian Railways Guidelines & Metro Rail Security Rules',
      simpleSummary:
          'Quick phone snaps might be tolerated at some stations, but DSLR/tripod/commercial shoots need Railway permission — and most Metros ban photography.',
      realLifeExample:
          'Before filming a vlog with a tripod on a Chennai or Delhi railway platform, get permission from the PRO/DRM office; keep cameras away inside Metro trains.',
      summary:
          'Casual smartphone snapshots on some railway platforms may be tolerated, but professional cameras, tripods, and commercial shoots require prior permission from the Divisional Railway Manager (DRM). Most Metro systems strictly prohibit photography on trains and platforms.',
      dos: [
        'Obtain formal permission from Railways PRO/DRM for DSLR, tripod, or film shoots.',
        'Check city-specific Metro signage before raising a camera.',
        'Stay behind yellow safety lines on platforms at all times.',
      ],
      donts: [
        'Do not cross railway tracks or lean out of moving trains for dramatic angles.',
        'Do not film security screening desks or staff without approval.',
        'Do not fly drones near railway lines, yards, or overhead traction wires.',
      ],
      practicalTip:
          'For travel vlogs, capture your station narration outside the terminal building or inside approved public plazas.',
      icon: Icons.train_rounded,
      accentColor: PhotoraColors.amberCaution,
      tags: ['railway', 'station', 'train', 'metro', 'transit', 'permit'],
    ),
    LawTopic(
      id: 'airports-bcas',
      title: 'Airports & Security Checkpoints',
      category: 'Transit',
      status: LegalStatus.restricted,
      citation: 'BCAS / CISF Aviation Security Guidelines & DGCA Rules',
      simpleSummary:
          'Never film airport security checks, immigration, customs, or X-ray screens. Always check signage before taking casual terminal photos.',
      realLifeExample:
          'A quick selfie at the departure coffee shop is usually fine, but recording CISF frisking lanes, boarding security gates, or runways can get you stopped.',
      summary:
          'Indian airports enforce strict aviation security rules managed by BCAS and CISF. Photography and videography are strictly restricted at security hold areas, frisking booths, X-ray monitors, immigration counters, customs zones, and airside/runway areas. Commercial filming inside terminals requires formal airport operator permission.',
      dos: [
        'Keep your phone and camera stowed during security screening and immigration.',
        'Obey CISF/airport staff directions immediately if asked to stop recording.',
        'Apply in advance with the airport operator for commercial or press shoots.',
      ],
      donts: [
        'Never photograph X-ray baggage monitors, security officers on duty, or radar gear.',
        'Never fly drones within airport funnel/red zones without Central Govt approval.',
        'Never film boarding passes with visible QR codes or personal booking details.',
      ],
      practicalTip:
          'If you love aviation photography, shoot aircraft from designated public viewing spots outside the terminal perimeter — and avoid airport radar installations.',
      icon: Icons.local_airport_rounded,
      accentColor: PhotoraColors.crimsonRestricted,
      tags: ['airport', 'flight', 'cisf', 'bcas', 'security', 'immigration', 'restricted'],
    ),
    LawTopic(
      id: 'hospitals-medical',
      title: 'Hospitals & Medical Spaces',
      category: 'Privacy',
      status: LegalStatus.restricted,
      citation: 'Article 21 (Patient Privacy & Confidentiality Norms)',
      simpleSummary:
          'Hospitals protect sick and stressed people. Never click patients, wards, ICUs, or medical charts without clear hospital and patient permission.',
      realLifeExample:
          'If you are doing a health-awareness video or news story, ask the hospital’s PRO/admin for written clearance and blur patient faces unless they consent.',
      summary:
          'Hospitals, clinics, ICUs, diagnostic labs, and emergency rooms are high-privacy spaces where patients have a strong expectation of dignity and confidentiality under Article 21. Unconsented recording of patients, grieving families, or medical records can violate privacy rights and hospital security rules.',
      dos: [
        'Request written permission from hospital administration/PRO before filming.',
        'Get explicit consent from any patient or attendant before showing their face.',
        'Keep cameras turned off inside ICUs, wards, and waiting areas.',
      ],
      donts: [
        'Never photograph accident victims, emergency patients, or medical reports.',
        'Never record doctors or staff during urgent care without interrupting or invading privacy.',
        'Never post a hospital patient’s photo on social media for sympathy or clicks.',
      ],
      practicalTip:
          'If you need to document an issue regarding your own care, ask politely for official written bills/reports instead of filming other patients in the ward.',
      icon: Icons.local_hospital_rounded,
      accentColor: PhotoraColors.neonPink,
      tags: ['hospital', 'clinic', 'patient', 'icu', 'medical', 'privacy', 'restricted'],
    ),
    LawTopic(
      id: 'courtrooms-govt-restricted',
      title: 'Courtrooms, Polling & Restricted Places',
      category: 'Security',
      status: LegalStatus.restricted,
      citation: 'Court Rules, Election Commission Norms & Official Secrets Act',
      simpleSummary:
          'Some places strictly ban cameras — like courtrooms, voting booths, police lock-ups, nuclear sites, and military bases.',
      realLifeExample:
          'You cannot take photos inside an active courtroom or snap your ballot inside a polling booth; always obey posted "No Photography" signs.',
      summary:
          'Certain public institutions enforce strict photography bans to protect fair trials, secret ballots, investigations, and national security. Courtrooms prohibit recording without judicial permission; polling booths forbid photographing votes; and sensitive government, nuclear, space, and defence facilities remain strictly restricted.',
      dos: [
        'Look for entry boards at courts, government offices, and high-security buildings.',
        'Switch phones to silent and keep cameras inside your bag inside restricted premises.',
        'Seek formal registry or press accreditation when covering official proceedings.',
      ],
      donts: [
        'Never photograph inside voting booths or show ballot/EVM screens.',
        'Never record active court hearings or police lock-ups without official permission.',
        'Never bypass barricades or security gates marked "Restricted Area".',
      ],
      practicalTip:
          'Exterior shots of famous heritage court buildings or public plazas may be allowed from outside the gate — ask the gate guard briefly if you are unsure.',
      icon: Icons.no_photography_rounded,
      accentColor: PhotoraColors.crimsonRestricted,
      tags: ['court', 'courtroom', 'polling', 'voting', 'restricted', 'lockup', 'security'],
    ),
    LawTopic(
      id: 'it-act-voyeurism',
      title: 'Online Sharing, Privacy & Voyeurism',
      category: 'Privacy',
      status: LegalStatus.restricted,
      citation: 'IT Act, 2000 (Sec. 66E) & BNS, 2023 (Sec. 77)',
      simpleSummary:
          'Taking or sharing private, intrusive, or hidden-camera photos without consent is a serious crime in India.',
      realLifeExample:
          'If someone shares private photos online without permission, report it right away at cybercrime.gov.in or dial 1930.',
      summary:
          'Intentionally capturing, publishing, or transmitting images of a person’s private areas without consent is a serious criminal offence under Section 66E of the IT Act. Voyeurism — watching or capturing women engaging in private acts where privacy is expected — is punishable under Section 77 of the Bharatiya Nyaya Sanhita (BNS), 2023.',
      dos: [
        'Respect personal boundaries in crowded transit, festivals, and beaches.',
        'Blur bystanders in sensitive documentary contexts if identity could cause harm.',
        'Report unauthorized image abuse promptly on cybercrime.gov.in or call 1930.',
      ],
      donts: [
        'Never capture upskirt, intrusive, or hidden-camera images.',
        'Never share private or non-consensual images on social media or group chats.',
        'Never misuse zoom lenses into private residences or balconies.',
      ],
      practicalTip:
          'Always ask yourself: "Would I be comfortable if a stranger posted this photo of my family?"',
      icon: Icons.no_photography_rounded,
      accentColor: PhotoraColors.crimsonRestricted,
      tags: ['it act', '66e', 'bns', 'voyeurism', 'cybercrime', 'privacy'],
    ),
    LawTopic(
      id: 'minors-protection',
      title: 'Photographing Children & Minors',
      category: 'Privacy',
      status: LegalStatus.consentRequired,
      citation: 'POCSO Act, 2012 & Child Protection Principles',
      simpleSummary:
          'Always get a parent’s, guardian’s, or teacher’s permission before taking a close-up photo of a child.',
      realLifeExample:
          'At a school event or park, ask the child’s parents first — and never share a child’s school name or live location online.',
      summary:
          'Children enjoy heightened legal and ethical protection in India. Always seek clear permission from a parent, guardian, or school authority before photographing identifiable minors. Indecent or exploitative depiction of children is strictly prohibited with severe penalties under the POCSO Act.',
      dos: [
        'Speak directly to parents, teachers, or guardians before taking a child’s photo.',
        'Keep documentary framing respectful, dignified, and non-identifiable when needed.',
        'Avoid sharing school names, uniforms, or live locations alongside photos of children.',
      ],
      donts: [
        'Never approach unattended children alone with a camera.',
        'Never offer gifts or money to minors to pose for pictures.',
        'Never post sensitive or distressing images of children online.',
      ],
      practicalTip:
          'Wide silhouettes or back-lit scenes capture the joy of childhood while protecting every child’s identity.',
      icon: Icons.child_care_rounded,
      accentColor: PhotoraColors.consentPurple,
      tags: ['children', 'minors', 'pocso', 'consent', 'safety'],
    ),
    LawTopic(
      id: 'copyright-panorama',
      title: 'Copyright & Freedom of Panorama',
      category: 'Copyright',
      status: LegalStatus.allowed,
      citation: 'Copyright Act, 1957 (Sec. 52(1)(t) & 52(1)(u))',
      simpleSummary:
          'Your photos belong to you! Plus, India lets you photograph permanent public buildings and statues without breaking copyright.',
      realLifeExample:
          'Posting your photo of India Gate or a city sculpture is allowed, but copying another photographer’s Instagram shot without permission is not.',
      summary:
          'You generally own the copyright to photos you create. Under Section 52(1)(t) and (u) of the Copyright Act, photographing permanent public sculptures, monuments, and architectural works situated in public places does not infringe copyright — giving India a useful Freedom of Panorama.',
      dos: [
        'Credit your original work with subtle watermarks or metadata.',
        'Use model and property releases for commercial stock or ad licensing.',
        'Distinguish between permanent public art and temporary ticketed exhibitions.',
      ],
      donts: [
        'Do not copy or repost another photographer’s image without license or credit.',
        'Do not photograph copyrighted paintings or museum displays for commercial resale.',
        'Do not assume you can use recognizable brand logos in commercial ads freely.',
      ],
      practicalTip:
          'Store RAW files with original EXIF timestamps — they serve as strong proof of authorship if your photo is stolen.',
      icon: Icons.copyright_rounded,
      accentColor: PhotoraColors.royalIndigo,
      tags: ['copyright', 'panorama', 'architecture', 'commercial', 'release'],
    ),
    LawTopic(
      id: 'police-public-servants',
      title: 'Recording Police & Public Officials',
      category: 'Security',
      status: LegalStatus.permitRequired,
      citation: 'Article 19(1)(a) vs. Official Obstruction & Security Laws',
      simpleSummary:
          'Stay back, stay polite, and never block police work. You cannot enter cordons or film inside restricted lock-ups.',
      realLifeExample:
          'Keep a respectful distance from any traffic check or emergency scene so officers can do their job safely.',
      summary:
          'Recording public servants performing official duties in public areas is generally not prohibited in itself, as long as you do not obstruct their work, enter restricted cordons, or violate security rules. However, filming inside police stations, lock-ups, or sensitive operations may be stopped.',
      dos: [
        'Stay at a safe, non-interfering distance behind any cordon.',
        'Speak politely, identify yourself clearly, and avoid escalating.',
        'Stop recording if legitimately directed inside sensitive operational zones.',
      ],
      donts: [
        'Do not thrust a camera into an officer’s face or block official duties.',
        'Do not broadcast live locations of ongoing emergency or security operations.',
        'Do not delete evidence unlawfully — know how to calmly seek senior review if needed.',
      ],
      practicalTip:
          'Keep your tone calm and respectful — cooperation almost always resolves misunderstandings far faster than debate.',
      icon: Icons.local_police_rounded,
      accentColor: PhotoraColors.saffron,
      tags: ['police', 'officials', 'recording', 'public servant', 'rights'],
    ),
    LawTopic(
      id: 'wildlife-forests',
      title: 'Wildlife Sanctuaries & Forests',
      category: 'Heritage',
      status: LegalStatus.permitRequired,
      citation: 'Wild Life (Protection) Act, 1972',
      simpleSummary:
          'Inside national parks, buy a camera permit, turn off flash, keep your distance, and never share exact GPS spots of rare animals.',
      realLifeExample:
          'On a safari, switch off your shutter beep and keep silent around birds and tigers so they aren’t stressed.',
      summary:
          'Photography inside national parks and tiger reserves requires entry permits and separate camera fees set by state forest departments. Disturbing, baiting, or using flash on wild animals is illegal, and commercial documentaries require special Chief Wildlife Warden approval.',
      dos: [
        'Pay official camera fees and follow guide instructions at all times.',
        'Turn off flash, shutter beep, and autofocus assist lights around wildlife.',
        'Keep strict safe distances from nests, dens, and animal trails.',
      ],
      donts: [
        'Never bait, feed, call, or chase wildlife to force a shot.',
        'Never share exact GPS coordinates of rare or endangered species online.',
        'Never step out of safari vehicles in restricted zones.',
      ],
      practicalTip:
          'Strip location metadata (EXIF GPS) before posting photos of endangered animals to protect them from poachers.',
      icon: Icons.park_rounded,
      accentColor: PhotoraColors.emeraldSafe,
      tags: ['wildlife', 'forest', 'national park', 'nature', 'permit'],
    ),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      id: 'q1',
      question: 'Which Article of the Indian Constitution protects photography as a form of free expression?',
      options: [
        'Article 19(1)(a)',
        'Article 14',
        'Article 32',
        'Article 370',
      ],
      correctIndex: 0,
      explanation:
          'Article 19(1)(a) guarantees freedom of speech and expression, which includes creative documentation in public spaces subject to reasonable restrictions under Article 19(2).',
      citation: 'Constitution of India — Art. 19(1)(a)',
    ),
    QuizQuestion(
      id: 'q2',
      question: 'Which landmark Supreme Court judgment affirmed the Right to Privacy under Article 21?',
      options: [
        'Kesavananda Bharati (1973)',
        'K.S. Puttaswamy v. Union of India (2017)',
        'Maneka Gandhi (1978)',
        'Olga Tellis (1985)',
      ],
      correctIndex: 1,
      explanation:
          'In K.S. Puttaswamy (2017), a nine-judge bench unanimously held that the right to privacy is a fundamental right protected under Article 21.',
      citation: 'Supreme Court of India, 2017',
    ),
    QuizQuestion(
      id: 'q3',
      question: 'At most ASI-protected monuments, which gear usually requires prior written permission?',
      options: [
        'A handheld smartphone without flash',
        'A small point-and-shoot camera',
        'Tripods, studio lighting, or drones',
        'Sunglasses with UV filter',
      ],
      correctIndex: 2,
      explanation:
          'Handheld personal photography is generally allowed at most ASI sites, whereas tripods, commercial rigs, and drones require formal ASI approval.',
      citation: 'AMASR Rules, 1959',
    ),
    QuizQuestion(
      id: 'q4',
      question: 'Under DGCA Drone Rules 2021, which portal displays India’s Green, Yellow, and Red drone zones?',
      options: [
        'DigiLocker',
        'Digital Sky',
        'Parivahan',
        'UMANG',
      ],
      correctIndex: 1,
      explanation:
          'Digital Sky is DGCA’s official online platform for airspace zone maps, drone registration (UIN), and flight permissions.',
      citation: 'DGCA Drone Rules, 2021',
    ),
    QuizQuestion(
      id: 'q5',
      question: 'Photographing prohibited defence bases or military installations can attract which law?',
      options: [
        'Copyright Act, 1957',
        'Consumer Protection Act, 2019',
        'Official Secrets Act, 1923',
        'Motor Vehicles Act, 1988',
      ],
      correctIndex: 2,
      explanation:
          'Section 3 of the Official Secrets Act, 1923 strictly prohibits photographing or sketching designated military and strategic areas.',
      citation: 'Official Secrets Act, 1923 — Sec. 3',
    ),
    QuizQuestion(
      id: 'q6',
      question: 'Under Section 66E of the IT Act, 2000, what is penalized?',
      options: [
        'Taking photos of street art',
        'Capturing or sharing private body images without consent',
        'Using a tripod in a park',
        'Posting sunset photos on social media',
      ],
      correctIndex: 1,
      explanation:
          'Section 66E criminalizes intentionally capturing, publishing, or transmitting images of a person’s private areas without consent.',
      citation: 'IT Act, 2000 — Sec. 66E',
    ),
    QuizQuestion(
      id: 'q7',
      question: 'What does India’s Copyright Act Section 52(1)(t) & (u) generally allow?',
      options: [
        'Copying movie posters for resale',
        'Freedom of Panorama for permanent public sculptures & architecture',
        'Flying drones near airports',
        'Publishing private chats',
      ],
      correctIndex: 1,
      explanation:
          'Section 52(1)(t) and (u) provide exceptions allowing photographs of permanent works of sculpture and architecture situated in public places.',
      citation: 'Copyright Act, 1957',
    ),
    QuizQuestion(
      id: 'q8',
      question: 'What should you ALWAYS do before taking a close-up photo of an identifiable child?',
      options: [
        'Turn on flash for sharpness',
        'Post it with their school name',
        'Ask a parent, guardian, or authorized adult for consent',
        'Nothing if they are standing on a footpath',
      ],
      correctIndex: 2,
      explanation:
          'Children require heightened privacy and safety protection. Always obtain permission from a parent or guardian before photographing identifiable minors.',
      citation: 'POCSO & Child Safety Ethics',
    ),
    QuizQuestion(
      id: 'q9',
      question: 'What is the national helpline number to report cybercrime or unauthorized image sharing in India?',
      options: [
        '1930',
        '139',
        '1075',
        '14567',
      ],
      correctIndex: 0,
      explanation:
          'Call 1930 (National Cyber Crime Helpline) or file a complaint at cybercrime.gov.in to report online privacy violations or image abuse.',
      citation: 'National Cyber Crime Reporting Portal',
    ),
    QuizQuestion(
      id: 'q10',
      question: 'Why should wildlife photographers remove GPS EXIF data before posting rare animal photos?',
      options: [
        'To reduce brightness',
        'To prevent poachers from locating endangered species',
        'To avoid camera battery drain',
        'To make the image square',
      ],
      correctIndex: 1,
      explanation:
          'Removing exact GPS coordinates protects rare and endangered wildlife from illegal tracking and poaching.',
      citation: 'Wild Life (Protection) Act Ethics',
    ),
    QuizQuestion(
      id: 'q11',
      question: 'Which Article lists the reasonable restrictions on freedom of expression under Article 19(1)(a)?',
      options: [
        'Article 19(2)',
        'Article 24',
        'Article 44',
        'Article 51A',
      ],
      correctIndex: 0,
      explanation:
          'Article 19(2) allows reasonable restrictions for sovereignty, national security, public order, decency, morality, and defamation.',
      citation: 'Constitution of India — Art. 19(2)',
    ),
    QuizQuestion(
      id: 'q12',
      question: 'Which agency regulates aviation security restrictions inside Indian airports?',
      options: [
        'ASI',
        'BCAS & CISF',
        'NCERT',
        'SEBI',
      ],
      correctIndex: 1,
      explanation:
          'The Bureau of Civil Aviation Security (BCAS) sets security rules enforced by CISF at airport checkpoints, immigration, and runways.',
      citation: 'BCAS / CISF Guidelines',
    ),
    QuizQuestion(
      id: 'q13',
      question: 'Are you allowed to photograph your EVM ballot screen inside a polling booth in India?',
      options: [
        'Yes, for social media stories',
        'Yes, with flash turned off',
        'No, secret ballot rules strictly forbid it',
        'Only if you are a first-time voter',
      ],
      correctIndex: 2,
      explanation:
          'Election secrecy rules prohibit taking photos inside voting booths. Take a celebratory inked-finger selfie outside the polling centre instead.',
      citation: 'Election Commission Secrecy Norms',
    ),
    QuizQuestion(
      id: 'q14',
      question: 'What permission is needed for a commercial DSLR shoot with tripods on an Indian Railway platform?',
      options: [
        'None if you buy a platform ticket',
        'Prior permission from the DRM / Railways PRO',
        'Only a selfie stick license',
        'A mall security pass',
      ],
      correctIndex: 1,
      explanation:
          'Professional, tripod, and commercial filming at railway stations requires formal approval from the Divisional Railway Manager (DRM) or PRO.',
      citation: 'Indian Railways Photography Guidelines',
    ),
    QuizQuestion(
      id: 'q15',
      question: 'What is generally true about photography inside city Metro stations across India?',
      options: [
        'Reels are allowed on all tracks',
        'Most Metro networks restrict photography and filming',
        'Drones are allowed underground',
        'Flash is mandatory inside coaches',
      ],
      correctIndex: 1,
      explanation:
          'Most Indian Metro systems ban photography on platforms and inside coaches for passenger safety and security unless formally permitted.',
      citation: 'Metro Rail Security Guidelines',
    ),
    QuizQuestion(
      id: 'q16',
      question: 'Which section of the Bharatiya Nyaya Sanhita (BNS), 2023 criminalizes voyeurism?',
      options: [
        'Section 77',
        'Section 10',
        'Section 150',
        'Section 300',
      ],
      correctIndex: 0,
      explanation:
          'Section 77 of the BNS, 2023 penalizes watching or capturing images of a woman engaging in a private act where privacy is expected.',
      citation: 'BNS, 2023 — Sec. 77',
    ),
    QuizQuestion(
      id: 'q17',
      question: 'Are shopping malls, hotels, and cafes treated as unlimited public streets for photography?',
      options: [
        'Yes, always',
        'No, they are private properties that may set camera rules',
        'Only on Sundays',
        'Only for vloggers',
      ],
      correctIndex: 1,
      explanation:
          'Malls, cafes, and hotels are privately owned spaces open by invitation. Management can restrict photography or ask you to obtain permission.',
      citation: 'Private Property Rights',
    ),
    QuizQuestion(
      id: 'q18',
      question: 'Under DGCA Drone Rules 2021, what is the standard maximum altitude in a Green Zone?',
      options: [
        '50 ft AGL',
        '400 ft AGL',
        '2,000 ft AGL',
        '10,000 ft AGL',
      ],
      correctIndex: 1,
      explanation:
          'Green Zone flights are generally permitted up to 400 ft above ground level (AGL), subject to local safety and privacy rules.',
      citation: 'DGCA Drone Rules, 2021',
    ),
    QuizQuestion(
      id: 'q19',
      question: 'What is a UIN in the context of Indian drone photography?',
      options: [
        'Universal Image Number',
        'Unique Identification Number for a registered drone',
        'Urban Instagram Network',
        'User Internet Node',
      ],
      correctIndex: 1,
      explanation:
          'Most non-nano drones in India must be registered on Digital Sky and assigned a Unique Identification Number (UIN).',
      citation: 'DGCA Drone Rules, 2021',
    ),
    QuizQuestion(
      id: 'q20',
      question: 'Which document is best practice before using a stranger’s recognizable face in a paid advertisement?',
      options: [
        'A signed model release',
        'A train ticket',
        'A movie stub',
        'No permission is ever needed',
      ],
      correctIndex: 0,
      explanation:
          'A signed model release protects both the subject and photographer when using identifiable portraits in ads or commercial licensing.',
      citation: 'Art. 21 Privacy & Commercial Law',
    ),
    QuizQuestion(
      id: 'q21',
      question: 'What is the safest ethical approach when photographing inside a hospital ward or ICU?',
      options: [
        'Film patients without interrupting them',
        'Get written hospital PRO permission and explicit patient consent',
        'Use bright flash for clarity',
        'Post live location stories immediately',
      ],
      correctIndex: 1,
      explanation:
          'Hospitals protect patient dignity and confidentiality under Article 21. Never film patients or records without clear approval.',
      citation: 'Art. 21 — Patient Privacy',
    ),
    QuizQuestion(
      id: 'q22',
      question: 'Does giving credit or tagging a photographer on Instagram let you repost their photo without permission?',
      options: [
        'Yes, tagging replaces copyright',
        'No, credit alone is not a license',
        'Yes, if you use a hashtag',
        'Yes, for commercial ads',
      ],
      correctIndex: 1,
      explanation:
          'Under the Copyright Act 1957, photos remain protected by the creator’s copyright. Always obtain permission or a valid license.',
      citation: 'Copyright Act, 1957',
    ),
    QuizQuestion(
      id: 'q23',
      question: 'Why is flash photography discouraged inside ancient caves, murals, and museums?',
      options: [
        'It makes walls taller',
        'It can damage fragile pigments and disturb visitors',
        'It deletes memory cards',
        'It violates traffic laws',
      ],
      correctIndex: 1,
      explanation:
          'Strong repeated flashes accelerate fading of delicate heritage artworks and murals, which is why ASI restricts flash in sensitive interiors.',
      citation: 'AMASR Rules, 1959',
    ),
    QuizQuestion(
      id: 'q24',
      question: 'Which pan-India emergency number connects to Police, Fire, and Ambulance?',
      options: [
        '112',
        '199',
        '411',
        '999',
      ],
      correctIndex: 0,
      explanation:
          '112 is India’s single unified emergency response helpline available 24x7 across states.',
      citation: 'Emergency Response Support System',
    ),
    QuizQuestion(
      id: 'q25',
      question: 'What is India’s dedicated 24x7 helpline for child protection and assistance?',
      options: [
        '1098',
        '1363',
        '1001',
        '1800',
      ],
      correctIndex: 0,
      explanation:
          'Childline India (1098) is a 24x7 toll-free emergency helpline dedicated to supporting children in need of care and protection.',
      citation: 'Childline India / NCPCR',
    ),
    QuizQuestion(
      id: 'q26',
      question: 'When documenting police work in a public street, what rule should you always follow?',
      options: [
        'Block traffic to get closer',
        'Stay back behind cordons and never obstruct official duties',
        'Enter the police lock-up to film',
        'Argue loudly to draw attention',
      ],
      correctIndex: 1,
      explanation:
          'Keep a safe, non-interfering distance and communicate politely. Obstructing active duties or entering restricted operational zones can be stopped.',
      citation: 'Public Order & Art. 19(2)',
    ),
    QuizQuestion(
      id: 'q27',
      question: 'Why should you avoid posting photos of boarding passes showing barcodes or QR codes?',
      options: [
        'They blur easily',
        'They can expose your PNR, email, and personal travel details',
        'Airlines delete them automatically',
        'They lower follower counts',
      ],
      correctIndex: 1,
      explanation:
          'Boarding pass barcodes contain sensitive personal booking data that can be misused to access itineraries or personal information.',
      citation: 'Personal Data Safety Tips',
    ),
    QuizQuestion(
      id: 'q28',
      question: 'Which Act governs wildlife sanctuary permits and bans harassing or baiting wild animals?',
      options: [
        'Wild Life (Protection) Act, 1972',
        'Companies Act, 2013',
        'Trademark Act, 1999',
        'RTI Act, 2005',
      ],
      correctIndex: 0,
      explanation:
          'The Wild Life (Protection) Act, 1972 protects wild animals and habitats; commercial shoots inside reserves require Chief Wildlife Warden approval.',
      citation: 'Wild Life (Protection) Act, 1972',
    ),
    QuizQuestion(
      id: 'q29',
      question: 'What is the best first response if a stranger politely asks you not to take their portrait?',
      options: [
        'Keep clicking rapidly',
        'Smile, lower your camera, and respect their privacy',
        'Demand their ID card',
        'Post the photo anyway with their name',
      ],
      correctIndex: 1,
      explanation:
          'Respecting a polite "no" de-escalates tension immediately and reflects ethical, responsible photography in India.',
      citation: 'Photora Ethics Guide',
    ),
    QuizQuestion(
      id: 'q30',
      question: 'Which proof helps demonstrate you originally created a photograph if someone steals it online?',
      options: [
        'Original RAW file with EXIF timestamp',
        'A screenshot of someone else’s repost',
        'Deleting the original file immediately',
        'Renaming the file to "final.jpg"',
      ],
      correctIndex: 0,
      explanation:
          'Keeping original RAW files with camera EXIF metadata and timestamps provides strong evidence of authorship in copyright disputes.',
      citation: 'Copyright Act, 1957 Best Practice',
    ),
  ];

  static const List<MythItem> myths = [
    MythItem(
      myth: '“I can shoot anything anywhere because of Article 19(1)(a).”',
      fact:
          'False. Article 19(1)(a) is subject to reasonable restrictions under Article 19(2) — including national security, public order, decency, defamation, and privacy rights.',
      citation: 'Art. 19(2) & Art. 21',
    ),
    MythItem(
      myth: '“Shopping malls and cafes are public places, so they can’t stop me.”',
      fact:
          'False. Malls, hotels, cafes, and offices are privately owned spaces open to the public by invitation. Owners may set and enforce photography rules.',
      citation: 'Private Property Rights',
    ),
    MythItem(
      myth: '“No tripod means commercial shooting is allowed at monuments.”',
      fact:
          'False. Commercial shoots (brands, ads, paid music videos, pre-wedding shoots with crews) at ASI monuments require written permission regardless of tripod use.',
      citation: 'AMASR Rules, 1959',
    ),
    MythItem(
      myth: '“Small toy drones never need any zone check.”',
      fact:
          'False. Even nano drones must respect Red zones (airports, military bases, border areas) and private property privacy.',
      citation: 'DGCA Drone Rules, 2021',
    ),
    MythItem(
      myth: '“Posting a stranger’s close-up in an ad is fine if taken on a road.”',
      fact:
          'False. Commercial use of an identifiable person’s likeness generally requires a signed model release to avoid privacy or personality-rights disputes.',
      citation: 'Privacy & Publicity Law',
    ),
    MythItem(
      myth: '“Indian copyright law bans photos of famous public buildings.”',
      fact:
          'False. Under Section 52(1)(t) & (u) of the Copyright Act, photographing permanent architecture and public sculptures situated in public spaces is permitted.',
      citation: 'Copyright Act, 1957',
    ),
    MythItem(
      myth: '“If a photo is on Instagram or Google, it’s free to reuse.”',
      fact:
          'False. Online images remain protected by the creator’s copyright. Always obtain permission or use properly licensed assets.',
      citation: 'Copyright Act, 1957',
    ),
    MythItem(
      myth: '“Arguing loudly protects my photography rights better.”',
      fact:
          'False. Calm, polite communication and carrying valid ID/permits resolves most stops peacefully and safely.',
      citation: 'Best Practice Guide',
    ),
    MythItem(
      myth: '“You can take close-up photos of children in parks without asking.”',
      fact:
          'False. Children have heightened privacy and safety protections. Always ask a parent, guardian, or teacher before photographing identifiable minors.',
      citation: 'POCSO Principles & Art. 21',
    ),
    MythItem(
      myth: '“Filming airport security lanes and X-ray monitors is totally fine.”',
      fact:
          'False. BCAS and CISF rules strictly prohibit photography at frisking booths, X-ray baggage monitors, immigration, and customs lanes.',
      citation: 'BCAS / CISF Aviation Security Rules',
    ),
    MythItem(
      myth: '“Every city Metro lets you shoot reels freely on platforms.”',
      fact:
          'False. Most Indian Metro systems ban photography and filming on platforms and inside trains without formal written permission.',
      citation: 'Metro Rail Security Guidelines',
    ),
    MythItem(
      myth: '“Hospital wards are public places, so anyone can film patients.”',
      fact:
          'False. Hospitals protect patient confidentiality and dignity under Article 21. Never record patients, ICUs, or medical charts without approval.',
      citation: 'Art. 21 — Patient Privacy Norms',
    ),
    MythItem(
      myth: '“Snapping a photo of your EVM screen inside a polling booth is harmless.”',
      fact:
          'False. Election secrecy rules strictly forbid taking photos inside voting booths. Take your inked-finger selfie outside the centre instead!',
      citation: 'Election Commission Secrecy Norms',
    ),
    MythItem(
      myth: '“Tagging a photographer lets me repost their work without permission.”',
      fact:
          'False. Credit alone is not a license. Under the Copyright Act, always ask permission or use properly licensed images before reposting.',
      citation: 'Copyright Act, 1957',
    ),
    MythItem(
      myth: '“Sharing exact GPS pins of rare wildlife helps other photographers.”',
      fact:
          'False. Live GPS coordinates help poachers track endangered species. Strip location metadata before posting rare wildlife photos online.',
      citation: 'Wild Life (Protection) Act Ethics',
    ),
  ];

  static const List<DeEscalationScript> scripts = [
    DeEscalationScript(
      situation: 'Stopped on a public street',
      english:
          '“Hello, I’m a hobby photographer documenting city life from the public road. I’m not blocking traffic or photographing anyone’s private space. I’m happy to step aside if there’s a concern.”',
      hinglish:
          '“Namaste, main ek hobby photographer hoon aur public road se city life click kar raha hoon. Kisi ki privacy ya traffic disturb nahi kar raha hoon.”',
      color: PhotoraColors.emeraldSafe,
    ),
    DeEscalationScript(
      situation: 'A citizen asks not to be clicked',
      english:
          '“I’m so sorry to disturb you. I respect your privacy — I’ll lower my camera and delete that frame right now.”',
      hinglish:
          '“Maaf kijiye agar aapko bura laga. Main aapki privacy ka samman karta hoon, main woh photo abhi delete kar deta hoon.”',
      color: PhotoraColors.lotusPink,
    ),
    DeEscalationScript(
      situation: 'Approached by mall or private security',
      english:
          '“Understood, I wasn’t aware of the property’s camera policy. I’ll pack my camera away right now and can check with management if needed.”',
      hinglish:
          '“Samajh gaya, mujhe policy ka pata nahi tha. Main camera abhi bag mein rakh raha hoon.”',
      color: PhotoraColors.saffron,
    ),
    DeEscalationScript(
      situation: 'Questioned near a restricted zone',
      english:
          '“Thank you for letting me know. I didn’t realize this area is restricted. I’m putting my camera away and moving out immediately.”',
      hinglish:
          '“Batane ke liye shukriya. Mujhe pata nahi tha ki yeh restricted area hai. Main camera band karke turant aage ja raha hoon.”',
      color: PhotoraColors.crimsonRestricted,
    ),
  ];

  static const List<HelplineInfo> helplines = [
    HelplineInfo(
      name: 'National Emergency',
      number: '112',
      description: 'Single pan-India emergency number for Police, Fire, and Ambulance.',
      icon: Icons.emergency_rounded,
      color: PhotoraColors.crimsonRestricted,
    ),
    HelplineInfo(
      name: 'Cyber Crime Helpline',
      number: '1930',
      description: 'Report online harassment, image misuse, or privacy breaches.',
      icon: Icons.security_rounded,
      color: PhotoraColors.royalIndigo,
    ),
    HelplineInfo(
      name: 'Women Helpline',
      number: '181',
      description: '24x7 support for women facing harassment or safety concerns.',
      icon: Icons.support_agent_rounded,
      color: PhotoraColors.lotusPink,
    ),
    HelplineInfo(
      name: 'Childline India',
      number: '1098',
      description: '24x7 emergency helpline for child protection and assistance.',
      icon: Icons.child_friendly_rounded,
      color: PhotoraColors.consentPurple,
    ),
    HelplineInfo(
      name: 'Tourist Helpline',
      number: '1363',
      description: 'Multilingual assistance for domestic and international travellers.',
      icon: Icons.travel_explore_rounded,
      color: PhotoraColors.peacockTeal,
    ),
  ];

  static ScenarioVerdict evaluateScenario({
    required ShootLocation location,
    required ShootPurpose purpose,
    required ShootSubject subject,
  }) {
    if (location == ShootLocation.airportDefence) {
      return const ScenarioVerdict(
        status: LegalStatus.restricted,
        headline: 'Do NOT shoot without official clearance',
        explanation:
            'Airports, defence bases, military gates, and border posts are tightly regulated under the Official Secrets Act, 1923 and BCAS security rules.',
        citation: 'Official Secrets Act, 1923 & BCAS Rules',
        checklist: [
          'Keep your camera packed away near checkpoints and base perimeters.',
          'Never fly drones or use telephoto lenses toward strategic sites.',
          'Obtain formal written clearance from the concerned authority if official.',
        ],
      );
    }

    if (subject == ShootSubject.minors) {
      return const ScenarioVerdict(
        status: LegalStatus.consentRequired,
        headline: 'Parent or guardian consent is mandatory',
        explanation:
            'Even in public spaces, identifiable photos of children require clear permission from a parent, guardian, or authorized institution to respect child protection norms.',
        citation: 'POCSO Act Principles & Article 21 Privacy',
        checklist: [
          'Ask a parent/guardian first before raising the camera.',
          'Avoid posting school names, uniforms, or live GPS locations.',
          'Consider silhouettes or wide shots if consent is unavailable.',
        ],
      );
    }

    if (location == ShootLocation.courtHospital) {
      return const ScenarioVerdict(
        status: LegalStatus.restricted,
        headline: 'Highly restricted — obtain explicit permission',
        explanation:
            'Courtrooms generally prohibit photography without judicial permission, and hospitals protect patient dignity and confidentiality under privacy norms.',
        citation: 'Court Rules & Article 21 (Right to Privacy)',
        checklist: [
          'Never record patients, wards, or courtroom proceedings without approval.',
          'Request press/editorial clearance from hospital administration or court registry.',
          'Keep mobile cameras stowed inside sensitive waiting areas.',
        ],
      );
    }

    if (location == ShootLocation.droneAerial) {
      return ScenarioVerdict(
        status: LegalStatus.permitRequired,
        headline: 'Check Digital Sky zone map before flying',
        explanation:
            purpose == ShootPurpose.commercial
                ? 'Commercial drone shoots require DGCA-compliant UIN registration, remote pilot certification (where applicable), and zone permissions for Yellow/Red airspace.'
                : 'Even for hobby flights, verify Green/Yellow/Red zone status on Digital Sky, stay under 400 ft AGL, and respect private property.',
        citation: 'DGCA Drone Rules, 2021',
        checklist: [
          'Confirm Green Zone status on the Digital Sky map.',
          'Keep drone within visual line of sight and away from crowds.',
          'Never fly over private homes, airports, or heritage monuments without permits.',
        ],
      );
    }

    if (location == ShootLocation.wildlifeForest) {
      return const ScenarioVerdict(
        status: LegalStatus.permitRequired,
        headline: 'Entry permit & camera fee required',
        explanation:
            'National parks and sanctuaries regulate photography through forest department permits. Commercial filming requires special Chief Wildlife Warden approval.',
        citation: 'Wild Life (Protection) Act, 1972',
        checklist: [
          'Pay official camera fees at the park gate.',
          'Disable flash, shutter sound, and autofocus assist light.',
          'Strip GPS EXIF metadata before posting rare species online.',
        ],
      );
    }

    if (location == ShootLocation.railwayMetro) {
      return ScenarioVerdict(
        status: purpose == ShootPurpose.commercial
            ? LegalStatus.restricted
            : LegalStatus.permitRequired,
        headline: 'Prior transit permission usually required',
        explanation:
            'Most Metro networks ban platform/train photography, and Railways requires PRO/DRM approval for DSLR, tripod, or commercial shoots.',
        citation: 'Indian Railways & Metro Security Rules',
        checklist: [
          'Look for station "No Photography" signage.',
          'Apply to the Divisional Railway Manager (DRM) for formal shoots.',
          'Stay away from security scanners and platform edges.',
        ],
      );
    }

    if (location == ShootLocation.privateMall) {
      return const ScenarioVerdict(
        status: LegalStatus.permitRequired,
        headline: 'Ask property management first',
        explanation:
            'Malls, cafes, hotels, and corporate parks are private properties. Owners can restrict photography or require written permission for brand/vlog shoots.',
        citation: 'Private Property & Premises Policy',
        checklist: [
          'Check politely with security or the store manager.',
          'Get written permission for commercial or tripod shoots.',
          'Stop immediately if asked to put your camera away.',
        ],
      );
    }

    if (location == ShootLocation.asiMonument) {
      if (purpose == ShootPurpose.commercial) {
        return const ScenarioVerdict(
          status: LegalStatus.permitRequired,
          headline: 'Written ASI commercial permit required',
          explanation:
              'Commercial, brand, ad, or pre-wedding shoots at ASI-protected monuments require prior approval and fee payment under AMASR Rules.',
          citation: 'AMASR Rules, 1959 — Rule 8',
          checklist: [
            'Submit your shoot plan to the ASI circle office in advance.',
            'Do not bring tripods or lighting rigs without approved paperwork.',
            'Keep flash off near delicate murals and sculptures.',
          ],
        );
      }
      return const ScenarioVerdict(
        status: LegalStatus.allowed,
        headline: 'Handheld personal shots generally allowed',
        explanation:
            'Most ASI monuments allow non-flash handheld personal photography, though certain inner sanctums, caves, and museums prohibit cameras.',
        citation: 'AMASR Rules, 1959',
        checklist: [
          'Watch for "No Photography" signs inside sanctums or galleries.',
          'Leave tripods and drones in your bag unless permitted.',
          'Never climb on fragile heritage carvings.',
        ],
      );
    }

    // Street / Market default
    if (subject == ShootSubject.security) {
      return const ScenarioVerdict(
        status: LegalStatus.permitRequired,
        headline: 'Keep distance & avoid obstruction',
        explanation:
            'Public-duty scenes are generally not banned, but never obstruct police work, enter cordons, or record sensitive operational stations.',
        citation: 'Article 19(1)(a) & Public Order Rules',
        checklist: [
          'Stay well clear of active cordons or traffic stops.',
          'Keep your tone respectful and non-confrontational.',
          'Comply if directed away from sensitive security operations.',
        ],
      );
    }

    if (purpose == ShootPurpose.commercial && subject == ShootSubject.adults) {
      return const ScenarioVerdict(
        status: LegalStatus.consentRequired,
        headline: 'Signed model release recommended',
        explanation:
            'Shooting in a public street is allowed, but using identifiable faces in ads, brand promotions, or commercial campaigns requires consent/model releases.',
        citation: 'Article 21 Privacy & Commercial Law',
        checklist: [
          'Obtain signed model releases for recognizable subjects.',
          'Keep pathways clear or secure municipal permission for crews.',
          'Avoid showing identifiable private homes or sensitive trademarks.',
        ],
      );
    }

    return const ScenarioVerdict(
      status: LegalStatus.allowed,
      headline: 'Generally allowed — shoot respectfully',
      explanation:
          'Public streets, parks, and markets are protected spaces for creative expression in India. Keep walkways clear and respect anyone who prefers not to be photographed.',
      citation: 'Article 19(1)(a) & Article 21',
      checklist: [
        'Use handheld gear without blocking footpaths or vendors.',
        'Ask before taking close-up portraits of individuals.',
        'Respect "No" kindly and move on with a smile.',
      ],
    );
  }
}
