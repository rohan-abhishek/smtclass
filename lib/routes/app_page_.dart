import 'package:get/get.dart';
import 'package:smtclass/details/corsedetails/binding/corse_binding.dart';
import 'package:smtclass/details/corsedetails/screen/corse_details_screen.dart';
import 'package:smtclass/details/technologies/binding/technologies_binding.dart';
import 'package:smtclass/details/technologies/screen/technologies_screen.dart';
import 'package:smtclass/modules/playlist/binding/playlist_binding.dart';
import 'package:smtclass/modules/playlist/screen/playlist_screen.dart';
import 'package:smtclass/modules/profile/screen/profile_screen.dart';
import '../details/playlistdetails/binding/open_binding.dart';
import '../details/playlistdetails/screen/open_screen.dart';
import '../modules/live/bindings/live_binding.dart';
import '../modules/live/screen/live_screen.dart';
import '../modules/main_nav/bindings/main_nav_binding.dart';
import '../modules/main_nav/screen/main_nav_screen.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/screen/home_screen.dart';
import '../modules/profile/binding/profile_binding.dart';

import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.MAIN_NAV;

  static final routes = [
    GetPage(
      name: Routes.MAIN_NAV,
      page: () => MainNavView(),
      bindings: [
        HomeBinding(),
        MainNavBinding(),
        LiveBinding(),
        PlaylistBinding(),
        PlaylistDetailsBinding(),
        CourseDetailsBinding(),
        TechnologyBinding(),
      ],
    ),
    GetPage(name: Routes.HOME, page: () => HomeView(), binding: HomeBinding()),
    GetPage(name: Routes.LIVE, page: () => LiveView(), binding: LiveBinding()),
    GetPage(
      name: Routes.PLAYLIST,
      page: () => PlaylistView(),
      binding: PlaylistBinding(),
    ),
    GetPage(
      name: Routes.PROFILE,
      page: () => ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: Routes.OPENPLAYLIST,
      page: () => PlaylistDetailsView(),
      binding: PlaylistDetailsBinding(),
    ),
    GetPage(
      name: Routes.COURSEDETAILS,
      page: () => CourseDetailsView(),
      binding: CourseDetailsBinding(),
    ),
    GetPage(
      name: Routes.TECHNOLOGIES,
      page: () => const TechnologyView(),
      binding: TechnologyBinding(),
    ),
  ];
}
