import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:music/helper/texthelp.dart';
import 'package:music/music/play_contro.dart';

class Slindercompo extends StatelessWidget {
  const Slindercompo({super.key});

  @override
  Widget build(BuildContext context) {

    play_music_controller _controll=Get.put(play_music_controller());
     RxDouble onChanged = 0.4.obs;
    
    return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Obx(()=>txthelp.textnormal(_controll.currenttime.value)),
      
              Obx(
                () => Slider(
                  activeColor: appcolor.second,
                  inactiveColor: Color(0xff201716),
                  thumbColor: Color(0),
      
                  value: _controll.currentSeconds.value,
                  max: _controll.totalSeconds.value == 0
                     ? 1
                    : _controll.totalSeconds.value,
                  onChanged: (value) {
                    _controll.currentSeconds.value = value;
                     
                    print(_controll.currentSeconds.value);
                  },
                 // onChangeEnd: (value) => _controll.seek(value),

                 
                ),
              ),
      
             Obx(()=>txthelp.textnormal(_controll.totalttime.value)),
            ],
          );
  }
}