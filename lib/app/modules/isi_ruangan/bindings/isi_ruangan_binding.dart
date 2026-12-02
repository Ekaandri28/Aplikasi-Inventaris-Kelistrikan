import 'package:get/get.dart';

import '../controllers/isi_ruangan_controller.dart';

class IsiRuanganBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IsiRuanganController>(
      () => IsiRuanganController(),
    );
  }
}
