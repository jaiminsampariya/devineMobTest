import 'package:dmobiletest/utils/themController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class customAppbar extends StatelessWidget {
  final bool isBack;

  const customAppbar({super.key, required this.isBack});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Row(
      children: [
        if (isBack)
          IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(Icons.arrow_back),
          ),
        Spacer(),
        Obx(
          () => IconButton(
            onPressed: () {
              themeController.toggleTheme();
            },
            icon: Icon(
              themeController.isDark.value ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ),
      ],
    );
  }
}
