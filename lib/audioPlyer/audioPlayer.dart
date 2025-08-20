import 'package:dmobiletest/audioPlyer/audioplayerController.dart';
import 'package:dmobiletest/utils/Appbar.dart';
import 'package:dmobiletest/utils/scaling.dart' show ScalingUtility;
import 'package:dmobiletest/utils/themController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:lottie/lottie.dart';

class AudioPlayerScreen extends GetView<AudioController> {
  // AudioPlayerScreen({super.key, required this.audioUrl});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final scale = ScalingUtility(context: context)..setCurrentDeviceSize();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            customAppbar(isBack: true),
            Padding(
              padding: scale.getPadding(horizontal: 10),
              child: Obx(
                () => controller.audioStatus.value.isLoading
                    ? Container(
                        height: scale.fh / 1.2,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: scale.getScaledHeight(20)),
                          Container(
                            height: scale.fh / 2.4,
                            width: scale.fw / 1.1,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage("assets/images/s1.png"),
                                fit: BoxFit.fill,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(scale.getScaledFont(10)),
                              ),
                            ),
                            child: Obx(
                              () => controller.isPlaying.value
                                  ? Lottie.asset('assets/animation/play.json')
                                  : SizedBox(),
                            ),
                          ),

                          SizedBox(height: scale.getScaledHeight(17)),
                          Text(
                            controller.title,
                            style: TextStyle(
                              fontSize: scale.getScaledFont(17),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            controller.auther,
                            style: TextStyle(
                              fontSize: scale.getScaledFont(14),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          // SizedBox(height: scale.getScaledHeight(10)),
                          Text(
                            controller.dec,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: scale.getScaledFont(10)),
                          ),
                          // Progress Bar
                          SizedBox(height: scale.getScaledHeight(20)),
                          Obx(
                            () => Padding(
                              padding: scale.getPadding(horizontal: 12),
                              child: ProgressBar(
                                progress: controller.position.value,
                                total: controller.duration.value,
                                onSeek: (dur) => controller.seek(dur),
                                baseBarColor: Colors.grey,
                                progressBarColor: Colors.deepPurple,
                                thumbColor: Colors.red,
                                barHeight: 5,
                              ),
                            ),
                          ),
                          // const SizedBox(height: 10),

                          // Speed Control
                          Obx(
                            () => TextButton(
                              onPressed: () => controller.changeSpeed(),
                              child: Text("${controller.speed.value}x"),
                            ),
                          ),

                          // SizedBox(height: scale.getScaledHeight(10)),

                          // Controls
                          Obx(
                            () => Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.replay_10, size: 30),
                                  onPressed: () => controller.seek(
                                    controller.position.value -
                                        const Duration(seconds: 10),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    controller.isPlaying.value
                                        ? Icons.pause_circle
                                        : Icons.play_circle,
                                    size: 60,
                                  ),
                                  onPressed: () => controller.playPause(),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.forward_10, size: 30),
                                  onPressed: () => controller.seek(
                                    controller.position.value +
                                        const Duration(seconds: 10),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
