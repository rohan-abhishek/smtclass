import 'package:get/get.dart';

import '../controller/open_controller.dart';


class PlaylistDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlaylistDetailsController>(
          () => PlaylistDetailsController(),
    );
  }
}