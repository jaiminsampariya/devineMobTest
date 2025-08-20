import 'dart:convert';

import 'package:dmobiletest/prodcastList/Modles/Models.dart';
import 'package:dmobiletest/utils/pListJson.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class prodcastListController extends GetxController {
  RxBool ab = false.obs;
  late Podcast data;

  @override
  void onInit() {
    try {
      getData();
    } catch (e) {
      print(e);
    }

    // print(data.author);
    super.onInit();
  }

  void getData() async {
    final Map<String, dynamic> decoded = jsonDecode(jsonString);
    data = Podcast.fromJson(decoded['podcast']);
  }

  String changeDateFormat(DateTime date) {
    String formattedDate = DateFormat(
      "E dd MMM yyyy h:mm a",
    ).format(date.toLocal());

    return formattedDate;
  }
}
