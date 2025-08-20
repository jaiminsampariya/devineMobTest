import 'package:dmobiletest/utils/themController.dart';
import 'package:get/get.dart';

class initialbindings extends Bindings {
  @override
  void dependencies() {
    Get.put(ThemeController(), permanent: true);
  }
}
