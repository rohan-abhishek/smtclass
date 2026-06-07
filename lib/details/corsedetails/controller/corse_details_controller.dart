import 'package:get/get.dart';

class CourseDetailsController extends GetxController {

  final courseTitle =
      "Flutter App Development Master Course".obs;

  final mentorName = "Skill Manthan".obs;

  final courseImage =
      "assets/image/flutter.png".obs;

  final rating = "4.9".obs;

  final students = "12,500+".obs;

  final totalVideos = "48".obs;

  final totalHours = "32 Hours".obs;

  final price = "FREE".obs;

  final description =
      "Learn Flutter from Beginner to Advanced and build beautiful Android, iOS, Web and Desktop Applications with real-world projects."
          .obs;

  final modules = [
    {
      "title": "Introduction to Flutter",
      "videos": "5 Videos",
      "duration": "45 Min",
      "icon": "🚀",
    },
    {
      "title": "Widgets Deep Dive",
      "videos": "8 Videos",
      "duration": "2 Hours",
      "icon": "🎨",
    },
    {
      "title": "State Management",
      "videos": "10 Videos",
      "duration": "3 Hours",
      "icon": "⚡",
    },
    {
      "title": "API Integration",
      "videos": "8 Videos",
      "duration": "2 Hours",
      "icon": "🌐",
    },
    {
      "title": "Firebase",
      "videos": "7 Videos",
      "duration": "2.5 Hours",
      "icon": "🔥",
    },
    {
      "title": "Projects",
      "videos": "10 Videos",
      "duration": "5 Hours",
      "icon": "💼",
    },
  ].obs;
}