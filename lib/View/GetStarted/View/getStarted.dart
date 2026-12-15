import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/appLogo.dart';
import 'package:pranks/Widgets/chunkyButton.dart';
import 'package:pranks/Widgets/strokeText.dart';
import 'package:pranks/Widgets/tappable.dart';
import 'package:pranks/View/Overview/View/overview.dart' show OverviewScreen;

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _onboardingItems = [
    OnboardingItem(
      title: "Welcome to Pranks!",
      description:
          "The ultimate prank sound app for endless fun with your friends and family.",
      gradient: CColors.yellowGradient,
      art: OnboardingArt.logo,
    ),
    OnboardingItem(
      title: "Hilarious Sounds",
      description:
          "Choose from a variety of funny sounds including farts, burps, doorbells, and more!",
      gradient: CColors.purpleGradient,
      art: OnboardingArt.sounds,
    ),
    OnboardingItem(
      title: "Easy to Use",
      description:
          "Simply tap any sound to play and prank anyone instantly. Perfect for any occasion!",
      gradient: CColors.greenGradient,
      art: OnboardingArt.tap,
    ),
  ];

  bool get _isLastPage => _currentPage == _onboardingItems.length - 1;

  void _finish() => Get.off(() => const OverviewScreen());

  void _next() {
    if (_isLastPage) {
      _finish();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = _onboardingItems[_currentPage];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: item.gradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(top: -70, right: -50, child: _bubble(220, 0.18)),
              Positioned(top: 260, left: -60, child: _bubble(150, 0.12)),
              Positioned(top: 140, left: 40, child: _bubble(20, 0.5)),
              Positioned(top: 380, right: 44, child: _bubble(28, 0.4)),
              Column(
                children: [
                  SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 16, 0),
                      child: Row(
                        children: [
                          Text(
                            "${_currentPage + 1} / ${_onboardingItems.length}",
                            style: const TextStyle(
                              fontSize: 18,
                              letterSpacing: 1.2,
                              color: CColors.inkColor,
                            ),
                          ),
                          const Spacer(),
                          AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: _isLastPage ? 0 : 1,
                            child: IgnorePointer(
                              ignoring: _isLastPage,
                              child: _SkipChip(onTap: _finish),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) =>
                          setState(() => _currentPage = index),
                      itemCount: _onboardingItems.length,
                      itemBuilder: (context, index) =>
                          _OnboardingPage(item: _onboardingItems[index]),
                    ),
                  ),
                  _BottomSheet(
                    count: _onboardingItems.length,
                    current: _currentPage,
                    isLastPage: _isLastPage,
                    onBack: _currentPage > 0
                        ? () => _pageController.previousPage(
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeOutCubic,
                            )
                        : null,
                    onNext: _next,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bubble(double size, double opacity) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: CColors.whiteColor.withValues(alpha: opacity),
        ),
      );
}

class _OnboardingPage extends StatelessWidget {
  final OnboardingItem item;
  const _OnboardingPage({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(child: _artFor(item.art)),
          const SizedBox(height: 32),
          StrokeText(item.title.toUpperCase(), fontSize: 40),
          const SizedBox(height: 14),
          Text(
            item.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 19,
              letterSpacing: 0.8,
              height: 1.35,
              color: CColors.inkColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _artFor(OnboardingArt art) {
    switch (art) {
      case OnboardingArt.logo:
        return const AppLogo(size: 190);
      case OnboardingArt.sounds:
        return const SizedBox(
          width: 280,
          height: 230,
          child: Stack(
            children: [
              Positioned(
                left: 45,
                top: 10,
                child: _ArtDisc(image: "assets/images/burp1.png", size: 190),
              ),
              Positioned(
                left: 0,
                bottom: 0,
                child: _ArtDisc(image: "assets/images/bell11.png", size: 96),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: _ArtDisc(image: "assets/images/horn1.png", size: 88),
              ),
            ],
          ),
        );
      case OnboardingArt.tap:
        return Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: CColors.whiteColor,
            border: Border.all(color: CColors.inkColor, width: 4),
            boxShadow: CColors.stickerShadow(7),
          ),
          child: const Icon(
            Icons.touch_app_rounded,
            size: 110,
            color: CColors.inkColor,
          ),
        );
    }
  }
}

/// White circular sticker holding one of the prank illustrations.
class _ArtDisc extends StatelessWidget {
  final String image;
  final double size;
  const _ArtDisc({required this.image, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: CColors.whiteColor,
        border: Border.all(color: CColors.inkColor, width: 3),
        boxShadow: CColors.stickerShadow(5),
      ),
      child: ClipOval(
        child: Padding(
          padding: EdgeInsets.all(size * 0.06),
          child: Image.asset(image, fit: BoxFit.cover),
        ),
      ),
    );
  }
}

class _SkipChip extends StatelessWidget {
  final VoidCallback onTap;
  const _SkipChip({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Tappable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: CColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: CColors.inkColor, width: 2),
          boxShadow: CColors.stickerShadow(3),
        ),
        child: const Text(
          "SKIP",
          style: TextStyle(
            fontSize: 18,
            letterSpacing: 1.2,
            color: CColors.inkColor,
          ),
        ),
      ),
    );
  }
}

class _BottomSheet extends StatelessWidget {
  final int count;
  final int current;
  final bool isLastPage;
  final VoidCallback? onBack;
  final VoidCallback onNext;

  const _BottomSheet({
    required this.count,
    required this.current,
    required this.isLastPage,
    required this.onBack,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: CColors.creamColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
        boxShadow: [
          BoxShadow(color: CColors.inkColor, offset: Offset(0, -3)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  count,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: current == index ? 30 : 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: current == index
                          ? CColors.inkColor
                          : CColors.whiteColor,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: CColors.inkColor, width: 2),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  if (onBack != null) ...[
                    Tappable(
                      onTap: onBack,
                      child: Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: CColors.whiteColor,
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: CColors.inkColor, width: 2.5),
                          boxShadow: CColors.stickerShadow(5),
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: CColors.inkColor,
                          size: 28,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                  ],
                  Expanded(
                    child: ChunkyButton(
                      label: isLastPage ? "Let's go!" : "Next",
                      icon: Icons.arrow_forward_rounded,
                      onTap: onNext,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum OnboardingArt { logo, sounds, tap }

class OnboardingItem {
  final String title;
  final String description;
  final List<Color> gradient;
  final OnboardingArt art;

  OnboardingItem({
    required this.title,
    required this.description,
    required this.gradient,
    required this.art,
  });
}
