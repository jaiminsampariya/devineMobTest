import 'package:dmobiletest/audioPlyer/audiiPlayerBinding.dart';
import 'package:dmobiletest/audioPlyer/audioPlayer.dart';
import 'package:dmobiletest/prodcastList/prodcastListBinding.dart';
import 'package:dmobiletest/prodcastList/prodcastListScreen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppRoutes {
  static const String prodcastList = '/prodcastList';
  static const String audioPlayer = '/audioPlayer';

  static List<GetPage> pages = [
    GetPage(
      name: prodcastList,
      page: () => PeodcastListScreen(),
      binding: prodcastBindings(),
    ),
    GetPage(
      name: audioPlayer,
      page: () => AudioPlayerScreen(),
      binding: audioPlayerBindings(),
    ),
  ];
}
