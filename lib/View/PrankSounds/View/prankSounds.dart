import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/tappable.dart';
import 'package:pranks/Widgets/prankContainer.dart';
import 'package:pranks/Widgets/stickerButton.dart';
import 'package:pranks/Widgets/strokeText.dart';
import 'package:pranks/Controller/audioController.dart';
import 'package:pranks/Controller/flashController.dart';
import 'package:pranks/Controller/switchController.dart';
import 'package:pranks/View/Settings/View/Settings.dart';

class PrankScreenView extends StatefulWidget {
  final List<String> audios;
  final String label;
  final String audio;
  final List<String> images;
  final int initialIndex;

  const PrankScreenView({
    super.key,
    required this.label,
    required this.audio,
    required this.images,
    required this.audios,
    required this.initialIndex,
  });

  @override
  State<PrankScreenView> createState() => _PrankScreenViewState();
}

class _PrankScreenViewState extends State<PrankScreenView>
    with SingleTickerProviderStateMixin {
  final double listViewHeight = 112.0;
  int? selectedIndex;
  late String currentImage;
  bool isLooping = false;

  final audioController = Get.find<AudioController>();
  final flashlightController = Get.find<FlashlightController>();
  final switchViewController = Get.find<SwitchViewModel>();

  final List<List<Color>> gradientColors = [
    CColors.yellowGradient,
    CColors.purpleGradient,
    CColors.greenGradient,
    CColors.pinkGradient,
    CColors.orangeGradient,
    CColors.blueGradient,
    CColors.redGradient,
  ];

  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  );

  List<Color> get currentGradient =>
      gradientColors[(selectedIndex ?? 0) % gradientColors.length];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
    currentImage = widget.images[widget.initialIndex];
    audioController.setLooping(false);
  }

  void playSelectedAudio() {
    _pulse.forward(from: 0);
    HapticFeedback.lightImpact();
    String audioToPlay =
        selectedIndex != null ? widget.audios[selectedIndex!] : widget.audio;

    audioController.stopAudio();
    audioController.setLooping(isLooping);
    audioController.playAudio(audioToPlay);

    if (!isLooping) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (!isLooping && mounted) {
          audioController.stopAudio();
        }
      });
    }

    if (flashlightController.isSwitchEnabled.value) {
      flashlightController.startTorchFlicker();
      if (!isLooping) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            flashlightController.stopTorchFlicker();
          }
        });
      }
    }

    if (switchViewController.vibrateSoundSwitch.value) {
      switchViewController.enableVibration(true);
    }
  }

  void _onHoldStart() {
    _pulse.repeat();
    String audioToPlay =
        selectedIndex != null ? widget.audios[selectedIndex!] : widget.audio;

    audioController.setLooping(isLooping);
    audioController.playAudio(audioToPlay);

    if (flashlightController.isSwitchEnabled.value) {
      flashlightController.startTorchFlicker();
    }
    if (switchViewController.vibrateSoundSwitch.value) {
      switchViewController.enableVibration(true);
    }
  }

  void _onHoldEnd() {
    _pulse.forward();
    if (!isLooping) {
      audioController.stopAudio();
      flashlightController.stopTorchFlicker();
      if (switchViewController.vibrateSoundSwitch.value) {
        switchViewController.enableVibration(true);
      }
    }
  }

  void _toggleLoop() {
    setState(() {
      isLooping = !isLooping;
      if (!isLooping) {
        audioController.stopAudio();
        flashlightController.stopTorchFlicker();
      }
      audioController.setLooping(isLooping);
    });
  }

  void _goBack() {
    audioController.stopAudio();
    if (Navigator.canPop(context)) {
      Navigator.of(context).pop();
    } else {
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final discSize = (size.width * 0.66).clamp(200.0, 300.0);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOut,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(40),
                  ),
                  gradient: LinearGradient(
                    colors: currentGradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: CColors.stickerShadow(5),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(40),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                          top: -60, right: -40, child: _bubble(200, 0.18)),
                      Positioned(
                          bottom: 40, left: -50, child: _bubble(140, 0.14)),
                      Positioned(top: 140, left: 30, child: _bubble(18, 0.5)),
                      Positioned(
                          bottom: 120, right: 36, child: _bubble(26, 0.4)),
                      SafeArea(
                        bottom: false,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                              child: Row(
                                children: [
                                  StickerButton(
                                    icon: Icons.arrow_back_rounded,
                                    tooltip: 'Back',
                                    onTap: _goBack,
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8),
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: StrokeText(
                                          widget.label.toUpperCase(),
                                          fontSize: 32,
                                        ),
                                      ),
                                    ),
                                  ),
                                  StickerButton(
                                    icon: Icons.settings_rounded,
                                    tooltip: 'Settings',
                                    onTap: () =>
                                        Get.to(() => const SettingsScreen()),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: Tappable(
                                  pressedScale: 0.88,
                                  onTap: playSelectedAudio,
                                  onLongPress: _onHoldStart,
                                  onLongPressUp: _onHoldEnd,
                                  child: SizedBox(
                                    width: discSize * 1.35,
                                    height: discSize * 1.35,
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        _PulseRing(
                                            animation: _pulse, size: discSize),
                                        Container(
                                          width: discSize,
                                          height: discSize,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: CColors.whiteColor,
                                            border: Border.all(
                                                color: CColors.inkColor,
                                                width: 4),
                                            boxShadow: CColors.stickerShadow(7),
                                          ),
                                          child: ClipOval(
                                            child: Padding(
                                              padding: EdgeInsets.all(
                                                  discSize * 0.08),
                                              child: AnimatedSwitcher(
                                                  duration: const Duration(
                                                      milliseconds: 250),
                                                  transitionBuilder:
                                                      (child, anim) =>
                                                          ScaleTransition(
                                                            scale: CurvedAnimation(
                                                                parent: anim,
                                                                curve: Curves
                                                                    .easeOutBack),
                                                            child: child,
                                                          ),
                                                  child: SizedBox.expand(
                                                    key: ValueKey(currentImage),
                                                    child: Image.asset(
                                                      currentImage,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  )),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const Text(
                              "TAP TO PRANK  •  HOLD TO KEEP GOING",
                              style: TextStyle(
                                fontSize: 16,
                                letterSpacing: 1.2,
                                color: CColors.inkColor,
                              ),
                            ),
                            const SizedBox(height: 14),
                            _LoopToggle(value: isLooping, onTap: _toggleLoop),
                            const SizedBox(height: 28),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(22, 20, 22, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "MORE SOUNDS",
                  style: TextStyle(
                    fontSize: 20,
                    letterSpacing: 1.2,
                    color: CColors.inkColor,
                  ),
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: SizedBox(
                height: listViewHeight,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.audios.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final colors =
                        gradientColors[index % gradientColors.length];
                    final image = widget.images[index];
                    return PrankContainerWidget(
                      label: "${index + 1}",
                      isSelected: selectedIndex == index,
                      colors: colors,
                      image: image,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                          currentImage = widget.images[index];
                        });
                        audioController.stopAudio();
                        flashlightController.stopTorchFlicker();
                      },
                    );
                  },
                ),
              ),
            ),
          ],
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

  @override
  void dispose() {
    _pulse.dispose();
    audioController.stopAudio();
    flashlightController.stopTorchFlicker();
    super.dispose();
  }
}

