// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'controller/profile_controller.dart';
//
// class LoginView extends GetView<LoginController> {
//   const LoginView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       body: SafeArea(
//         child: Stack(
//           children: [
//
//             /// TOP DESIGN
//             Positioned(
//               top: -100,
//               right: -80,
//               child: Container(
//                 height: 260,
//                 width: 260,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.orange.withOpacity(.15),
//                 ),
//               ),
//             ),
//
//             Positioned(
//               top: -60,
//               left: -50,
//               child: Container(
//                 height: 180,
//                 width: 180,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.blue.withOpacity(.12),
//                 ),
//               ),
//             ),
//
//             Padding(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 24,
//               ),
//               child: Column(
//                 children: [
//
//                   const Spacer(),
//
//                   /// LOGO
//                   Container(
//                     height: 110,
//                     width: 110,
//                     decoration: BoxDecoration(
//                       borderRadius:
//                       BorderRadius.circular(30),
//                       gradient: const LinearGradient(
//                         colors: [
//                           Color(0xffFF8A00),
//                           Color(0xff2563EB),
//                         ],
//                       ),
//                     ),
//                     child: const Icon(
//                       Icons.play_arrow_rounded,
//                       size: 70,
//                       color: Colors.white,
//                     ),
//                   ),
//
//                   const SizedBox(height: 25),
//
//                   const Text(
//                     "Welcome Back",
//                     style: TextStyle(
//                       fontSize: 30,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   Text(
//                     "Sign in to continue learning and watch all playlists",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: Colors.grey.shade600,
//                       height: 1.4,
//                     ),
//                   ),
//
//                   const SizedBox(height: 50),
//
//                   /// LOGIN CARD
//                   Container(
//                     padding: const EdgeInsets.all(18),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius:
//                       BorderRadius.circular(22),
//                       boxShadow: [
//                         BoxShadow(
//                           blurRadius: 20,
//                           color: Colors.blue
//                               .withOpacity(.08),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//
//                         Obx(
//                               () => SizedBox(
//                             width: double.infinity,
//                             height: 56,
//                             child: ElevatedButton(
//                               onPressed: controller
//                                   .isLoading.value
//                                   ? null
//                                   : controller
//                                   .signInWithGoogle,
//                               style:
//                               ElevatedButton.styleFrom(
//                                 elevation: 0,
//                                 backgroundColor:
//                                 Colors.white,
//                                 shape:
//                                 RoundedRectangleBorder(
//                                   borderRadius:
//                                   BorderRadius
//                                       .circular(
//                                       16),
//                                   side:
//                                   const BorderSide(
//                                     color: Color(
//                                         0xffE5E7EB),
//                                   ),
//                                 ),
//                               ),
//                               child: controller
//                                   .isLoading.value
//                                   ? const SizedBox(
//                                 height: 22,
//                                 width: 22,
//                                 child:
//                                 CircularProgressIndicator(),
//                               )
//                                   : Row(
//                                 mainAxisAlignment:
//                                 MainAxisAlignment
//                                     .center,
//                                 children: [
//
//                                   Image.network(
//                                     "https://cdn-icons-png.flaticon.com/512/300/300221.png",
//                                     height: 24,
//                                   ),
//
//                                   const SizedBox(
//                                       width: 12),
//
//                                   const Text(
//                                     "Continue with Google",
//                                     style:
//                                     TextStyle(
//                                       color: Colors
//                                           .black,
//                                       fontWeight:
//                                       FontWeight
//                                           .w600,
//                                       fontSize:
//                                       16,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//
//                         const SizedBox(height: 15),
//
//                         SizedBox(
//                           width: double.infinity,
//                           height: 55,
//                           child: ElevatedButton(
//                             onPressed: () {},
//                             style:
//                             ElevatedButton.styleFrom(
//                               backgroundColor:
//                               const Color(
//                                   0xff2563EB),
//                               elevation: 0,
//                               shape:
//                               RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius
//                                     .circular(16),
//                               ),
//                             ),
//                             child: const Text(
//                               "Continue as Guest",
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 color: Colors.white,
//                                 fontWeight:
//                                 FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   const Spacer(),
//
//                   Padding(
//                     padding:
//                     const EdgeInsets.only(bottom: 20),
//                     child: Text(
//                       "By continuing you agree to our Terms & Privacy Policy",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }