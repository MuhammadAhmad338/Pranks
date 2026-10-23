// ignore_for_file: file_names
import 'dart:developer';
import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioController extends GetxController {
  final AudioPlayer audioPlayer = AudioPlayer();
  RxBool isPlaying = false.obs;

  @override
  void onInit() {
    super.onInit();
    audioPlayer.onPlayerComplete.listen((event) {
      isPlaying.value = false;
    });
  }

  Future<void> playAudio(String audioPath) async {
    try {
      await audioPlayer.play(AssetSource(audioPath));
      isPlaying.value = true;
    } catch (e) {
      log('Error playing audio: ${e.toString()}');
    }
  }

  Future<void> stopAudio() async {
    try {
      await audioPlayer.stop();
      isPlaying.value = false;
    } catch (e) {
      log('Error stopping audio: ${e.toString()}');
    }
  }

  Future<void> playBeep() async {
    try {
      await audioPlayer.play(AssetSource('sounds/beep/beep.wav'));
    } catch (e) {
      log('Error playing beep: ${e.toString()}');
    }
  }

  void setLooping(bool looping) {
    audioPlayer
        .setReleaseMode(looping ? ReleaseMode.loop : ReleaseMode.release);
  }

  @override
  void onClose() {
    audioPlayer.dispose();
    super.onClose();
  }
}
