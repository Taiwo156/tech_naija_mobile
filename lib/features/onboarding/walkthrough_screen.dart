import 'package:flutter/material.dart';
import '../../core/constants/strings/app_strings.dart';
import '../../core/themes/app_colours.dart';
import '../../core/storage/hive_service.dart';
import '../dashboard/dashboard_screen.dart';

class WalkthroughScreen extends StatefulWidget {
  const WalkthroughScreen({super.key});

  @override
  State<WalkthroughScreen> createState() => _WalkthroughScreenState();
}

class _WalkthroughScreenState extends State<WalkthroughScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_WalkthroughSlide> _slides = [
    _WalkthroughSlide(
      icon: Icons.mic,
      title: AppStrings.ui.walkthroughTitle1,
      description: AppStrings.ui.walkthroughDesc1,
      color: AppColours.walkthroughGreen,
      gradientStart: AppColours.walkthroughGreenGradientStart,
    ),
    _WalkthroughSlide(
      icon: Icons.video_library,
      title: AppStrings.ui.walkthroughTitle2,
      description: AppStrings.ui.walkthroughDesc2,
      color: AppColours.walkthroughRed,
      gradientStart: AppColours.walkthroughRedGradientStart,
    ),
    _WalkthroughSlide(
      icon: Icons.calendar_month,
      title: AppStrings.ui.walkthroughTitle3,
      description: AppStrings.ui.walkthroughDesc3,
      color: AppColours.walkthroughBlue,
      gradientStart: AppColours.walkthroughBlueGradientStart,
    ),
    _WalkthroughSlide(
      icon: Icons.people,
      title: AppStrings.ui.walkthroughTitle4,
      description: AppStrings.ui.walkthroughDesc4,
      color: AppColours.walkthroughPurple,
      gradientStart: AppColours.walkthroughPurpleGradientStart,
    ),
  ];

  void _onNext() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      _onComplete();
    }
  }

  void _onSkip() {
    _onComplete();
  }

  void _onComplete() async {
    await HiveService.instance.setOnboardingSeen();
    if (mounted) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const DashboardScreen()));
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PopScope(
        canPop: false,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 700),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_slides[_currentPage].gradientStart, AppColours.walkthroughGradientMiddle, AppColours.walkthroughGradientEnd],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: TextButton(
                      onPressed: _onSkip,
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    itemCount: _slides.length,
                    itemBuilder: (context, index) {
                      final slide = _slides[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [slide.color, slide.color.withValues(alpha: 0.8)],
                                ),
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [BoxShadow(color: slide.color.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))],
                              ),
                              child: Icon(slide.icon, size: 60, color: Colors.white),
                            ),
                            const SizedBox(height: 48),
                            Text(
                              slide.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, height: 1.2),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              slide.description,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 18, color: Colors.white70, height: 1.5),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_slides.length, (index) {
                          final isActive = index == _currentPage;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: isActive ? 32 : 8,
                            decoration: BoxDecoration(color: isActive ? _slides[_currentPage].color : Colors.white24, borderRadius: BorderRadius.circular(4)),
                          );
                        }),
                      ),
                      const SizedBox(height: 32),

                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _onNext,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [_slides[_currentPage].color, _slides[_currentPage].color.withValues(alpha: 0.8)]),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Container(
                              alignment: Alignment.center,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _currentPage == _slides.length - 1 ? 'Get Started' : 'Next',
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.arrow_forward, color: Colors.white),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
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

class _WalkthroughSlide {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final Color gradientStart;

  const _WalkthroughSlide({required this.icon, required this.title, required this.description, required this.color, required this.gradientStart});
}
