import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/corse_details_controller.dart';

class CourseDetailsView
    extends GetView<CourseDetailsController> {
  const CourseDetailsView({super.key});

  @override
  Widget build(BuildContext context) {

    const primaryOrange = Color(0xffFF6B00);
    const primaryBlue = Color(0xff1565C0);

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      body: Obx(
            () => CustomScrollView(
          slivers: [

            /// HEADER
            SliverAppBar(
              expandedHeight: 210,
              pinned: true,
              backgroundColor: primaryOrange,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [

                    Image.asset(
                      controller.courseImage.value,
                      fit: BoxFit.fill,
                    ),

                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(.8),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 25,
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),

                          Text(
                            controller.courseTitle.value,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "By ${controller.mentorName.value}",
                            style: const TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: Column(
                  children: [

                    /// STATS
                    Container(
                      padding:
                      const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withOpacity(.05),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceAround,
                        children: [

                          statItem(
                            Icons.star,
                            controller.rating.value,
                            "Rating",
                            primaryOrange,
                          ),

                          statItem(
                            Icons.people,
                            controller.students.value,
                            "Students",
                            primaryBlue,
                          ),

                          statItem(
                            Icons.play_circle_fill,
                            controller.totalVideos.value,
                            "Videos",
                            primaryOrange,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// ENROLL CARD
                    Container(
                      padding:
                      const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xff1565C0),
                            Color(0xff42A5F5),
                          ],
                        ),
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [

                                const Text(
                                  "Course Price",
                                  style: TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                Text(
                                  controller.price.value,
                                  style:
                                  const TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          ElevatedButton(
                            onPressed: () {},
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              Colors.white,
                            ),
                            child: const Text(
                              "Enroll Now",
                              style: TextStyle(
                                color: primaryBlue,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// ABOUT
                    Row(
                      children: const [
                        Icon(Icons.info_outline),
                        SizedBox(width: 8),
                        Text(
                          "About Course",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      controller.description.value,
                      style: const TextStyle(
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// CURRICULUM
                    Row(
                      children: const [
                        Icon(Icons.menu_book),
                        SizedBox(width: 8),
                        Text(
                          "Course Curriculum",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    ListView.builder(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),
                      itemCount:
                      controller.modules.length,
                      itemBuilder: (_, index) {

                        final item =
                        controller.modules[index];

                        return Container(
                          margin:
                          const EdgeInsets.only(
                            bottom: 12,
                          ),
                          padding:
                          const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                            BorderRadius.circular(
                                16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withOpacity(.04),
                                blurRadius: 8,
                              )
                            ],
                          ),
                          child: Row(
                            children: [

                              CircleAvatar(
                                radius: 24,
                                backgroundColor:
                                primaryOrange
                                    .withOpacity(.15),
                                child: Text(
                                  item["icon"]
                                      .toString(),
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                                  children: [

                                    Text(
                                      item["title"]
                                          .toString(),
                                      style:
                                      const TextStyle(
                                        fontWeight:
                                        FontWeight
                                            .bold,
                                        fontSize:
                                        16,
                                      ),
                                    ),

                                    const SizedBox(
                                        height: 5),

                                    Text(
                                      "${item["videos"]} • ${item["duration"]}",
                                      style:
                                      TextStyle(
                                        color: Colors
                                            .grey
                                            .shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {},
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          primaryOrange,
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                14),
                          ),
                        ),
                        child: const Text(
                          "Start Learning",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget statItem(
      IconData icon,
      String value,
      String title,
      Color color,
      ) {
    return Column(
      children: [
        Icon(icon, color: color),
         SizedBox(height: 5),
        Text(
          value,
          style:  TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}