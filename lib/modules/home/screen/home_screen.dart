import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';
import 'package:scroll_loop_auto_scroll/scroll_loop_auto_scroll.dart';
import 'package:video_player/video_player.dart';
import '../../../routes/app_routes.dart';
import '../controller/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // SEARCH BAR


            const SizedBox(height: 10),

            // IMAGE SLIDER
            Obx(
              () => CarouselSlider(
                options: CarouselOptions(
                  height: 160,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.90,
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                ),

                items: controller.banners.map((image) {
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 16,
                    ),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),

                      image: DecorationImage(
                        image: AssetImage(image),
                        fit: BoxFit.fill,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 18),

            // TRENDING TECH
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  const Text(
                    "Trending Technologies 🚀",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  InkWell(
                    onTap: () {
                      Get.toNamed(Routes.TECHNOLOGIES);
                    },
                    child: const Text(
                      "See All",
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // COURSE CARDS
            GestureDetector(

              onTap: () {

                Get.toNamed(Routes.AIMLDERAILS);

              },
              child: SizedBox(
                height: 250,

                child: Obx(
                  () => ListView.builder(
                    scrollDirection: Axis.horizontal,

                    padding: const EdgeInsets.only(left: 16),

                    itemCount: controller.trendingCourses.length,

                    itemBuilder: (context, index) {
                      final course = controller.trendingCourses[index];
                      final Color color = course['color'] ?? Colors.blue;
                      final IconData icon = course['icon'] ?? Icons.school;
                      final String title = course['title'] ?? "";
                      final String subtitle = course['subtitle'] ?? "Development";

                      // 🔥 THIS LINE IS MISSING IN YOUR CODE
                      final List techIcons = course['techIcons'] ?? [];

                      return Container(
                        width: 235,
                        margin: const EdgeInsets.only(right: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              course['color'],
                              course['color'].withOpacity(0.75),
                            ],
                          ),
                        ),
                        child: Stack(
                          children: [
                            /// background glow
                            Positioned(
                              top: -50,
                              right: -50,
                              child: Container(
                                height: 140,
                                width: 140,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity(0.06),
                                ),
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  /// TOP ICON + BADGE
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.18),
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Icon(
                                          course['icon'] ?? Icons.school,
                                          color: Colors.white,
                                          size: 26,
                                        ),
                                      ),

                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withOpacity(0.25),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          "TRENDING",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 14),

                                  /// TITLE
                                  Text(
                                    course['title'] ?? "",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 4),

                                  /// SUBTITLE
                                  Text(
                                    course['subtitle'] ?? "Development",
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.85),
                                      fontSize: 12,
                                    ),
                                  ),

                                  SizedBox(height: 10),

                                  /// TECH STACK ICONS
                                  if (techIcons.isNotEmpty)
                                    Wrap(
                                      spacing: 6,
                                      children: List.generate(
                                        techIcons.length,
                                            (i) => Container(
                                          padding: EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(0.14),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Icon(
                                            techIcons[i],
                                            size: 14,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),

                                  Spacer(),

                                  /// PROGRESS BAR
                                  Container(
                                    height: 5,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: FractionallySizedBox(
                                      alignment: Alignment.centerLeft,
                                      widthFactor: 0.7,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 12),

                                  /// BOTTOM ACTION
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Start Now",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Container(
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Icon(
                                          Icons.arrow_forward,
                                          color: course['color'],
                                          size: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),

            // RUNNING OFFER BAR
            Container(
              height: 55,

              decoration: BoxDecoration(
                gradient:  LinearGradient(
                  colors: [Color(0xff121212), Color(0xff1E1E1E)],
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(.3),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),

              child: Row(
                children: [
                  Expanded(
                    child: Marquee(
                      text: controller.offers.join("     ✦     "),

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),

                      scrollAxis: Axis.horizontal,

                      crossAxisAlignment: CrossAxisAlignment.center,

                      blankSpace: 80,

                      velocity: 40,

                      pauseAfterRound:  Duration(seconds: 1),

                      startPadding: 20,

                      accelerationDuration:  Duration(seconds: 1),

                      accelerationCurve: Curves.easeIn,

                      decelerationDuration: Duration(milliseconds: 500),

                      decelerationCurve: Curves.easeOut,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            // EXTRA SECTION
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16),

              child: Column(
                children: [
                  // SMALL TITLE
                   Text(
                    "CAREER GROWTH",

                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                    ),
                  ),

                  SizedBox(height: 5),

                  // MAIN TITLE
                  Text(
                    "Our Programs",

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff0A1F44),
                    ),
                  ),

                   SizedBox(height: 12),

                  // ORANGE LINE
                  Container(
                    height: 5,
                    width: 90,

                    decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  SizedBox(height: 30),
                ],
              ),
            ),
            Column(
              children: List.generate(controller.trainingPrograms.length, (
                index,
              ) {
                final program = controller.trainingPrograms[index];

                return Container(
                  height: 140,

                  margin:  EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 14,
                  ),

                  padding:  EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(22),

                    border: Border.all(
                      color: program['color'].withOpacity(.18),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12.withOpacity(.05),

                        blurRadius: 8,

                        offset: Offset(0, 3),
                      ),
                    ],
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      // LEFT ICON
                      Container(
                        height: 62,
                        width: 62,

                        decoration: BoxDecoration(
                          color: program['color'].withOpacity(.10),

                          borderRadius: BorderRadius.circular(16),
                        ),

                        child: Icon(
                          program['icon'],

                          color: program['color'],
                          size: 30,
                        ),
                      ),
                      SizedBox(width: 16),

                      // RIGHT CONTENT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            // TOP ROW
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Expanded(
                                  child: Text(
                                    program['title'],

                                    maxLines: 1,

                                    overflow: TextOverflow.ellipsis,

                                    style:  TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,

                                      color: Color(0xff0A1F44),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                             SizedBox(height: 10),

                            // DESCRIPTION
                            Text(
                              "Professional training for students to build industry level skills.",

                              maxLines: 2,

                              overflow: TextOverflow.ellipsis,

                              style: TextStyle(
                                fontSize: 13,

                                color: Colors.grey.shade700,

                                height: 1.5,
                              ),
                            ),

                            Spacer(),

                            // BUTTON
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [

                                Row(
                                  children: [
                                    Text(
                                      "View more",
                                      style: TextStyle(
                                        color: program['color'],
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    SizedBox(width: 6),

                                    Icon(
                                      Icons.arrow_forward,
                                      size: 18,
                                      color: program['color'],
                                    ),
                                  ],
                                ),

                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withOpacity(.12),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "45-60 DAYS",
                                    style: TextStyle(
                                      color: Colors.orange,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),

            SizedBox(height: 40),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // TITLE
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children:  [
                      Text(
                        "Trending Course 🚀",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "See All",
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 18),

                // VIDEO LIST
                SizedBox(
                  height: 235,

                  child: Obx(
                    () => ListView.builder(
                      scrollDirection: Axis.horizontal,

                      padding: EdgeInsets.only(left: 16),

                      itemCount: controller.techVideos.length,

                      itemBuilder: (context, index) {
                        final video = controller.techVideos[index];

                        return Container(
                          width: 320,

                          margin:  EdgeInsets.only(right: 18),

                          decoration: BoxDecoration(
                            color: Colors.white,

                            borderRadius: BorderRadius.circular(24),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              // THUMBNAIL
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(24),

                                      topRight: Radius.circular(24),
                                    ),

                                    child: Image.asset(
                                      video['thumbnail'],

                                      height: 170,
                                      width: double.infinity,

                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  // PLAY BUTTON
                                  Positioned.fill(
                                    child: Center(
                                      child: Container(
                                        padding: EdgeInsets.all(16),

                                        decoration: BoxDecoration(
                                          color: Colors.red,

                                          shape: BoxShape.circle,
                                        ),

                                        child:  Icon(
                                          Icons.play_arrow,

                                          color: Colors.white,
                                          size: 34,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // TITLE
                              Expanded(
                                child: Padding(
                                  padding:  EdgeInsets.all(14),

                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          video['title'],

                                          maxLines: 2,

                                          overflow: TextOverflow.ellipsis,

                                          style:  TextStyle(
                                            fontSize: 17,

                                            fontWeight: FontWeight.bold,

                                            color: Color(0xff0A1F44),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: 10),

                                      Container(
                                        padding: const EdgeInsets.all(8),

                                        decoration: BoxDecoration(
                                          color: Colors.red.withOpacity(.1),

                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),

                                        child: const Icon(
                                          Icons.play_arrow,

                                          color: Colors.red,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                // TITLE
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SizedBox(height: 5),

                      // MAIN TITLE
                      const Text(
                        "Recent Placement",

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff0A1F44),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ORANGE LINE
                      Container(
                        height: 5,
                        width: 90,

                        decoration: BoxDecoration(
                          color: Colors.deepOrange,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      const SizedBox(height: 0),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // AUTO SCROLL IMAGE
                SizedBox(
                  height: 270,

                  child: ScrollLoopAutoScroll(
                    delay: const Duration(seconds: 5),

                    duration: const Duration(seconds: 220),

                    gap: 12,

                    enableScrollInput: true,

                    scrollDirection: Axis.horizontal,

                    child: Row(
                      children: List.generate(
                        controller.placementImages.length,

                        (index) {
                          return Container(
                            width: 270,

                            margin: const EdgeInsets.only(right: 16),

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(18),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12.withOpacity(.08),

                                  blurRadius: 8,

                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),

                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),

                              child: Image.asset(
                                controller.placementImages[index],

                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
SizedBox(height: 15,),
            // TITLE
            Column(
              children: [
                const Text(
                  "Numbers That Show Our Growth",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff0A1F44),
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  height: 4,
                  width: 80,

                  decoration: BoxDecoration(
                    color: Colors.deepOrange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // GRID UI
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: Column(
                children: [
                  // TOP 4 GRID
                  GridView.builder(
                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    itemCount: 4,

                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.25,
                    ),

                    itemBuilder: (context, index) {
                      final stat = controller.growthStats[index];

                      return Container(
                        padding: const EdgeInsets.all(15),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: stat['color'].withOpacity(.12),
                              blurRadius: 10,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),

                        child: Stack(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                /// Left Color Strip
                                Container(
                                  width: 6,
                                  decoration: BoxDecoration(
                                    color: stat['color'],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      /// Top Row
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [

                                          /// Progress Ring Icon
                                          Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              SizedBox(
                                                height: 42,
                                                width: 42,
                                                child: CircularProgressIndicator(
                                                  value: .85,
                                                  strokeWidth: 3,
                                                  color: stat['color'],
                                                ),
                                              ),

                                              Icon(
                                                stat['icon'],
                                                color: stat['color'],
                                                size: 20,
                                              ),
                                            ],
                                          ),

                                          /// LIVE Badge
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),

                                            decoration: BoxDecoration(
                                              color: Colors.red.shade50,
                                              borderRadius:
                                              BorderRadius.circular(20),
                                            ),

                                            child: const Text(
                                              "LIVE",
                                              style: TextStyle(
                                                color: Colors.red,
                                                fontSize: 9,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const Spacer(),

                                      /// Animated Number
                                      TweenAnimationBuilder(
                                        tween: IntTween(
                                          begin: 0,
                                          end: int.parse(
                                            stat['number']
                                                .replaceAll("+", ""),
                                          ),
                                        ),

                                        duration:
                                        const Duration(seconds: 2),

                                        builder:
                                            (context, value, child) {
                                          return Row(
                                            children: [

                                              Text(
                                                "$value+",
                                                style: const TextStyle(
                                                  fontSize: 28,
                                                  fontWeight:
                                                  FontWeight.bold,
                                                  color:
                                                  Color(0xff0A1F44),
                                                ),
                                              ),

                                              const SizedBox(width: 6),

                                              /// Growth Badge
                                              Container(
                                                padding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 6,
                                                  vertical: 2,
                                                ),

                                                decoration: BoxDecoration(
                                                  color:
                                                  Colors.green.shade100,
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                    20,
                                                  ),
                                                ),

                                                child: const Text(
                                                  "+12%",
                                                  style: TextStyle(
                                                    color: Colors.green,
                                                    fontSize: 10,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),

                                      const SizedBox(height: 6),

                                      /// Title
                                      Text(
                                        stat['title'],
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,

                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 12),
                ],
              ),
            ),
            SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                Column(
                  children: [
                    Text(
                      "What Student Say",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff0A1F44),
                      ),
                    ),

                    SizedBox(height: 12),

                    Container(
                      height: 4,
                      width: 80,

                      decoration: BoxDecoration(
                        color: Colors.deepOrange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  height: 480,

                  child: Obx(
                    () => ListView.builder(
                      scrollDirection: Axis.horizontal,

                      padding: const EdgeInsets.only(left: 16),

                      itemCount: controller.reviews.length,

                      itemBuilder: (context, index) {
                        final review = controller.reviews[index];

                        return StudentReviewCard(
                          image: review['image'],
                          video: review['video'],
                          review: review['review'],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class StudentReviewCard extends StatefulWidget {
  final String image;
  final String video;
  final String review;

  const StudentReviewCard({
    super.key,

    required this.image,
    required this.video,
    required this.review,
  });

  @override
  State<StudentReviewCard> createState() => _StudentReviewCardState();
}

class _StudentReviewCardState extends State<StudentReviewCard> {
  late VideoPlayerController _videoController;

  bool isPlaying = false;

  @override
  void initState() {
    super.initState();

    _videoController = VideoPlayerController.asset(widget.video)
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _videoController.dispose();

    super.dispose();
  }

  void playPauseVideo() {
    setState(() {
      if (_videoController.value.isPlaying) {
        _videoController.pause();

        isPlaying = false;
      } else {
        _videoController.play();

        isPlaying = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,

      margin: const EdgeInsets.only(right: 18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(22),

                  topRight: Radius.circular(22),
                ),

                child: _videoController.value.isInitialized
                    ? SizedBox(
                        height: 300,
                        width: double.infinity,

                        child: FittedBox(
                          fit: BoxFit.cover,

                          child: SizedBox(
                            width: _videoController.value.size.width,

                            height: _videoController.value.size.height,

                            child: VideoPlayer(_videoController),
                          ),
                        ),
                      )
                    : Image.asset(
                        widget.image,

                        height: 385,
                        width: double.infinity,

                        fit: BoxFit.cover,
                      ),
              ),

              Positioned(
                left: 18,
                bottom: 18,

                child: GestureDetector(
                  onTap: playPauseVideo,

                  child: Container(
                    padding: const EdgeInsets.all(18),

                    decoration: const BoxDecoration(
                      color: Color(0xff6C4DFF),

                      shape: BoxShape.circle,
                    ),

                    child: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,

                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(20),

            child: Text(
              widget.review,

              style: TextStyle(
                fontSize: 16,

                color: Colors.grey.shade800,

                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
