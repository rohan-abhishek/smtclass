
import 'dart:async';
import 'package:get/get.dart';

class LiveController extends GetxController {

  final classTitle = "Flutter Advanced UI".obs;
  final mentorName = "By SMT Classes".obs;
  final thumbnail =
      "assets/image/liveclass.png"
          .obs;

  /// Live class start time
  final liveTime = DateTime.now().add( Duration(hours: 1, minutes: 25));

  final remainingTime = "".obs;

  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    updateTimer();

    timer = Timer.periodic( Duration(seconds: 1), (_) {
      updateTimer();
    });
  }

  void updateTimer() {
    final difference = liveTime.difference(DateTime.now());

    if (difference.isNegative) {
      remainingTime.value = "LIVE NOW";
      timer?.cancel();
      return;
    }

    final hours = difference.inHours;
    final minutes = difference.inMinutes % 60;
    final seconds = difference.inSeconds % 60;

    remainingTime.value =
    "${hours.toString().padLeft(2, '0')} : "
        "${minutes.toString().padLeft(2, '0')} : "
        "${seconds.toString().padLeft(2, '0')}";
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}