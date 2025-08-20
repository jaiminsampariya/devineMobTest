import 'package:dmobiletest/audioPlyer/audioplayerController.dart';
import 'package:get/get.dart';

class audioPlayerBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AudioController());
  }
}
