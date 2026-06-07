

import 'package:get/get.dart';
import '../controller/live_controller.dart';

class LiveBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LiveController());
  }
}