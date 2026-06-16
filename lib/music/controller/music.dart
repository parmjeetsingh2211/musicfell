import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';

class musicController extends GetxController {
  final audioqury = OnAudioQuery();
  RxList<SongModel> songList = <SongModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    requestMusicPermission();
    // getlocalsong();
  }

  Future<void> requestMusicPermission() async {
  try {
    if (!Platform.isAndroid) return;

    final androidInfo = await DeviceInfoPlugin().androidInfo;
    final sdk = androidInfo.version.sdkInt;

    PermissionStatus status;

    if (sdk >= 33) {
      // Android 13+
      status = await Permission.audio.request();
    } else {
      // Android 12 and below (including Android 10)
      status = await Permission.storage.request();
    }

    if (status.isGranted) {
      print("✅ Permission Granted");
      getlocalsong();
    } else if (status.isPermanentlyDenied) {
      print("❗ Permanently Denied → open settings");
      openAppSettings();
    } else {
      print("❌ Permission Denied");
    }
  } catch (e) {
    print("Error: $e");
  }
}

  // getlocal song by this function
  void getlocalsong() async {

    try {
      songList.value = await audioqury.querySongs(
      ignoreCase: true,
      orderType: OrderType.ASC_OR_SMALLER,
      sortType: null,
      uriType: UriType.EXTERNAL,
    );
       
    } catch (e) {
      print("Error requesting permission: $e");
      return;
    }
    

   

    // print("helo songs");
  }
}
