import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {

  // Search
  RxString searchText = ''.obs;

  // Banner Images
  RxList<String> banners = [
    "assets/image/image1.png",
    "assets/image/image2.png",
    "assets/image/image3.png",
  ].obs;

  // Trending Courses
  // RxList<Map<String, dynamic>> trendingCourses = [
  //   {
  //     "title": "Flutter",
  //     "icon": Icons.flutter_dash,
  //     "color": Colors.blue,
  //   },
  //   {
  //     "title": "React",
  //     "icon": Icons.code,
  //     "color": Colors.cyan,
  //   },
  //   {
  //     "title": "Python",
  //     "icon": Icons.computer,
  //     "color": Colors.orange,
  //   },
  //   {
  //     "title": "Java",
  //     "icon": Icons.coffee,
  //     "color": Colors.red,
  //   },
  //   {
  //     "title": "AI",
  //     "icon": Icons.smart_toy,
  //     "color": Colors.green,
  //   },
  // ].obs;

  // Offers
  RxList<String> offers = [
    "🔥 New Offer 80% OFF",
    "🚀 Free Flutter Course",
    "🎁 Buy 1 Get 1 Free",
    "💻 Live Classes Started",
    "📚 Interview Preparation Batch",
  ].obs;
  RxList<Map<String, dynamic>> trainingPrograms = [

    {

      "title": "Vocational Training",

      "description":
      "Designed for Polytechnic/Diploma students to explore the IT industry and start an engineering career.",

      "icon": Icons.laptop_mac,

      "color": Colors.blue,
    },

    {

      "title": "Summer Training",

      "description":
      "Intensive summer sessions for engineering students to master full-stack and modern tech stacks.",

      "icon": Icons.settings,

      "color": Colors.orange,
    },

    {

      "title": "Winter Training",

      "description":
      "Short-term winter programs focusing on specialized skills and real-world project development.",

      "icon": Icons.ac_unit,

      "color": Colors.green,
    },

    {

      "title": "AI Mastery",

      "description":
      "Learn Artificial Intelligence, Machine Learning and modern automation with live projects.",

      "icon": Icons.smart_toy,

      "color": Colors.purple,
    },

  ].obs;
  RxList<Map<String, dynamic>> growthStats = [

    {

      "number": "25+",
      "title": "EXPERT MENTORS",
      "icon": Icons.person,
      "color": Colors.blue,
    },

    {

      "number": "50+",
      "title": "GLOBAL PROJECTS",
      "icon": Icons.hub,
      "color": Colors.deepOrange,
    },

    {

      "number": "2000+",
      "title": "TRAINED STUDENTS",
      "icon": Icons.school,
      "color": Colors.blue,
    },

    {

      "number": "50+",
      "title": "LIVE PRODUCTS",
      "icon": Icons.rocket_launch,
      "color": Colors.green,
    },



  ].obs;

  RxList<Map<String, dynamic>> techVideos = [

    {
      "title": "Flutter App Development",
      "thumbnail":
      "assets/image/css1.png",

      "videoUrl":
      "https://www.youtube.com/watch?v=1ukSR1GRtMU",
    },

    {
      "title": "React JS Full Course",
      "thumbnail":
      "assets/image/html1.png",

      "videoUrl":
      "https://www.youtube.com/watch?v=bMknfKXIFA8",
    },

    {
      "title": "Python For Beginners",
      "thumbnail":
      "assets/image/c langused 1.png",

      "videoUrl":
      "https://www.youtube.com/watch?v=_uQrJ0TkZlc",
    },

    {
      "title": "AI & Machine Learning",
      "thumbnail":
      "assets/image/flutter.png",

      "videoUrl":
      "https://www.youtube.com/watch?v=GwIo3gDZCVQ",
    },

  ].obs;
  RxList<String> placementImages = [

    "assets/image/placyment1 - Copy.png",
    "assets/image/placyment2 - Copy.png",
    "assets/image/placyment3 - Copy.png",
    "assets/image/placyment4.png",
    "assets/image/placyment1 - Copy.png",
    "assets/image/placyment2 - Copy.png",
    "assets/image/placyment3 - Copy.png",
    "assets/image/placyment4.png",
  ].obs;


  RxList<Map<String, dynamic>> reviews = [

    {
      "image": "assets/image/video.jpeg",
      "video": "assets/video/videos.mp4",

      "review":
      "Skill Manthan helped me improve my coding skills and confidence....",
    },

    {
      "image": "assets/image/video.jpeg",
      "video": "assets/video/videos.mp4",

      "review":
      "The training environment was very professional....",
    },

    {
      "image": "assets/image/video.jpeg",
      "video": "assets/video/videos.mp4",

      "review":
      "Best platform for students who want placement.... .",
    },

  ].obs;

  final trendingCourses = <Map<String, dynamic>>[
    {
      "title": "AI / ML",
      "subtitle": "Artificial Intelligence & Machine Learning",
      "icon": Icons.psychology,
      "color": Colors.purple,
    },
    {
      "title": "Data Analytics",
      "subtitle": "Data Analysis & Visualization",
      "icon": Icons.bar_chart,
      "color": Colors.orange,
    },
    {
      "title": "React",
      "subtitle": "Frontend Web Development",
      "icon": Icons.code,
      "color": Colors.cyan,
    },
    {
      "title": "Node.js",
      "subtitle": "Backend Development",
      "icon": Icons.storage,
      "color": Colors.green,
    },
    {
      "title": "Flutter",
      "subtitle": "Mobile App Development",
      "icon": Icons.flutter_dash,
      "color": Colors.blue,
    },
    {
      "title": "IT Basics",
      "subtitle": "Computer & Networking Fundamentals",
      "icon": Icons.computer,
      "color": Colors.red,
    },
    {
      "title": "Cyber Security",
      "subtitle": "Security & Ethical Hacking",
      "icon": Icons.security,
      "color": Colors.deepPurple,
    },
    {
      "title": "UI/UX Design",
      "subtitle": "App & Web Design",
      "icon": Icons.design_services,
      "color": Colors.pink,
    },
    {
      "title": "Cloud Computing",
      "subtitle": "AWS, Azure & Cloud Services",
      "icon": Icons.cloud,
      "color": Colors.indigo,
    },
    {
      "title": "DevOps",
      "subtitle": "CI/CD & Deployment",
      "icon": Icons.settings,
      "color": Colors.teal,
    },
  ].obs;
}