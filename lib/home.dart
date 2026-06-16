import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music/helper/texthelp.dart';
import 'package:music/music/controller/music.dart';
import 'package:music/music/play_contro.dart';
import 'package:music/pages/animater/audio_visu.dart';
import 'package:on_audio_query/on_audio_query.dart';

class musicList extends StatelessWidget {
  const musicList({super.key});

  @override
  Widget build(BuildContext context) {
    // final play_music_controller _cont = Get.find<play_music_controller>();
    final musicController _controll = Get.put(
      musicController(),
      permanent: true,
    );
    final play_music_controller _playController = Get.put(
      play_music_controller(),
    );

    RxInt Isindex = (-1).obs;

    return Scaffold( backgroundColor: Color(0xff1B1212),
      appBar: AppBar(title: Center(child: txthelp.textnormal("music list"))),
      body: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: _controll.songList.length,
        itemBuilder: (context, ind) =>
            //  Container(height: 70,color:Isindex.value==ind?Color(0xff1B1212):Color(0xff353935),)
            Stack(
              children: [
                Obx(
                  () => Container(
                    height: 70,
                    color: Isindex.value == ind
                        ? Color(0xff1B1212)
                        : Color(0xff353935),
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 8),
                      child: Container(
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: QueryArtworkWidget(
                          artworkBorder: BorderRadius.circular(4),
                          artworkFit: BoxFit.fill,
                          id: _controll.songList[ind].id,
                          type: ArtworkType.AUDIO,
                        ),
                      ),
                    ),
            
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: InkWell(
                          onTap: () {
                            Isindex.value = ind;
                            _playController.playSong(_controll.songList[Isindex.value].data, Isindex.value);
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              txthelp.olebig(_controll.songList[ind].title),
                              txthelp.oletxt2(_controll.songList[ind].artist!),
                              // txthelp.oletxt2(_controll.songList[ind].id,),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Obx(
                  () => _playController.isplaying.value&&Isindex.value==ind
                      ? Positioned( right: 5,top: 0,bottom: 0,left: 350,
                        child: IOSVisualizer( barCount: 5,
                            isPlaying: _playController.isplaying.value,
                          ),
                      )
                      : Positioned( right: 5,top: 0,bottom: 0,left: 350,
                        child: Icon(
                            Icons.play_arrow,
                            color: Colors.white.withOpacity(0.6),
                            size: 37,
                          ),
                      ),
                ),
                Positioned(
                  top: 60,
                  left: 0,
                  right: 0,
                  child: Divider(color: Colors.black),
                ),
              ],
            ),
      ),
    );
  }
}
