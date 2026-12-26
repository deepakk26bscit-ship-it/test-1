import 'package:flutter/material.dart';

import '../theme/measora_theme.dart';
import '../widgets/heritage_pattern.dart';
import '../widgets/responsive_layout.dart';

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.badge,
    required this.title,
    required this.description,
    required this.highlights,
    required this.icon,
    required this.color,
  });

  final String badge;
  final String title;
  final String description;
  final List<String> highlights;
  final IconData icon;
  final Color color;
}

const List<_OnboardingSlide> _slides = [
  _OnboardingSlide(
    badge: 'EXPLORE HERITAGE',
    title: 'Discover how the world once measured life',
    description:
        'Journey across South Asia, East Asia, North Africa, the Mediterranean, and historic sea lanes—all ready offline.',
    highlights: [
      '7 regional measurement lineages',
      'Browse by Length, Weight, Volume & Time',
      'Filter by region, type & historical period',
    ],
    icon: Icons.explore_outlined,
    color: MeasoraTheme.terracotta,
  ),
  _OnboardingSlide(
    badge: 'UNDERSTAND CONTEXT',
    title: 'Stories, visuals & modern comparisons',
    description:
        'Every measurement pairs plain-language history and cultural meaning with everyday examples and clear diagrams.',
    highlights: [
      'Simple modern-unit comparisons',
      'Custom vector illustrations for each type',
      'Beginner-friendly cultural glossary',
    ],
    icon: Icons.auto_stories_outlined,
    color: MeasoraTheme.peacockTeal,
  ),
  _OnboardingSlide(
    badge: 'LEARN & TRACK',
    title: 'Save favorites and test your knowledge',
    description:
        'Build a personal collection, review with quick quizzes, and watch your learning progress grow over time.',
    highlights: [
      'Bookmark, sort & manage saved discoveries',
      'Short 5-question quiz with explanations',
      'Live tracker for explored topics & scores',
    ],
    icon: Icons.insights_rounded,
    color: MeasoraTheme.antiqueBrass,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onFinish,
  });

  final VoidCallback onFinish;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage + 1 >= _slides.length) {
      widget.onFinish();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLast = _currentPage == _slides.length - 1;
    final activeSlide = _slides[_currentPage];

    return Scaffold(
      body: SafeArea(
        child: ResponsiveContentFrame(
          maxWidth: 560,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.straighten_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Measora',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: widget.onFinish,
                    child: const Text('Skip'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return _SlideView(slide: slide);
                  },
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_slides.length, (index) {
                  final active = index == _currentPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: active ? 26 : 8,
                    decoration: BoxDecoration(
                      color: active
                          ? activeSlide.color
                          : theme.colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _nextPage,
                  style: FilledButton.styleFrom(
                    backgroundColor: activeSlide.color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  icon: Icon(
                    isLast
                        ? Icons.check_rounded
                        : Icons.arrow_forward_rounded,
                    size: 18,
                  ),
                  label: Text(
                    isLast ? 'Get Started' : 'Next',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
          ),
        ),
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide});

  final _OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        Container(
          height: 196,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                slide.color,
                Color.lerp(slide.color, Colors.black, 0.25)!,
              ],
            ),
          ),
          child: HeritagePatternOverlay(
            child: Center(
              child: Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(
                  slide.icon,
                  size: 44,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          slide.badge,
          style: theme.textTheme.labelMedium?.copyWith(
            color: slide.color,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          slide.title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            height: 1.24,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          slide.description,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        ...slide.highlights.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: slide.color.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    size: 15,
                    color: slide.color,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