/// Expanding ring that radiates from the prank disc each time it plays.
class _PulseRing extends StatelessWidget {
  final Animation<double> animation;
  final double size;
  const _PulseRing({required this.animation, required this.size});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = Curves.easeOut.transform(animation.value);
        if (animation.value == 0 || animation.value == 1) {
          return const SizedBox.shrink();
        }
        return Container(
          width: size * (1 + 0.32 * t),
          height: size * (1 + 0.32 * t),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: CColors.whiteColor.withValues(alpha: 1 - t),
              width: 6 * (1 - t) + 1,
            ),
          ),
        );
      },
    );
  }
}

/// Pill-shaped LOOP on/off switch.
class _LoopToggle extends StatelessWidget {
  final bool value;
  final VoidCallback onTap;
  const _LoopToggle({required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final fg = value ? const Color(0xFFFFC83D) : CColors.inkColor;
    return Semantics(
      toggled: value,
      label: 'Loop',
      child: Tappable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: value ? CColors.inkColor : CColors.whiteColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: CColors.inkColor, width: 2.5),
            boxShadow: CColors.stickerShadow(value ? 2 : 4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.repeat_rounded, color: fg, size: 22),
              const SizedBox(width: 8),
              Text(
                value ? "LOOP ON" : "LOOP OFF",
                style: TextStyle(fontSize: 20, letterSpacing: 1.2, color: fg),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
