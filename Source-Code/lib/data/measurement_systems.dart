import 'package:flutter/material.dart';

import '../models/measurement_system.dart';

const List<String> kMeasurementCategories = [
  'All',
  'Length',
  'Weight',
  'Volume',
  'Time',
  'Area',
  'Navigation',
];

const List<String> kMeasurementRegions = [
  'All Regions',
  'South Asia',
  'East Asia',
  'North Africa',
  'Mediterranean',
  'Europe & Atlantic',
  'Global Seas',
  'Global Heritage',
];

const List<String> kHistoricalPeriods = [
  'All Periods',
  'Ancient',
  'Classical',
  'Medieval',
  'Modern Craft',
];

const List<UnitSpotlight> kUnitSpotlights = [
  UnitSpotlight(
    unitName: '1 Hasta',
    systemId: 'indian',
    systemName: 'Ancient Indian System',
    targetUnitName: 'Hasta',
    equivalent: '≈ 45.7 cm (18 in)',
    story:
        'Measured from the tip of the elbow to the middle fingertip, used in temple craft, textiles, and daily trade.',
  ),
  UnitSpotlight(
    unitName: '1 Royal Cubit',
    systemId: 'egyptian',
    systemName: 'Ancient Egyptian System',
    targetUnitName: 'Royal Cubit',
    equivalent: '≈ 52.4 cm',
    story:
        'Standardized in granite rods and subdivided into 7 palms of 4 digits each to align monumental stonework.',
  ),
  UnitSpotlight(
    unitName: '1 Shaku',
    systemId: 'japanese',
    systemName: 'Japanese Shaku-Kanhō',
    targetUnitName: 'Shaku',
    equivalent: '≈ 30.3 cm',
    story:
        'Still echoed in traditional carpentry, tatami proportions, and the spacing of wooden joinery.',
  ),
  UnitSpotlight(
    unitName: '1 Fathom',
    systemId: 'maritime',
    systemName: 'Traditional Maritime',
    targetUnitName: 'Fathom',
    equivalent: '1.83 m (6 ft)',
    story:
        'Defined by a sailor’s outstretched arms when hauling sounding lines to gauge water depth.',
  ),
];

