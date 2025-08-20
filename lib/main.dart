import 'package:dmobiletest/audioPlyer/audioPlayer.dart';
import 'package:dmobiletest/utils/AppColors.dart';
import 'package:dmobiletest/utils/appRoutes.dart';
import 'package:dmobiletest/utils/initialBindings.dart';
import 'package:dmobiletest/utils/themController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  var controller = Get.put(ThemeController(), permanent: true);
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GetMaterialApp(
        initialRoute: AppRoutes.prodcastList,

        // home: AudioPlayerScreen(),
        getPages: AppRoutes.pages,

        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.light,
          primarySwatch: Colors.deepPurple,
          scaffoldBackgroundColor: Colors.white,
          textTheme: const TextTheme(
            bodyMedium: TextStyle(color: Colors.black),
          ),
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: Appcolors.darkBg,
          primarySwatch: Colors.deepPurple,
          textTheme: const TextTheme(
            bodyMedium: TextStyle(color: Colors.white),
          ),
        ),
        themeMode: controller.theme,
      ),
    );
  }
}
