import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  void signInWithGoogle() {
    Get.offAllNamed(Routes.home);
  }
}
