import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Utils/const.dart';
import 'package:pranks/Widgets/strokeText.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pranks/View/Home/View/home.dart' show HomeScreen;
import 'package:pranks/View/GetStarted/View/getStarted.dart'
    show GetStartedScreen;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _titleScale;
  late final Animation<double> _titleOpacity;
  late final Animation<double> _loaderOpacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _titleScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.7, curve: Curves.elasticOut),
    );
    _titleOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
    );
    _loaderOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    );

    _controller.forward();

    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;

      final hasSeenOnboarding =
          GetStorage().read<bool>(hasSeenOnboardingKey) ?? false;
      if (hasSeenOnboarding) {
        Get.off(() => const HomeScreen());
      } else {
        Get.off(() => const GetStartedScreen());
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: CColors.yellowGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -30,
              left: -30,
              child: Opacity(
                opacity: 0.5,
                child: Image.asset(
                  "assets/images/backgroundSplash1.png",
                  width: 160,
                ),
              ),
            ),
            Positioned(
              bottom: -20,
              right: -30,
              child: Opacity(
                opacity: 0.5,
                child: Image.asset(
                  "assets/images/backgroundSplash2.png",
                  width: 180,
                ),
              ),
            ),
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Opacity(
                        opacity: _titleOpacity.value,
                        child: ScaleTransition(
                          scale: _titleScale,
                          child: Column(
                            children: [
                              Container(
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(38),
                                  border: Border.all(
                                      color: CColors.inkColor, width: 4),
                                  boxShadow: CColors.stickerShadow(7),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(34),
                                  child: Image.asset(
                                    "assets/images/pranksounds.png",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 26),
                              const StrokeText("PRANKS", fontSize: 64),
                              const SizedBox(height: 6),
                              const Text(
                                "THE ULTIMATE SOUNDBOARD",
                                style: TextStyle(
                                  fontSize: 18,
                                  letterSpacing: 2,
                                  color: CColors.inkColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Opacity(
                        opacity: _loaderOpacity.value,
                        child: const SizedBox(
                          width: 35,
                          height: 35,
                          child: CircularProgressIndicator(
                            strokeWidth: 6,
                            strokeCap: StrokeCap.round,
                            color: CColors.inkColor,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
