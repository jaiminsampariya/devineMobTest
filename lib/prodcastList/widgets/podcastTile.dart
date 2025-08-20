import 'package:dmobiletest/utils/AppColors.dart';
import 'package:dmobiletest/utils/scaling.dart';
import 'package:dmobiletest/utils/themController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class prodTiles extends StatelessWidget {
  ScalingUtility scale;
  String title;
  String date;
  String description;

  prodTiles({
    super.key,
    required this.scale,
    required this.date,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Obx(
      () => Container(
        margin: scale.getMargin(bottom: 10),

        padding: scale.getPadding(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: themeController.isDark.value
              ? Appcolors.darkTile
              : Appcolors.whitw,
          borderRadius: BorderRadius.all(
            Radius.circular(scale.getScaledFont(6)),
          ),
          border: Border.all(
            color: themeController.isDark.value
                ? Colors.transparent
                : Appcolors.lightGrey,
          ),
          boxShadow: [
            // Bottom shadow (gives depth)
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              offset: const Offset(6, 6),
              blurRadius: 12,
            ),
            // Top highlight (gives lifted effect)
            // const BoxShadow(
            //   color: Colors.white,
            //   offset: Offset(-4, -4),
            //   blurRadius: 8,
            // ),
          ],
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,

                  style: TextStyle(
                    fontSize: scale.getScaledFont(13),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(date, style: TextStyle(fontSize: scale.getScaledFont(10))),
                Container(
                  constraints: BoxConstraints(maxWidth: scale.fullWidth / 1.3),
                  child: Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: scale.getScaledFont(10),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            Container(
              decoration: BoxDecoration(
                color: themeController.isDark.value
                    ? Appcolors.whitw.withOpacity(.4)
                    : Appcolors.lightGrey,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.play_arrow, size: scale.getScaledFont(30)),
            ),
          ],
        ),
      ),
    );
  }
}
