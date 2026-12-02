import 'package:get/get.dart';

import '../controllers/detail_lemari_controller.dart';

class DetailLemariBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailLemariController>(() => DetailLemariController());
  }
}
