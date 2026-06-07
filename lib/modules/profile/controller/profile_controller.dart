import 'package:get/get.dart';

class ProfileController extends GetxController {
  RxBool isLoading = false.obs;

  Future<void> signInWithGoogle() async {
    isLoading.value = true;

    await Future.delayed(
      const Duration(seconds: 2),
    );

    isLoading.value = false;

    Get.snackbar(
      "Success",
      "Google Login Successful",
    );
  }
}