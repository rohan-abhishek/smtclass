import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/technologies_controller.dart';

class TechnologyView extends GetView<TechnologyController> {
  const TechnologyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Technologies",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Colors.black,
        ),
      ),

      body: Column(
        children: [

          /// SEARCH
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(.05),
                    blurRadius: 10,
                  )
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText:
                  "Search Technology...",
                  prefixIcon:
                  Icon(Icons.search),
                ),
              ),
            ),
          ),

          Expanded(
            child: Obx(
                  () => GridView.builder(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                ),

                itemCount:
                controller.technologies.length,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 2.2,
                ),

                itemBuilder: (_, index) {
                  final item =
                  controller.technologies[index];

                  return InkWell(
                    borderRadius:
                    BorderRadius.circular(
                      20,
                    ),
                    onTap: () {},

                    child: Container(
                      padding:
                      const EdgeInsets.all(
                        16,
                      ),

                      decoration:
                      BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius
                            .circular(
                          20,
                        ),
                        border: Border.all(
                          color: Colors.grey
                              .shade200,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors
                                .black
                                .withOpacity(
                              .05,
                            ),
                            blurRadius: 10,
                            offset:
                            const Offset(
                              0,
                              4,
                            ),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [

                          Container(
                            width: 60,
                            height: 60,
                            decoration:
                            BoxDecoration(
                              color:
                              (item["color"]
                              as Color)
                                  .withOpacity(
                                .1,
                              ),
                              borderRadius:
                              BorderRadius
                                  .circular(
                                15,
                              ),
                            ),

                            child: Center(
                              child: Text(
                                item["icon"]
                                    .toString(),
                                style:
                                const TextStyle(
                                  fontSize:
                                  30,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Expanded(
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment
                                  .center,
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                              children: [

                                Text(
                                  item["category"]
                                      .toString(),
                                  style:
                                  TextStyle(
                                    color:
                                    item["color"]
                                    as Color,
                                    fontSize:
                                    12,
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                    letterSpacing:
                                    1,
                                  ),
                                ),

                                const SizedBox(
                                  height: 5,
                                ),

                                Text(
                                  item["title"]
                                      .toString(),
                                  maxLines: 1,
                                  overflow:
                                  TextOverflow
                                      .ellipsis,
                                  style:
                                  const TextStyle(
                                    fontSize:
                                    18,
                                    fontWeight:
                                    FontWeight
                                        .w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}