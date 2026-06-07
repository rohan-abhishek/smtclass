import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../controller/course_controller.dart';

class CourseView extends StatelessWidget {
  CourseView({super.key});

  final controller = Get.put(CourseController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 0,
        elevation: 0,

        bottom: PreferredSize(
          preferredSize:  Size.fromHeight(60),
          child: Padding(
            padding:  EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Obx(
                  () => Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => controller.selectedTab.value = 0,
                      child: AnimatedContainer(
                        duration:  Duration(milliseconds: 240),
                        height: 30,
                        decoration: BoxDecoration(
                          color: controller.selectedTab.value == 0
                              ? Colors.orangeAccent
                              :  Colors.blueAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            "Newest",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),

                  Expanded(
                    child: GestureDetector(
                      onTap: () => controller.selectedTab.value = 1,
                      child: AnimatedContainer(
                        duration:  Duration(milliseconds: 240),
                        height: 30,
                        decoration: BoxDecoration(
                          color: controller.selectedTab.value == 1
                              ? Colors.orangeAccent
                              :  Colors.blueAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child:  Center(
                          child: Text(
                            "Oldest",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // appBar: AppBar(
      //   title:   Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 0),
      //
      //     child: Container(
      //       decoration: BoxDecoration(
      //         color: Colors.white,
      //         borderRadius: BorderRadius.circular(12),
      //       ),
      //
      //       child: TextField(
      //         onChanged: (value) {
      //           controller.searchText.value = value;
      //         },
      //
      //         decoration: InputDecoration(
      //           hintText: "Search Courses...",
      //           prefixIcon: Icon(Icons.search),
      //           border: InputBorder.none,
      //           contentPadding: EdgeInsets.symmetric(vertical: 15),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),

      body: SafeArea(
        child: Obx(() {
          return ListView.builder(
            padding: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),

            itemCount: controller.courseList.length,

            itemBuilder: (context, index) {

              final course = controller.courseList[index];

              return GestureDetector(
                onTap: () {

                  Get.toNamed(Routes.COURSEDETAILS);

                },
                child: Container(
                  margin: EdgeInsets.only(bottom: 14),
                  padding: EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,

                    boxShadow: [
                      BoxShadow(
                        blurRadius: 8,
                        offset: Offset(0, 4),
                        color: Color(0xff2563EB).withOpacity(.06),
                      ),
                    ],
                  ),

                  child: Row(
                    children: [

                      /// Playlist Thumbnail
                      SizedBox(
                        width: 130,
                        height: 95,
                        child: Stack(
                          children: [

                            /// Back Layer 1
                            Positioned(
                              top: 0,
                              left: 10,
                              child: Container(
                                width: 110,
                                height: 75,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            /// Back Layer 2
                            Positioned(
                              top: 5,
                              left: 5,
                              child: Container(
                                width: 115,
                                height: 78,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            /// Main Thumbnail
                            Positioned(
                              top: 10,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  course.image,
                                  width: 120,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            /// Playlist Count Badge
                            Positioned(
                              bottom: 8,
                              right: 5,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black87,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.playlist_play,
                                      color: Colors.white,
                                      size: 13,
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      "${course.lectures}",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(width: 12),

                      /// Title + Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              course.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xff111827),
                              ),
                            ),

                            SizedBox(height: 10),

                            Row(
                              children: [

                                Container(
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: Color(0xffDBEAFE),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.play_circle_fill,
                                    size: 18,
                                    color: Color(0xff2563EB),
                                  ),
                                ),

                                SizedBox(width: 8),

                                Text(
                                  "${course.lectures} lectures",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade700,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 6),

                            Text(
                              "Watch all videos in playlist",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// More Icon
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(0xffFFF1E6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.more_vert,
                          color: Color(0xffFF7A00),
                        ),
                      ),
                    ],
                  )
                ),
              );
            },
          );
        }),
      ),
    );
  }
}