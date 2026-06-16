import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music/helper/texthelp.dart';
import 'package:music/music/controller/music.dart';
import 'package:music/music/play_contro.dart';

class playButton extends StatelessWidget {
  const playButton({super.key});

  @override
  Widget build(BuildContext context) {
   final play_music_controller _controll = Get.find();
final musicController _controll2 = Get.find();
    return InkWell(
      onTap: () {
        // 1️⃣ agar koi song load nahi hai
        if (_controll.source == null) {
          _controll.playSong(_controll2.songList.first.data,0);
        }
        // 2️⃣ agar song play ho raha hai
        else if (_controll.isplaying.value) {
          _controll.pause();
        }
        // 3️⃣ agar paused hai
        else {
          _controll.resume();
        }
      },

      child: Container(
        height: 82,
        width: 80,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomRight,
            colors: [
              Color.fromARGB(255, 197, 151, 139).withOpacity(0.8),
              Color.fromARGB(255, 167, 37, 5).withOpacity(0.8),
            ],
          ),
          shape: BoxShape.circle,
        ),

        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentGeometry.topLeft,
                end: AlignmentGeometry.bottomRight,
                colors: [Color(0xffeb520f), Color(0xffde4119)],
              ),

              shape: BoxShape.circle,
            ),
            child: Obx(() {
              return !_controll.isplaying.value
                  ? Icon(
                      Icons.play_arrow_outlined,
                      color: appcolor.textColor,
                      size: 45,
                    )
                  : Icon(
                      Icons.pause_circle_filled_outlined,
                      color: appcolor.textColor,
                      size: 45,
                    );
            }),
          ),
        ),
      ),
    );
  }
}
