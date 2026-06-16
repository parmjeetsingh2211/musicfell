import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music/helper/texthelp.dart';
import 'package:music/music/controller/music.dart';
import 'package:music/music/play_contro.dart';

class nextbutton extends StatelessWidget {
  const nextbutton({super.key});

  @override
  Widget build(BuildContext context) {

   final _cont = Get.find<play_music_controller>();
final _cont2 = Get.find<musicController>();

    return InkWell(
      onTap: () {
        print('next button tapped, current index: ${_cont.playingIndex.value}');
        _cont.playNext();
      },
      child: Container(
              height: 60,width: 60,
              decoration: BoxDecoration( gradient: LinearGradient( begin: AlignmentGeometry.topLeft,end: AlignmentGeometry.bottomRight,
                colors: [
                Color(0xff41464b),
                Color(0xff1a1c1f)
              ]),
                shape: BoxShape.circle),
            
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Container(decoration: BoxDecoration(
                    color: Color(0xff0e1213),
                    shape: BoxShape.circle),
                    child: Icon(Icons.skip_next,color: appcolor.textColor,),
                  ),
                ),
            ),
    );
  }
}