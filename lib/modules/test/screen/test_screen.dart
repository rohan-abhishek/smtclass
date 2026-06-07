import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/test_controller.dart';

class TestView extends GetView<TestController> {
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Test',
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}