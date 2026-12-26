class QuizQuestion {
  const QuizQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.region,
    required this.unitName,
  });

  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String region;
  final String unitName;
}

const List<QuizQuestion> kQuizQuestions = [
  QuizQuestion(
    prompt: 'How was the traditional Indian "Hasta" originally measured?',
    options: [
      'From the elbow to the middle fingertip',
      'Across a farmer’s outstretched arms',
      'By stacking ten copper coins',
      'The width of four closed fingers',
    ],
    correctIndex: 0,
    explanation:
        'One Hasta (≈ 45.7 cm or 18 in) spans from the elbow tip to the middle fingertip—still used informally by weavers and garland makers.',
    region: 'South Asia',
    unitName: 'Hasta',
  ),
  QuizQuestion(
    prompt: 'What natural object gave the ancient "Ratti" weight its standard?',
    options: [
      'A dry grain of barley',
      'A glossy red-and-black vine seed',
      'A smooth river pebble',
      'A small seashell',
    ],
    correctIndex: 1,
    explanation:
        'The Abrus precatorius seed is remarkably uniform in weight (≈ 0.12 g), making it ideal for weighing gems and goldsmith alloys.',
    region: 'South Asia',
    unitName: 'Ratti',
  ),
  QuizQuestion(
    prompt: 'How many standard Japanese tatami mats fit inside one "Tsubo"?',
    options: [
      'One mat',
      'Two mats',
      'Four mats',
      'Six mats',
    ],
    correctIndex: 1,
    explanation:
        'One Tsubo (≈ 3.31 m²) equals the footprint of two standard tatami mats placed side by side.',
    region: 'East Asia',
    unitName: 'Tsubo',
  ),
  QuizQuestion(
    prompt: 'Which traditional Japanese measure still matches a rice-cooker cup?',
    options: [
      'Sun (≈ 3.03 cm)',
      'Shaku (≈ 30.3 cm)',
      'Gō (≈ 180.4 mL)',
      'Toki (≈ 2 hr)',
    ],
    correctIndex: 2,
    explanation:
        'One Gō (≈ 180.4 mL) originally represented a single person’s rice portion for one meal and is still the standard scoop in modern rice cookers.',
    region: 'East Asia',
    unitName: 'Gō',
  ),
  QuizQuestion(
    prompt: 'How many palms wide was an Ancient Egyptian "Royal Cubit"?',
    options: [
      '5 palms',
      '6 palms',
      '7 palms',
      '10 palms',
    ],
    correctIndex: 2,
    explanation:
        'The Royal Cubit (≈ 52.4 cm) equaled 7 palms (28 digits)—one palm longer than an ordinary forearm cubit.',
    region: 'North Africa',
    unitName: 'Royal Cubit',
  ),
  QuizQuestion(
    prompt: 'Which modern English word descends from the Roman "Mille Passus"?',
    options: [
      'Meter',
      'Mile',
      'Minute',
      'Milliliter',
    ],
    correctIndex: 1,
    explanation:
        'Mille Passus meant "one thousand double paces" (≈ 1.48 km) and directly gave us the word "mile."',
    region: 'Mediterranean',
    unitName: 'Mille Passus',
  ),
  QuizQuestion(
    prompt: 'What does a traditional maritime "Fathom" measure?',
    options: [
      'Wind speed at sea',
      'Water depth using arm-spans',
      'Distance between two lighthouses',
      'Weight of a ship’s anchor',
    ],
    correctIndex: 1,
    explanation:
        'A Fathom (1.83 m / 6 ft) comes from the Old English word for "outstretched arms" and was used on sounding lines to gauge depth.',
    region: 'Global Seas',
    unitName: 'Fathom',
  ),
  QuizQuestion(
    prompt: 'How long is one traditional "Muhūrta" in modern minutes?',
    options: [
      '12 minutes',
      '24 minutes',
      '48 minutes',
      '90 minutes',
    ],
    correctIndex: 2,
    explanation:
        'A Muhūrta is one-thirtieth of a 24-hour day, equal to 2 ghatis or exactly 48 modern minutes.',
    region: 'Global Heritage',
    unitName: 'Muhūrta',
  ),
];
