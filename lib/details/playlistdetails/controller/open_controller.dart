import 'package:get/get.dart';

class PlaylistDetailsController extends GetxController {

  final selectedIndex = 0.obs;

  final playlist = [
    {
      "title": "Introduction to C Language",
      "channel": "Skill Manthan",
      "duration": "15:20",
      "thumbnail": "assets/image/css1.png",
    },
    {
      "title": "Variables & Data Types",
      "channel": "Skill Manthan",
      "duration": "22:10",
      "thumbnail": "assets/image/css1.png",
    },
    {
      "title": "Operators in C",
      "channel": "Skill Manthan",
      "duration": "18:50",
      "thumbnail": "assets/image/css1.png",
    },
    {
      "title": "Conditional Statements",
      "channel": "Skill Manthan",
      "duration": "25:30",
      "thumbnail": "assets/image/css1.png",
    },
    {
      "title": "Introduction to C Language",
      "channel": "Skill Manthan",
      "duration": "15:20",
      "thumbnail": "assets/image/css1.png",
    },
    {
      "title": "Variables & Data Types",
      "channel": "Skill Manthan",
      "duration": "22:10",
      "thumbnail": "assets/image/css1.png",
    },
    {
      "title": "Operators in C",
      "channel": "Skill Manthan",
      "duration": "18:50",
      "thumbnail": "assets/image/css1.png",
    },
    {
      "title": "Conditional Statements",
      "channel": "Skill Manthan",
      "duration": "25:30",
      "thumbnail": "assets/image/css1.png",
    },
  ].obs;

  void selectVideo(int index) {
    selectedIndex.value = index;
  }
}