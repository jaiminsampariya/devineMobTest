import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

class AudioController extends GetxController {
  final player = AudioPlayer();
  var position = Duration.zero.obs;
  var duration = Duration.zero.obs;
  var isPlaying = false.obs;
  var speed = 1.0.obs;
  String aurl = "";
  // "https://commondatastorage.googleapis.com/codeskulptor-demos/DDR_assets/Kangaroo_MusiQue_-_The_Neverwritten_Role_Playing_Game.mp3";
  String auther = "";
  String title = "";
  String dec = "";
  Rx<RxStatus> audioStatus = RxStatus.loading().obs;

  @override
  void onInit() {
    super.onInit();

    aurl = Get.arguments["aurl"];
    auther = Get.arguments["auther"];
    title = Get.arguments["title"];
    dec = Get.arguments["dec"];

    setUrl(aurl);

    player.positionStream.listen((pos) => position.value = pos);
    player.durationStream.listen((dur) {
      if (dur != null) duration.value = dur;
    });
    player.playerStateStream.listen((state) {
      isPlaying.value = state.playing;
    });
  }

  Future<void> setUrl(String url) async {
    audioStatus.value = RxStatus.loading();
    try {
      await player.setUrl(url);
      audioStatus.value = RxStatus.success();
    } catch (e) {
      print(e);
      audioStatus.value = RxStatus.error();
    }
  }

  void playPause() {
    isPlaying.value ? player.pause() : player.play();
  }

  void seek(Duration position) => player.seek(position);

  void changeSpeed() {
    if (speed.value == 1.0) {
      speed.value = 1.25;
    } else if (speed.value == 1.25) {
      speed.value = 1.5;
    } else {
      speed.value = 1.0;
    }
    player.setSpeed(speed.value);
  }

  @override
  void onClose() {
    player.dispose();
    super.onClose();
  }
}
