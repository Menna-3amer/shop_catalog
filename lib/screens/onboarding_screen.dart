import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/providers/onboarding_provider.dart';
import 'package:shop_catalog/widgets/onboarding_page.dart';
import 'package:shop_catalog/widgets/page_dots.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const List<({String image, String title, String description})> _pages = [
    (
      image: 'assets/images/onboarding_1.png',
      title: 'Discover products',
      description: 'Browse a wide catalog of products across many categories.',
    ),
    (
      image: 'assets/images/onboarding_2.png',
      title: 'Find what you need',
      description: 'Search by name or filter by category to get there faster.',
    ),
    (
      image: 'assets/images/onboarding_3.png',
      title: 'Save your favorites',
      description: 'Tap the heart to keep products you love, even offline.',
    ),
  ];

  final PageController _controller = PageController();
  int _page = 0;

  bool get _isLastPage => _page == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() {
    ref.read(onboardingProvider.notifier).complete();
  }

  void _next() {
    if (_isLastPage) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: _finish, child: const Text('Skip')),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _page = index),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return OnboardingPage(
                    image: page.image,
                    title: page.title,
                    description: page.description,
                  );
                },
              ),
            ),
            PageDots(count: _pages.length, current: _page),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _next,
                  child: Text(_isLastPage ? 'Get started' : 'Next'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