const List<MeasurementSystem> kMeasurementSystems = [
  MeasurementSystem(
    id: 'indian',
    name: 'Ancient Indian (Hasta & Yojana)',
    region: 'South Asia',
    era: 'c. 1500 BCE – Present',
    period: 'Ancient',
    summary:
        'Human-proportioned units rooted in architecture, astronomy, weaving, and regional grain markets.',
    categories: ['Length', 'Weight', 'Volume'],
    accentColor: Color(0xFFB4532A),
    icon: Icons.temple_hindu_outlined,
    units: [
      MeasurementUnit(
        name: 'Angula',
        category: 'Length',
        metricEquivalent: '≈ 1.9 cm',
        modernComparison: 'About ¾ inch — roughly the width of a standard thumb.',
        originNote: 'Width of a single finger joint.',
        meaning:
            'Derived from the Sanskrit word for "finger" or "digit," the angula represents the breadth of a person’s middle finger joint.',
        history:
            'Codified in ancient treatises such as the Arthashastra and Sulba Sutras, the angula served as the foundational building block for longer units: 12 angulas made a vitasti (span) and 24 made a hasta (cubit).',
        culturalContext:
            'Traditional Indian sculptors and Vastu architects still reference proportional grids built on angula ratios so statues and doorways feel harmoniously balanced to the human body.',
        usageExamples: [
          'Proportioning classical temple sculptures and iconography',
          'Laying out altar geometry in Vedic ritual manuals',
          'Measuring fine woodworking and brassware details',
        ],
      ),
      MeasurementUnit(
        name: 'Hasta',
        category: 'Length',
        metricEquivalent: '≈ 45.7 cm',
        modernComparison: '18 inches (1.5 ft) — about the height of a carry-on backpack.',
        originNote: 'Elbow to middle fingertip (24 angulas).',
        meaning:
            'Meaning "hand" or "forearm" in Sanskrit, one hasta equals the distance from the point of the elbow to the tip of the extended middle finger.',
        history:
            'Used across the Indian subcontinent for more than two millennia, the hasta was standardized regionally by royal guilds and later aligned closely with the 18-inch half-yard during the colonial era.',
        culturalContext:
            'Known locally as "hath" in many markets, the hasta remains a living gesture among handloom weavers, tailors, and flower vendors who measure garlands and cloth effortlessly by forearm.',
        usageExamples: [
          'Sizing handwoven sarees, dupattas, and cotton fabric',
          'Setting courtyard dimensions in traditional homebuilding',
          'Estimating rope and flower garland lengths at bazaars',
        ],
      ),
      MeasurementUnit(
        name: 'Ratti',
        category: 'Weight',
        metricEquivalent: '≈ 0.12 g',
        modernComparison: 'About 0.6 metric carats — lighter than a single staple.',
        originNote: 'Based on the remarkably uniform Abrus precatorius seed.',
        meaning:
            'Named after the glossy red-and-black seed of the Abrus precatorius vine, chosen by nature for its strikingly consistent mass.',
        history:
            'From Indus-era trade through Mughal mints, jewelers used ratti seeds as natural counterweights. Eight ratti formed one masha, and twelve masha formed one tola of precious metal.',
        culturalContext:
            'Even today, traditional gemologists and astrological jewelers across South Asia still quote gemstone weights in ratti alongside metric carats, linking commerce with botanical heritage.',
        usageExamples: [
          'Weighing goldsmith alloys and silver ornaments',
          'Pricing gemstones such as rubies, pearls, and emeralds',
          'Compounding tiny doses in classical herbal preparations',
        ],
      ),
      MeasurementUnit(
        name: 'Seer',
        category: 'Volume',
        metricEquivalent: '≈ 0.93 kg / L',
        modernComparison: 'Just under 1 liter (or 2 lb) — close to a tall carton of milk.',
        originNote: 'Widely used for grain and dry goods across South Asia.',
        meaning:
            'A practical market measure—called "ser" in Hindi and Urdu—designed for scooping everyday staples like rice, wheat, lentils, and milk.',
        history:
            'Akbar’s 16th-century administrative reforms brought greater consistency to the seer across northern India. In the 19th century, British authorities standardized the government seer at roughly 933 grams before India adopted the metric system in 1956.',
        culturalContext:
            'Brass and iron seer vessels were treasured household heirlooms passed down in farming families, and the phrase "ek ser" still appears in folk songs, recipes, and older literature.',
        usageExamples: [
          'Measuring grain rations and harvests at rural mandis',
          'Selling fresh milk, ghee, and cooking oil by vessel',
          'Following heirloom family recipes for sweets and pickles',
        ],
      ),
    ],
  ),
  MeasurementSystem(
    id: 'japanese',
    name: 'Japanese Shaku-Kanhō',
    region: 'East Asia',
    era: 'c. 700 CE – Modern Craft',
    period: 'Medieval',
    summary:
        'An elegant decimal system of length, volume, and area that shaped tatami rooms and timber joinery.',
    categories: ['Length', 'Area', 'Volume'],
    accentColor: Color(0xFF1F6E6C),
    icon: Icons.architecture_outlined,
    units: [
      MeasurementUnit(
        name: 'Sun',
        category: 'Length',
        metricEquivalent: '≈ 3.03 cm',
        modernComparison: 'About 1.2 inches — close to the diameter of a golf ball.',
        originNote: 'One-tenth of a shaku, common in tailoring and crafts.',
        meaning:
            'One-tenth of a shaku, roughly matching the width of a thumb at the knuckle, making it ideal for fine handwork.',
        history:
            'Introduced to Japan via early East Asian exchanges and refined during the Edo period, the sun became a cornerstone of both everyday carpentry and precision lacquerware.',
        culturalContext:
            'The famed Japanese folk hero Issun-bōshi ("One-Sun Boy") owes his name to this tiny unit. Craftspeople also use sun sizes to describe ceramic bowls, chopstick lengths, and knife blades.',
        usageExamples: [
          'Specifying traditional kitchen knife and blade lengths',
          'Marking fine joinery offsets in woodblock craft',
          'Sizing woven straw mats and kimono trims',
        ],
      ),
      MeasurementUnit(
        name: 'Shaku',
        category: 'Length',
        metricEquivalent: '≈ 30.3 cm',
        modernComparison: 'Almost exactly 1 foot (11.9 in) — the length of a school ruler.',
        originNote: 'Traditional carpenter’s primary measure.',
        meaning:
            'Approximately the length of a human foot or the span between the thumb and forefinger; the word shares its root with the classical Chinese "chi."',
        history:
            'Adopted during the Nara period (8th century), the shaku governed Japanese temple and house design for over a millennium. In 1891, it was legally fixed at 10/33 of a meter.',
        culturalContext:
            'Although Japan transitioned to the metric system in the mid-20th century, traditional carpenters (miyadaiku) still rely on the shaku-based sashigane square because its modular harmony fits timber homes effortlessly.',
        usageExamples: [
          'Framing traditional wooden houses and shrine eaves',
          'Describing the pitch of the shakuhachi bamboo flute (1.8 shaku)',
          'Cutting fabric bolts for kimono tailoring',
        ],
      ),
      MeasurementUnit(
        name: 'Tsubo',
        category: 'Area',
        metricEquivalent: '≈ 3.31 m²',
        modernComparison: 'About 35.6 sq ft — roughly the size of a compact bathroom.',
        originNote: 'Area of two standard tatami mats placed side by side.',
        meaning:
            'A square area measuring six shaku by six shaku (1 ken × 1 ken), immediately visualizable as the footprint of two tatami mats.',
        history:
            'Developed during the Edo period to survey rice fields and urban lots efficiently, the tsubo seamlessly unified land taxation with domestic architecture.',
        culturalContext:
            'Real estate listings in Japan still casually refer to tsubo alongside square meters, and intimate courtyard gardens are famously celebrated as "tsuboniwa"—gardens fitting inside a single tsubo.',
        usageExamples: [
          'Expressing residential floor plans and lot sizes',
          'Designing compact inner courtyard gardens (tsuboniwa)',
          'Estimating roofing tiles and plaster materials',
        ],
      ),
      MeasurementUnit(
        name: 'Gō',
        category: 'Volume',
        metricEquivalent: '≈ 180.4 mL',
        modernComparison: 'About ¾ of a standard cup (6.1 fl oz) — one rice-cooker scoop.',
        originNote: 'Still the everyday serving cup for rice and sake.',
        meaning:
            'Originally representing the amount of uncooked rice needed to feed one person for a single meal, defined as one-tenth of a shō.',
        history:
            'Standardized in wooden square boxes called masu during the late 16th century, the gō allowed farmers, merchants, and households to trade grain with dependable fairness.',
        culturalContext:
            'Nearly every rice cooker sold in Japan today still comes with a 180 mL measuring cup—exactly one gō—and sake served in a cedar masu box preserves this tactile piece of culinary history.',
        usageExamples: [
          'Measuring uncooked rice for daily family meals',
          'Serving a single traditional pour of warm or chilled sake',
          'Portioning dashi broth and seasonings in classic recipes',
        ],
      ),
    ],
  ),
  MeasurementSystem(
    id: 'egyptian',
    name: 'Ancient Egyptian Cubit',
    region: 'North Africa',
    era: 'c. 2700 BCE – 300 BCE',
    period: 'Ancient',
    summary:
        'Precision surveying and architectural measures carved directly onto master stone and wood cubit rods.',
    categories: ['Length', 'Area', 'Volume'],
    accentColor: Color(0xFFC8963E),
    icon: Icons.account_balance_outlined,
    units: [
      MeasurementUnit(
        name: 'Digit',
        category: 'Length',
        metricEquivalent: '≈ 1.87 cm',
        modernComparison: 'About ¾ inch — close to the width of a pencil eraser.',
        originNote: 'Smallest everyday subdivision of a cubit rod.',
        meaning:
            'Known as a "djeba," the digit represented the width of a single human finger and formed the finest common tick mark on Egyptian rulers.',
        history:
            'Surviving cubit rods from the New Kingdom show digits further divided into tiny fractions down to 1/16 of a digit, proving ancient Egypt’s remarkable engineering discipline.',
        culturalContext:
            'Scribes and royal masons used finger-based subdivisions to keep carved reliefs, hieroglyphic columns, and stone block joints astonishingly crisp across massive temple walls.',
        usageExamples: [
          'Fine-tuning stone block tolerances in pyramid construction',
          'Laying out proportional grids for tomb paintings',
          'Recording precise water levels along the Nile nilometers',
        ],
      ),
      MeasurementUnit(
        name: 'Palm',
        category: 'Length',
        metricEquivalent: '≈ 7.48 cm',
        modernComparison: 'Nearly 3 inches — roughly the height of a credit card standing upright.',
        originNote: 'Four digits wide; seven palms form one royal cubit.',
        meaning:
            'Called "shesep," the palm equals the breadth of four closed fingers held tightly together.',
        history:
            'In Egyptian slope math (seked), architects expressed the steepness of a pyramid face by how many palms it receded horizontally for every royal cubit it rose vertically.',
        culturalContext:
            'By tying angle and geometry to the hand, builders could communicate complex pyramid slopes quickly on site without modern trigonometry.',
        usageExamples: [
          'Calculating pyramid face slopes via the seked ratio',
          'Measuring thickness of mudbricks and cedar beams',
          'Checking stone step heights in temple staircases',
        ],
      ),
      MeasurementUnit(
        name: 'Royal Cubit',
        category: 'Length',
        metricEquivalent: '≈ 52.4 cm',
        modernComparison: 'About 20.6 inches — just under the width of a standard pillow.',
        originNote: 'Used to lay out temples, canals, and pyramids.',
        meaning:
            'Named "meh nesut," the royal cubit equals the ordinary forearm cubit (6 palms) plus one extra palm—7 palms or 28 digits in total.',
        history:
            'First attested in the Old Kingdom (c. 2700 BCE), master royal cubit rods were carved from dark stone like granite or basalt and stored in temples as official state standards.',
        culturalContext:
            'Royal cubit rods were both practical tools and sacred symbols of Ma’at—cosmic order and fairness—often inscribed with protective deities and placed inside officials’ tombs.',
        usageExamples: [
          'Surveying the Great Pyramid of Giza’s base and chambers',
          'Mapping irrigation canals along the Nile floodplain',
          'Constructing monumental obelisks and colonnades',
        ],
      ),
    ],
  ),
  MeasurementSystem(
    id: 'roman',
    name: 'Roman Mensura',
    region: 'Mediterranean',
    era: 'c. 500 BCE – 500 CE',
    period: 'Classical',
    summary:
        'Standardized civic and engineering units that kept roads, aqueducts, and markets aligned across an empire.',
    categories: ['Length', 'Weight', 'Volume'],
    accentColor: Color(0xFF7A4435),
    icon: Icons.route_outlined,
    units: [
      MeasurementUnit(
        name: 'Pes (Foot)',
        category: 'Length',
        metricEquivalent: '≈ 29.6 cm',
        modernComparison: '11.65 inches — slightly shorter than a modern 12-inch foot.',
        originNote: 'Base unit divided into 12 unciae (inches) or 16 digiti.',
        meaning:
            'Latin for "foot," the pes was Rome’s core linear unit, ingeniously divisible by both 12 (uncia) and 16 (digitus) for easy mental fractions.',
        history:
            'Bronze folding rulers discovered at Pompeii and across Europe show how Roman engineers carried standardized pes standards from Britain to the Levant.',
        culturalContext:
            'From marching camp layouts to city grid planning (centuriation), the pes left its geometric imprint on the street plans of countless European towns that still stand today.',
        usageExamples: [
          'Drafting stone arches and aqueduct gradients',
          'Measuring standard widths for cobbled Roman roads',
          'Sizing brick stamps and public market stalls',
        ],
      ),
      MeasurementUnit(
        name: 'Mille Passus',
        category: 'Length',
        metricEquivalent: '≈ 1.48 km',
        modernComparison: 'About 0.92 modern miles — an easy 18-minute walk.',
        originNote: 'One thousand double paces — origin of the modern mile.',
        meaning:
            'Literally "one thousand paces," where each pace (passus) counted two full steps—left then right—covering five Roman feet.',
        history:
            'Roman surveyors erected inscribed stone milestones along major highways every mille passus, recording exact distances from the Golden Milestone in the Forum of Rome.',
        culturalContext:
            'The English word "mile" descends directly from mille passus, echoing a time when distance was felt in the rhythm of a traveler’s footsteps.',
        usageExamples: [
          'Placing carved roadside milestones across the empire',
          'Planning legion marching stages and supply stops',
          'Charting postal courier routes along the Via Appia',
        ],
      ),
      MeasurementUnit(
        name: 'Libra',
        category: 'Weight',
        metricEquivalent: '≈ 328.9 g',
        modernComparison: 'About 0.72 lb (11.6 oz) — similar to a full can of soda.',
        originNote: 'Source of the abbreviation "lb" for pound.',
        meaning:
            'Derived from the Latin word for "balance scales," the libra represented both a unit of weight and the idea of fair, poised judgment.',
        history:
            'Divided into 12 unciae (giving rise to the English word "ounce"), the Roman libra anchored Mediterranean trade in grain, olive oil, bronze, and silver coins.',
        culturalContext:
            'Even after Rome fell, the abbreviation "lb" survived in English pounds, and the Italian lira and British pound sterling both trace their names back to this ancient weight.',
        usageExamples: [
          'Weighing silver bullion and standard coinage',
          'Trading Mediterranean olive oil, wine, and spices',
          'Balancing market scales under civic oversight',
        ],
      ),
    ],
  ),
  MeasurementSystem(
    id: 'imperial',
    name: 'British Customary & Imperial',
    region: 'Europe & Atlantic',
    era: 'c. 1200 CE – Present',
    period: 'Medieval',
    summary:
        'A rich tapestry of medieval trade measures formalized into unified yards, stones, and gallons.',
    categories: ['Length', 'Weight', 'Volume', 'Area'],
    accentColor: Color(0xFF3A5A78),
    icon: Icons.balance_outlined,
    units: [
      MeasurementUnit(
        name: 'Chain',
        category: 'Length',
        metricEquivalent: '20.12 m',
        modernComparison: '66 feet (22 yards) — the exact length of a cricket pitch.',
        originNote: 'Gunter’s surveyor chain — also the length of a cricket pitch.',
        meaning:
            'A 66-foot (22-yard) surveying length built from exactly 100 iron links, bridging feet and acres with clever decimal simplicity.',
        history:
            'Invented in 1620 by English clergyman and mathematician Edmund Gunter, the steel chain transformed land mapping across Britain, North America, and Australia.',
        culturalContext:
            'Ten square chains equal one exact acre, and a cricket pitch is precisely one chain long—a quiet sporting reminder of 17th-century surveying heritage.',
        usageExamples: [
          'Laying out a standard 22-yard cricket pitch',
          'Mapping rural parcels, railways, and public roads',
          'Computing exact acreages quickly in the field',
        ],
      ),
      MeasurementUnit(
        name: 'Stone',
        category: 'Weight',
        metricEquivalent: '6.35 kg',
        modernComparison: '14 pounds — about the weight of a large bowling ball.',
        originNote: 'Equivalent to 14 pounds, still used in everyday speech.',
        meaning:
            'Originating from calibrated field stones used as counterweights on balance beams across northern Europe.',
        history:
            'Different trades once used different stones—wool, cheese, and meat each had their own—until the Weights and Measures Act of 1824 standardized the stone at 14 pounds.',
        culturalContext:
            'Across Britain and Ireland, people still instinctively describe personal body weight in stones and pounds even though grocery shelves and clinics display kilograms.',
        usageExamples: [
          'Stating personal body weight in everyday conversation',
          'Weighing wool bales and livestock at country fairs',
          'Handicapping thoroughbred racehorses',
        ],
      ),
      MeasurementUnit(
        name: 'Acre',
        category: 'Area',
        metricEquivalent: '≈ 4,047 m²',
        modernComparison: '43,560 sq ft — roughly ¾ of an American football field.',
        originNote: 'Traditionally the land one yoke of oxen plowed in a day.',
        meaning:
            'From Old English "æcer" (open field), the acre represented a strip of farmland one furlong long by one chain wide—what a team of oxen could till between dawn and dusk.',
        history:
            'Codified during the reign of Edward I and later locked into the Imperial system, the acre shaped property deeds and rural landscapes throughout the English-speaking world.',
        culturalContext:
            'Its elongated rectangular shape reflected the effort required to turn a heavy wooden plow team around at the end of a furrow, turning human labor directly into geometry.',
        usageExamples: [
          'Describing farmland, orchards, and national park tracts',
          'Recording historic land grants and property deeds',
          'Comparing urban park sizes at a glance',
        ],
      ),
    ],
  ),
  MeasurementSystem(
    id: 'maritime',
    name: 'Traditional Maritime',
    region: 'Global Seas',
    era: 'c. 1400 CE – Present',
    period: 'Modern Craft',
    summary:
        'Charting, sounding, and speed units tailored for navigating open oceans by lead line and log.',
    categories: ['Navigation', 'Length'],
    accentColor: Color(0xFF235B6E),
    icon: Icons.explore_outlined,
    units: [
      MeasurementUnit(
        name: 'Fathom',
        category: 'Navigation',
        metricEquivalent: '1.83 m',
        modernComparison: '6 feet — close to the height of a tall doorframe.',
        originNote: 'Arm-span measure for sounding coastal waters.',
        meaning:
            'From Old English "fæthm," meaning "outstretched arms," one fathom captures the distance from fingertip to fingertip across a sailor’s chest.',
        history:
            'Sailors marked sounding ropes with leather, cloth, and knots at fathom intervals so a leadsman could haul in a weighted line and call out water depth even in thick fog.',
        culturalContext:
            'The unit left a deep imprint on language: to "fathom" an idea means to get to the bottom of it—just as a ship’s crew sounded the hidden depth beneath the keel.',
        usageExamples: [
          'Calling water depth with a weighted lead line',
          'Recording coastal depths on historical nautical charts',
          'Estimating anchor chain scope in sheltered harbors',
        ],
      ),
      MeasurementUnit(
        name: 'Cable',
        category: 'Navigation',
        metricEquivalent: '≈ 185.2 m',
        modernComparison: 'About 608 feet — roughly the length of two soccer fields.',
        originNote: 'One-tenth of a nautical mile.',
        meaning:
            'Named after the standard length of a sailing ship’s heavy hemp anchor cable—roughly 100 fathoms or 600 feet.',
        history:
            'As coastal surveying matured in the 18th and 19th centuries, the cable was conveniently aligned to exactly one-tenth of a nautical mile for rapid chart plotting.',
        culturalContext:
            'Naval officers still use cables for close-quarters maneuvering, giving crews an intuitive visual gauge when judging spacing between ships in a convoy or harbor.',
        usageExamples: [
          'Keeping safe spacing between vessels in a fleet',
          'Measuring anchor scope and harbor approach distances',
          'Marking short hazards on marine pilot charts',
        ],
      ),
      MeasurementUnit(
        name: 'Nautical Mile',
        category: 'Navigation',
        metricEquivalent: '1.852 km',
        modernComparison: '1.15 land miles — slightly longer than a standard mile.',
        originNote: 'Tied directly to one minute of latitude on Earth.',
        meaning:
            'A length defined by the planet itself: one minute of arc (1/60th of a degree) along a meridian of latitude.',
        history:
            'Formally tied to the Earth’s curvature during the Age of Sail and internationally standardized at exactly 1,852 meters in 1929.',
        culturalContext:
            'Because latitude lines sit evenly across charts, navigators can pick off nautical miles directly with brass dividers—making it indispensable for both sailors and aviators worldwide.',
        usageExamples: [
          'Plotting open-ocean voyages on Mercator charts',
          'Defining international aviation distances and speeds (knots)',
          'Setting maritime coastal territorial boundaries',
        ],
      ),
    ],
  ),
  MeasurementSystem(
    id: 'timekeeping',
    name: 'Traditional Timekeeping',
    region: 'Global Heritage',
    era: 'c. 1500 BCE – Present',
    period: 'Ancient',
    summary:
        'Solar, water-clock, and seasonal divisions of the day that guided rituals, agriculture, and night watches.',
    categories: ['Time'],
    accentColor: Color(0xFF9C6615),
    icon: Icons.schedule_outlined,
    units: [
      MeasurementUnit(
        name: 'Muhūrta',
        category: 'Time',
        metricEquivalent: '48 min',
        modernComparison: '0.8 hours — about the length of one school class period.',
        originNote: 'One-thirtieth of a traditional 24-hour day.',
        meaning:
            'A classical Sanskrit time unit equal to 2 ghatis (48 modern minutes), dividing the full day-night cycle into 30 equal intervals.',
        history:
            'Referenced in the Vedas, Upanishads, and ancient Indian astronomical texts, the muhūrta helped scholars track celestial transitions alongside water clocks (ghatikā).',
        culturalContext:
            'Families across South Asia still consult the sunrise-linked "brahma muhūrta" for quiet morning study, meditation, and planning auspicious community celebrations.',
        usageExamples: [
          'Timing dawn meditation and daily routines',
          'Scheduling traditional festivals and ceremonies',
          'Dividing temple water-clock schedules evenly',
        ],
      ),
      MeasurementUnit(
        name: 'Ghati',
        category: 'Time',
        metricEquivalent: '24 min',
        modernComparison: '0.4 hours — roughly the runtime of a short sitcom episode.',
        originNote: 'Time for a copper water bowl to fill and sink.',
        meaning:
            'One-sixtieth of a full day-night cycle (24 minutes), named after the small perforated pot used in traditional water clocks.',
        history:
            'Astronomers placed a calibrated copper bowl onto a larger basin of water; each time it sank, an attendant struck a gong to announce one completed ghati.',
        culturalContext:
            'This rhythmic chiming shaped the tempo of courtyards, palaces, and village centers long before mechanical tower clocks arrived.',
        usageExamples: [
          'Marking shifts for palace and civic attendants',
          'Tracking elapsed time during nighttime rituals',
          'Calculating classical astronomical tables',
        ],
      ),
      MeasurementUnit(
        name: 'Vigilia (Night Watch)',
        category: 'Time',
        metricEquivalent: '≈ 3 hr',
        modernComparison: '180 minutes — about the length of a long feature film.',
        originNote: 'One-fourth of the night between sunset and sunrise.',
        meaning:
            'Latin for "watchfulness," the vigilia split the dark hours into four equal seasonal watches that stretched in winter and shrank in summer.',
        history:
            'Adopted by Roman legions and Mediterranean harbors, watches kept sentries alert through rotation signaled by horn blasts at sundials and water clocks.',
        culturalContext:
            'The idea of dividing night into watches entered global literature, maritime ship bells, and everyday speech about "keeping watch."',
        usageExamples: [
          'Rotating sentry duties at Roman camps and city gates',
          'Timing harbor lookout shifts before dawn',
          'Structuring nocturnal prayers and travelers’ rest',
        ],
      ),
      MeasurementUnit(
        name: 'Toki',
        category: 'Time',
        metricEquivalent: '≈ 2 hr',
        modernComparison: '120 minutes — roughly one standard movie or soccer match.',
        originNote: 'Traditional Edo-period seasonal double-hour.',
        meaning:
            'One of twelve double-hours (six for day, six for night) in traditional Japanese timekeeping, named after the twelve zodiac animals.',
        history:
            'During the Edo period, master clockmakers built adjustable brass wadokei clocks whose dials adapted automatically to longer summer days and shorter winter ones.',
        culturalContext:
            'Temple bells announced each toki across castle towns, linking urban life directly to the shifting rhythm of sunrise, dusk, and the seasons.',
        usageExamples: [
          'Ringing temple bells to mark market opening and dusk',
          'Describing seasons and hours in classic Edo literature',
          'Calibrating mechanical Japanese wadokei pillar clocks',
        ],
      ),
    ],
  ),
];
