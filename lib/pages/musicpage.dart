import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music/compo/buttonshead.dart';
import 'package:music/compo/slindercompo.dart';
import 'package:music/compo/songIcons.dart';
import 'package:music/helper/texthelp.dart';
import 'package:music/home.dart';
import 'package:music/music/controller/music.dart';
import 'package:music/music/play_contro.dart';
import 'package:music/pages/animater/aniContainer.dart';
import 'package:music/pages/animater/audio_visu.dart';
import 'package:music/pages/widget/neo.dart';
import 'package:music/pages/widget/orang2.dart';

import 'package:music/pages/widget/orangebutton.dart';

class Musicpage extends StatelessWidget {
  const Musicpage({super.key});

  @override
  Widget build(BuildContext context) {
    final musicController _controll = Get.put(
      musicController(),
      permanent: true,
    );

    final play_music_controller _playController = Get.put(
      play_music_controller(),
      permanent: true,
    );

    RxInt Isindex = (-1).obs;

    return Scaffold(
      backgroundColor: appcolor.primary,
      appBar: AppBar(
        backgroundColor: appcolor.primary,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            NeoBackButton(
              child: Icon(Icons.favorite_border_outlined,size: 30, color: appcolor.textColor),
            ),
            txthelp.textbig("The monster"),
            InkWell( onTap: () => Get.to( transition: Transition.leftToRight,
              musicList()),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: NeoBackButton(
                  child: Icon(Icons.more_vert_outlined, color: appcolor.textColor),
                ),
              ),
            ),
          ],
        ),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Stack(
            children: [
              Column(
                children: [
                  SizedBox(height: 40),
          
                  Obx(
                    () => Songicons(
                      child: IOSVisualizer(
                        isPlaying: _playController.isplaying.value,
                      ),
                    ),
                  ),
          
                  Slindercompo(),
                  Buttonshead(),
                ],
              ),
          
              DraggableScrollableSheet(
                initialChildSize: 0.4,
                minChildSize: 0.2,
                maxChildSize: 0.6,
                expand: true,
                builder: (context, scrollController) {
                  return ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                    child: Container(
                      color: Color(0xff202429),
                      child: Column(
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 10),
                            height: 5,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 66, 72, 79),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
          
                          SizedBox(height: 20),
          
                          Expanded(
                            child: Obx(
                              () => ListView.builder(
                                controller: scrollController,
                                itemCount: _controll.songList.length,
                                itemBuilder: (_, i) => ListTile(
                                  title: 
                                    
          
                                    Container(
                                      //alignment: Alignment.bottomLeft,
                                      width: double.maxFinite,
                                    
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                txthelp.textnormal(
                                                  _controll.songList[i].title,
                                                ),
                                    
                                                txthelp.artistname(
                                                  _controll.songList[i].artist!,
                                                ),
                                              ],
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Isindex.value = i;
                                              // print('song tile tapped: i=$i, '
                                              //     'current=${_playController.playingIndex.value}');
                                              _playController.playSong(
                                                _controll.songList[i].data,
                                                i,
                                              );
                                              
                                            },
                                    
                                            // different song tapped
                                            child: Obx(() {
                                              if (_playController
                                                      .playingIndex
                                                      .value ==
                                                  i) {
                                                return _playController
                                                        .isplaying
                                                        .value
                                                    ? Orangebutton() // playing
                                                    : Orang2(
                                                        fun: () => _playController
                                                            .resume(),
                                                      ); // paused
                                              }
                                    
                                              // show plain play icon for unselected songs
                                              return Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: appcolor.dark, // adjust as needed
                                                ),
                                                child: Center(
                                                  child: Icon(
                                                    Icons.play_arrow,
                                                    color: appcolor.textColor,
                                                  ),
                                                ),
                                              );
                                            }),
                                            // playing state
                                          ),
                                        ],
                                      ),
                                    )
                                  ,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
