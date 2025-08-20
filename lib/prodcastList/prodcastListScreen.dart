import 'package:dmobiletest/prodcastList/procastListController.dart';
import 'package:dmobiletest/prodcastList/widgets/podcastTile.dart';
import 'package:dmobiletest/utils/Appbar.dart';
import 'package:dmobiletest/utils/appRoutes.dart';
import 'package:dmobiletest/utils/scaling.dart';
import 'package:dmobiletest/utils/themController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class PeodcastListScreen extends GetView<prodcastListController> {
  const PeodcastListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final scale = ScalingUtility(context: context)..setCurrentDeviceSize();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            customAppbar(isBack: false),
            Expanded(
              child: Padding(
                padding: scale.getPadding(horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        height: scale.getScaledHeight(150),
                        width: scale.getScaledWidth(150),
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage("assets/images/s1.png"),
                            fit: BoxFit.fill,
                          ),
                          borderRadius: BorderRadius.all(
                            Radius.circular(scale.getScaledFont(10)),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: scale.getScaledHeight(20)),

                    Text(
                      controller.data.title,
                      style: TextStyle(
                        fontSize: scale.getScaledFont(20),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: scale.getScaledHeight(6)),
                    Text(
                      controller.data.author,
                      style: TextStyle(fontSize: scale.getScaledFont(16)),
                    ),

                    SizedBox(height: scale.getScaledHeight(6)),
                    Text(
                      controller.data.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: scale.getScaledFont(12)),
                    ),
                    SizedBox(height: scale.getScaledHeight(6)),
                    Text(
                      controller.changeDateFormat(
                        controller.data.publishedDate,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: scale.getScaledFont(11)),
                    ),
                    SizedBox(height: scale.getScaledHeight(19)),
                    Text(
                      "Available Episods",

                      style: TextStyle(
                        fontSize: scale.getScaledFont(16),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: scale.getScaledHeight(10)),
                    Expanded(
                      child: ListView.builder(
                        itemCount: controller.data.episodes.length,
                        itemBuilder: (context, i) {
                          return InkWell(
                            onTap: () {
                              // print(controller.data.episodes[i].audioUrl);
                              Get.toNamed(
                                AppRoutes.audioPlayer,
                                arguments: {
                                  "aurl": controller.data.episodes[i].audioUrl,
                                  "auther": controller.data.author,
                                  "title": controller.data.title,
                                  "dec":
                                      controller.data.episodes[i].description,
                                },
                              );
                            },
                            child: prodTiles(
                              scale: scale,
                              date: controller.changeDateFormat(
                                controller.data.episodes[i].date,
                              ),
                              title: controller.data.episodes[i].title,
                              description:
                                  controller.data.episodes[i].description,
                            ),
                          );
                        },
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
