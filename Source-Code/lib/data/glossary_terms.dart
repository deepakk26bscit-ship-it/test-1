class GlossaryTerm {
  const GlossaryTerm({
    required this.term,
    required this.pronunciation,
    required this.origin,
    required this.definition,
  });

  final String term;
  final String pronunciation;
  final String origin;
  final String definition;
}

const List<String> kGlossaryOrigins = [
  'All',
  'South Asia',
  'East Asia',
  'North Africa',
  'Mediterranean',
];

const List<GlossaryTerm> kGlossaryTerms = [
  GlossaryTerm(
    term: 'Abrus precatorius',
    pronunciation: 'AH-broos preh-kah-TOR-ee-us',
    origin: 'South Asia',
    definition:
        'A climbing vine whose small red-and-black seeds weigh almost the same amount naturally, making them useful as ancient jeweler’s weights (ratti).',
  ),
  GlossaryTerm(
    term: 'Arthashastra',
    pronunciation: 'ahr-thah-SHAH-strah',
    origin: 'South Asia',
    definition:
        'An ancient Indian treatise on statecraft, economics, and governance that records early standards for weights, lengths, and fair market trade.',
  ),
  GlossaryTerm(
    term: 'Centuriation',
    pronunciation: 'sen-chur-ee-AY-shun',
    origin: 'Mediterranean',
    definition:
        'The Roman practice of dividing newly settled land into neat square grids using standardized surveying rods and right-angle tools.',
  ),
  GlossaryTerm(
    term: 'Edo Period',
    pronunciation: 'EH-doh',
    origin: 'East Asia',
    definition:
        'An era in Japanese history (1603–1868) known for thriving urban craft, refined carpentry, and widespread use of shaku and masu measures.',
  ),
  GlossaryTerm(
    term: 'Ghatikā',
    pronunciation: 'ghah-tee-KAH',
    origin: 'South Asia',
    definition:
        'A traditional water-clock vessel—a small copper bowl with a tiny hole in the bottom that sinks after one ghati (about 24 minutes).',
  ),
  GlossaryTerm(
    term: 'Ma’at',
    pronunciation: 'mah-AHT',
    origin: 'North Africa',
    definition:
        'The ancient Egyptian principle of truth, balance, and cosmic harmony. Fair and accurate measuring rods were seen as expressions of Ma’at.',
  ),
  GlossaryTerm(
    term: 'Mandi',
    pronunciation: 'MUN-dee',
    origin: 'South Asia',
    definition:
        'A traditional wholesale grain and produce market where goods were historically scooped and weighed using brass seer vessels.',
  ),
  GlossaryTerm(
    term: 'Masu',
    pronunciation: 'MAH-soo',
    origin: 'East Asia',
    definition:
        'A square wooden measuring box—commonly made from cedar—traditionally used in Japan to measure rice and serve sake by the gō.',
  ),
  GlossaryTerm(
    term: 'Miyadaiku',
    pronunciation: 'mee-yah-DY-koo',
    origin: 'East Asia',
    definition:
        'Master Japanese carpenters who specialize in building and restoring wooden shrines and temples without nails, often using shaku proportions.',
  ),
  GlossaryTerm(
    term: 'Nilometer',
    pronunciation: 'ny-LOM-ih-ter',
    origin: 'North Africa',
    definition:
        'A stone staircase or marked column built beside the Nile River to track its annual flood height in cubits and digits.',
  ),
  GlossaryTerm(
    term: 'Passus',
    pronunciation: 'PAH-soos',
    origin: 'Mediterranean',
    definition:
        'A Roman double-pace (left foot, then right foot) measuring five Roman feet. One thousand passus formed one mille passus—the ancestor of the mile.',
  ),
  GlossaryTerm(
    term: 'Sashigane',
    pronunciation: 'sah-shee-GAH-neh',
    origin: 'East Asia',
    definition:
        'A flat L-shaped metal carpenter’s square marked in traditional shaku and sun units to lay out angles and timber joints quickly.',
  ),
  GlossaryTerm(
    term: 'Seked',
    pronunciation: 'SEH-ked',
    origin: 'North Africa',
    definition:
        'An ancient Egyptian slope measurement showing how many palms a pyramid face stepped inward for every royal cubit it rose upward.',
  ),
  GlossaryTerm(
    term: 'Sulba Sutras',
    pronunciation: 'SHOOL-bah SOO-trahs',
    origin: 'South Asia',
    definition:
        'Early Indian geometry manuals ("rules of the cord") that explained how to lay out exact altar shapes using measured ropes and angulas.',
  ),
  GlossaryTerm(
    term: 'Tatami',
    pronunciation: 'tah-TAH-mee',
    origin: 'East Asia',
    definition:
        'Traditional woven rush-straw floor mats in Japan. Two standard tatami mats placed side by side equal one tsubo of floor area.',
  ),
  GlossaryTerm(
    term: 'Wadokei',
    pronunciation: 'wah-DOH-kay',
    origin: 'East Asia',
    definition:
        'An ingenious mechanical clock from Edo-period Japan designed to adjust hour lengths automatically as daylight changed across the seasons.',
  ),
];
