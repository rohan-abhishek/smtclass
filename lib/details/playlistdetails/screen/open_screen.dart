import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/open_controller.dart';

class PlaylistDetailsView
    extends GetView<PlaylistDetailsController> {
  const PlaylistDetailsView({super.key});

  @override
  Widget build(BuildContext context) {

    const orange = Color(0xffFF6B00);
    const blue = Color(0xff1565C0);

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Obx(
              () {

            final currentVideo =
            controller.playlist[
            controller.selectedIndex.value];

            return Column(
              children: [

                /// PLAYER
                Container(
                  height: 230,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/image/css1.png",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: const Center(
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.play_arrow,
                        size: 40,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),


                Divider(
                  color: Colors.grey.shade300,
                ),

                /// PLAYLIST HEADER
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: Row(
                    children: const [

                      Icon(
                        Icons.playlist_play,
                        color: orange,
                      ),

                      SizedBox(width: 10),

                      Text(
                        "Playlist Videos",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),

                /// LIST
                Expanded(
                  child: ListView.builder(
                    itemCount:
                    controller.playlist.length,
                    itemBuilder: (_, index) {

                      final item =
                      controller.playlist[index];

                      final isSelected =
                          controller.selectedIndex.value ==
                              index;

                      return InkWell(
                        onTap: () {
                          controller.selectVideo(index);
                        },
                        child: Container(
                          margin:
                          const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          padding:
                          const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? orange.withOpacity(.1)
                                : Colors.white,
                            borderRadius:
                            BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected
                                  ? orange
                                  : Colors.grey.shade300,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              /// THUMBNAIL
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      item["thumbnail"]!,
                                      width: 130,
                                      height: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  Positioned(
                                    bottom: 5,
                                    right: 5,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black87,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        item["duration"]!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    Text(
                                      item["title"]!,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: blue.withOpacity(.08),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        "Lecture ${index + 1}",
                                        style: TextStyle(
                                          color: blue,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 5),

                              Icon(
                                Icons.more_vert,
                                color: Colors.grey.shade600,
                              ),
                            ],
                          )
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}