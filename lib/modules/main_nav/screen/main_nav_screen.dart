import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../../course/screen/course_screen.dart';
import '../../home/screen/home_screen.dart';
import '../../live/screen/live_screen.dart';
import '../../playlist/screen/playlist_screen.dart';
import '../../test/screen/test_screen.dart';
import '../controller/main_nav_controller.dart';

class MainNavView extends GetView<MainNavController> {
  const MainNavView({super.key});

  @override
  Widget build(BuildContext context) {

    final pages =  [

      HomeView(),
      CourseView(),
      LiveView(),
      PlaylistView(),
      TestView(),

    ];

    return Obx(

          () => Scaffold(

        backgroundColor: Colors.white,

        /// NEW APP BAR

        appBar: AppBar(

          elevation: 0,

          backgroundColor: Colors.white,

          centerTitle: false,

          title: Row(

            children: [

              Container(

                height: 45,
                width: 150,

                decoration: BoxDecoration(

                  borderRadius: BorderRadius.circular(12),

                  image: const DecorationImage(

                    image: AssetImage(
                      "assets/image/logo.png",
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(width: 12),

            ],
          ),

          actions: [

            Padding(

              padding: const EdgeInsets.only(right: 12),

              child: GestureDetector(

                onTap: () {

                  Get.toNamed(Routes.PROFILE);

                },

                child: AnimatedContainer(

                  duration: const Duration(milliseconds: 300),

                  padding: const EdgeInsets.all(8),

                  decoration: BoxDecoration(

                    color: Colors.blue.withOpacity(0.1),

                    borderRadius: BorderRadius.circular(12),

                  ),

                  child: const Icon(
                    Icons.account_circle_outlined,
                    color: Colors.orange,
                  ),
                ),
              ),
            ),

          ],
        ),

        /// BODY

        body: AnimatedSwitcher(

          duration: const Duration(milliseconds: 400),

          transitionBuilder: (child, animation) {

            return FadeTransition(
              opacity: animation,
              child: child,
            );

          },

          child: Container(

            key: ValueKey(
              controller.selectedIndex.value,
            ),

            child: pages[controller.selectedIndex.value],
          ),
        ),

        /// BOTTOM NAVIGATION

        bottomNavigationBar: Container(

          margin: const EdgeInsets.all(12),

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius: BorderRadius.circular(20),

            boxShadow: [

              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),

            ],
          ),

          child: ClipRRect(

            borderRadius: BorderRadius.circular(20),

            child: BottomNavigationBar(

              currentIndex: controller.selectedIndex.value,

              onTap: controller.changeTab,

              type: BottomNavigationBarType.fixed,

              backgroundColor: Colors.white,

              elevation: 0,

              selectedItemColor: Colors.orange,

              unselectedItemColor: Colors.grey,

              showUnselectedLabels: true,

              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
              ),

              items: [

                _navItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: 'Home',
                  index: 0,
                ),

                _navItem(
                  icon: Icons.school_outlined,
                  activeIcon: Icons.school,
                  label: 'Course',
                  index: 1,
                ),

                _navItem(
                  icon: Icons.live_tv_outlined,
                  activeIcon: Icons.live_tv,
                  label: 'Live',
                  index: 2,
                ),

                _navItem(
                  icon: Icons.playlist_play_outlined,
                  activeIcon: Icons.playlist_play,
                  label: 'Playlist',
                  index: 3,
                ),

                _navItem(
                  icon: Icons.quiz_outlined,
                  activeIcon: Icons.quiz,
                  label: 'Test',
                  index: 4,
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _navItem({

    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,

  }) {

    return BottomNavigationBarItem(

      icon: AnimatedScale(

        duration: const Duration(milliseconds: 250),

        scale: controller.selectedIndex.value == index ? 1.15 : 1,

        child: Icon(icon),
      ),

      activeIcon: AnimatedScale(

        duration: const Duration(milliseconds: 250),

        scale: controller.selectedIndex.value == index ? 1.2 : 1,

        child: Icon(activeIcon),
      ),

      label: label,
    );
  }
}