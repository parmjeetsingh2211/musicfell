import 'dart:async';
//import 'dart:ffi';
//import 'dart:io';
//import 'dart:typed_data';

//import 'package:flutter/services.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:get/get.dart';
import 'package:music/music/controller/music.dart';

class play_music_controller extends GetxController {
  final _cont2 = Get.find<musicController>();

  RxDouble currentSeconds = 0.0.obs;
  RxDouble totalSeconds = 0.0.obs;
  Timer? _timer;
  Rx<String> currenttime = "0".obs;
  Rx<String> totalttime = "0".obs;
  RxInt playingIndex = (-1).obs;

  final audioPlayer = SoLoud.instance;
  RxBool isPause = false.obs;

  SoundHandle? soundContrl; // with instence provide current song playable
  //                         conrtoll like play, stop , seek

  RxBool isplaying = false.obs; //

  AudioSource? source; // current song playing data

  @override
  void onInit() {
    super.onInit();
    initAudio();
  }

  Future<void> initAudio() async {
    await audioPlayer.init();
    print("star engine");
    // ⭐ start the engine first
  }

  Future<void> playSong(String path, int index) async {

   

      // If a new track is requested, stop any existing one and play it.
      if (playingIndex.value != index) {
        if (soundContrl != null) {
          audioPlayer.stop(soundContrl!);
        }
         
        final source = await audioPlayer.loadFile(path);

        soundContrl = await audioPlayer.play(source);

        print(source);
        //  soundContrl = await audioPlayer.play(source);

        playingIndex.value = index; // ⭐⭐⭐ important
        isplaying.value = true;
        // this.source = source;
        //  print('playSong → new index $index path: $path');
        updatePosition();
        return;
      }

      // SAME SONG: toggle playback
      if (isplaying.value) {
        pause();
      } else {
        resume();
      }
    }
  

  void pause() {
    if (source != null) {
      isplaying.value = false;
      stopTimer();
      audioPlayer.setPause(soundContrl!, true);

      isPause.value = true;
    }
  }

  void resume() {
    if (source != null) {
      isplaying.value = true;
      audioPlayer.setPause(soundContrl!, false);
      updatePosition();
    }
  }

  void stop() {
    if (source != null) {
      isplaying.value = false;

      audioPlayer.stop(soundContrl!);
      stopTimer();
    }
  }

  void updatePosition() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final pos = audioPlayer.getPosition(soundContrl!);
      final total = audioPlayer.getLength(source!);

      currenttime.value = formatDuration(pos);
      currentSeconds.value = pos.inSeconds.toDouble();

      totalSeconds.value = total.inSeconds.toDouble();
      totalttime.value = formatDuration(total);

      //   if (
      //     currentSeconds.value >= totalSeconds.value - 1) {

      //   stopTimer();
      //   playNext(_cont2.songList);
      // }
    });
  }

  String formatDuration(Duration d) {
    final minutes = d.inMinutes;
    final seconds = d.inSeconds % 60;

    return "${minutes.toString().padLeft(2, '0')}:"
        "${seconds.toString().padLeft(2, '0')}";
  }

  void stopTimer() {
    _timer?.cancel();
  }

  void seek(double value) {
    audioPlayer.seek(soundContrl!, Duration(seconds: value.toInt()));
  }

  void playNext() {
    final songs = _cont2.songList;
    if (songs.isEmpty) return;

    final current = playingIndex.value;
    int nextIndex = (current + 1) % songs.length;

    print('>> playNext (current: $current → next: $nextIndex)');
    playSong(songs[nextIndex].data, nextIndex);
  }

  void playPrevious() {
    final songs = _cont2.songList;
    if (songs.isEmpty) return;

    final current = playingIndex.value;
    int prevIndex;
    if (current <= 0) {
      prevIndex = songs.length - 1;
    } else {
      prevIndex = current - 1;
    }

    print('<< playPrevious (current: $current → prev: $prevIndex)');
    playSong(songs[prevIndex].data, prevIndex);
  }
}
