/// ===============================
/// live_view.dart
/// ===============================

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/live_controller.dart';

class LiveView extends GetView<LiveController> {
  const LiveView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),

                /// =========================
                /// Heading
                /// =========================

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Row(
                      children: [

                        Container(
                          height: 55,
                          width: 55,

                          decoration: BoxDecoration(
                            color: Color(0xffFFF1E6),
                            borderRadius: BorderRadius.circular(14),
                          ),

                          child: Icon(
                            Icons.live_tv_rounded,
                            color: Color(0xffFF7A00),
                            size: 24,
                          ),
                        ),

                        SizedBox(width: 14),

                        Text(
                          "Live Session",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff1E293B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 28),

                /// =========================
                /// Webinar Card
                /// =========================

                Obx(
                      () => Container(
                    height: 340,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),

                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white,
                          Color(0xffF4F7FF),
                        ],
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Color(0xff2563EB).withOpacity(.08),
                          blurRadius: 20,
                          spreadRadius: 1,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// =========================
                        /// Thumbnail
                        /// =========================

                        Stack(
                          children: [

                            ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(28),
                              ),

                              child: Image.asset(
                                controller.thumbnail.value,
                                height: 220,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            /// Overlay
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(28),
                                  ),

                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withOpacity(.10),
                                      Colors.black.withOpacity(.40),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            /// Ribbon
                            Positioned(
                              top: 16,
                              left: 16,

                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),

                                decoration: BoxDecoration(
                                  color: Color(0xff2563EB),
                                  borderRadius: BorderRadius.circular(30),

                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xff2563EB)
                                          .withOpacity(.30),
                                      blurRadius: 12,
                                    ),
                                  ],
                                ),

                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [

                                    Icon(
                                      Icons.live_tv,
                                      color: Colors.white,
                                      size: 15,
                                    ),

                                    SizedBox(width: 6),

                                    Text(
                                      "LIVE CLASS",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            /// Floating Timer
                            Positioned(
                              bottom: 16,
                              right: 16,

                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),

                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(18),

                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(.08),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),

                                child: Row(
                                  children: [

                                    Icon(
                                      Icons.timer,
                                      size: 18,
                                      color: Color(0xffFF7A00),
                                    ),

                                    SizedBox(width: 8),

                                    Text(
                                      controller.remainingTime.value,
                                      style: TextStyle(
                                        color: Color(0xff111827),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        /// =========================
                        /// Content
                        /// =========================

                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.all(20),

                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [

                                /// Title
                                Text(
                                  controller.classTitle.value,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,

                                  style: TextStyle(
                                    fontSize: 22,
                                    height: 1.2,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff111827),
                                  ),
                                ),

                                SizedBox(height: 8),

                                /// Mentor
                                Row(
                                  children: [

                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor:
                                      Color(0xffDBEAFE),

                                      child: Icon(
                                        Icons.person,
                                        color: Color(0xff2563EB),
                                      ),
                                    ),

                                    SizedBox(width: 12),

                                    Expanded(
                                      child: Text(
                                        controller.mentorName.value,
                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),

                                    Container(
                                      padding: EdgeInsets.all(10),

                                      decoration: BoxDecoration(
                                        color: Color(0xffFF7A00),
                                        borderRadius:
                                        BorderRadius.circular(14),
                                      ),

                                      child: Icon(
                                        Icons.notifications_active,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}