import 'package:dmobiletest/prodcastList/procastListController.dart';
import 'package:get/get.dart';

class prodcastBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => prodcastListController());
  }
}
