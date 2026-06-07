import 'package:get/get.dart';
import '../model/course_model.dart';

class CourseController extends GetxController {

  var courseList = <CourseModel>[].obs;
  final selectedTab = 0.obs;
  RxString searchText = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadCourses();
  }

  void loadCourses() {
    courseList.value = [
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/css1.png",
        lectures: 33,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/html1.png",
        lectures: 49,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/c langused 1.png",
        lectures: 46,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/flutter.png",
        lectures: 34,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/css1.png",
        lectures: 33,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/html1.png",
        lectures: 49,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/c langused 1.png",
        lectures: 46,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/flutter.png",
        lectures: 34,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/css1.png",
        lectures: 33,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/html1.png",
        lectures: 49,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/c langused 1.png",
        lectures: 46,
      ),
      CourseModel(
        title: "Flutter Complete Course",
        image: "assets/image/flutter.png",
        lectures: 34,
      ),
    ];
  }
}