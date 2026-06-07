import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../controller/playlist_controller.dart';

class PlaylistView extends StatelessWidget {
  PlaylistView({super.key});

  final controller = Get.put(PlaylistController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        return ListView.builder(
          padding:  EdgeInsets.all(25),
          itemCount: controller.playlists.length,
          itemBuilder: (context, index) {
            final item = controller.playlists[index];

            return Stack(
              clipBehavior: Clip.none,
              children: [

                /// MAIN CARD
                GestureDetector(
                  onTap: () {

                    Get.toNamed(Routes.OPENPLAYLIST);

                  },
                  child: Container(
                    margin: const EdgeInsets.only(
                      top: 25,
                      bottom: 16,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// THUMBNAIL
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(18),
                            topRight: Radius.circular(18),
                          ),
                          child: Stack(
                            children: [
                              Image.asset(
                                item['image'],
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),

                              /// VIDEO COUNT BADGE
                              Positioned(
                                bottom: 10,
                                right: 10,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.7),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "${item['videos']} videos",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// CONTENT
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                item['title'],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                item['subtitle'],
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [

                                  Text(
                                    "View full playlist",
                                    style: TextStyle(
                                      color: item['color'],
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  Icon(
                                    Icons.play_circle_fill,
                                    color: item['color'],
                                    size: 28,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                /// RIBBON IMAGE (TOP LEFT)
                Positioned(
                  top: 10,
                  left: -22,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        "assets/image/clip.png",
                        width: 140,
                      ),

                      Positioned(
                        top: 10,
                        left: 20,
                        child: SizedBox(
                          width: 90,
                          child: Text(
                            item['subtitle'], // Har card ka alag subtitle
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      }),
    );
  }
}