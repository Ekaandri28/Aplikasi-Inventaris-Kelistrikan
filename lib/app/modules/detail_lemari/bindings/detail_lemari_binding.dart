import 'package:get/get.dart';

import '../../../data/repositories/detail_lemari_repository.dart';
import '../controllers/detail_lemari_controller.dart';

class DetailLemariBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailLemariRepository>(() => DetailLemariRepository());

    Get.lazyPut<DetailLemariController>(
      () => DetailLemariController(
        repository: Get.find<DetailLemariRepository>(),
      ),
    );
  }
}
