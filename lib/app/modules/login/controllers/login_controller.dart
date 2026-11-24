import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  void signInWithGoogle() {
    // Login sementara untuk pengembangan.
    // Firebase Authentication belum diintegrasikan.

    Get.offAllNamed(Routes.home);
  }
}
