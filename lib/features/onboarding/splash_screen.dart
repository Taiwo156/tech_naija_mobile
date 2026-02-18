import 'package:flutter/material.dart';
import 'package:tech_naija_fm/features/dashboard/dashboard_screen.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/strings/app_strings.dart';
import '../../core/storage/hive_service.dart';
import '../../core/themes/app_colours.dart';
import 'walkthrough_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final Animation<double> _logoScaleAnimation;
  late final Animation<double> _logoOpacityAnimation;
  late final Animation<Offset> _logoSlideAnimation;

  late final AnimationController _taglineController;
  late final Animation<double> _taglineOpacityAnimation;
  late final Animation<Offset> _taglineSlideAnimation;

  late final AnimationController _loadingController;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

    _logoScaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 1.0, curve: Curves.easeOutBack),
      ),
    );

    _logoOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 1.0, curve: Curves.easeIn),
      ),
    );

    _logoSlideAnimation = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 1.0, curve: Curves.easeOut),
      ),
    );

    _taglineController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));

    _taglineOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _taglineController, curve: Curves.easeIn));

    _taglineSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _taglineController, curve: Curves.easeOut));

    _loadingController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..repeat();

    _startAnimations();
  }

  void _startAnimations() async {
    await _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      await _taglineController.forward();
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        final hasSeenOnboarding = HiveService.instance.hasSeenOnboarding;
        if (hasSeenOnboarding) {
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const DashboardScreen()));
        } else {
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const WalkthroughScreen()));
        }
      }
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _taglineController.dispose();
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
            colors: [AppColours.splashGradientStart, AppColours.splashGradientMiddle, AppColours.splashGradientEnd],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FadeTransition(
                opacity: _logoOpacityAnimation,
                child: ScaleTransition(
                  scale: _logoScaleAnimation,
                  child: SlideTransition(
                    position: _logoSlideAnimation,
                    child: Image.asset(AppAssets.logo, fit: BoxFit.contain),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              FadeTransition(
                opacity: _taglineOpacityAnimation,
                child: SlideTransition(
                  position: _taglineSlideAnimation,
                  child: Text(
                    AppStrings.ui.tagline,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColours.splashTagline, letterSpacing: 0.5),
                  ),
                ),
              ),
              const SizedBox(height: 64),
              AnimatedBuilder(
                animation: _loadingController,
                builder: (context, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) {
                      final delay = index * 0.2;
                      final animationValue = (_loadingController.value + delay) % 1.0;
                      double scale = 1.0;
                      double opacity = 0.5;
                      if (animationValue < 0.5) {
                        scale = 1.0 + (0.3 * (animationValue / 0.5));
                        opacity = 0.5 + (0.5 * (animationValue / 0.5));
                      } else {
                        scale = 1.3 - (0.3 * ((animationValue - 0.5) / 0.5));
                        opacity = 1.0 - (0.5 * ((animationValue - 0.5) / 0.5));
                      }
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColours.splashAccent.withValues(alpha: opacity),
                          shape: BoxShape.circle,
                        ),
                        transform: Matrix4.diagonal3Values(scale, scale, 1.0),
                      );
                    }),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
