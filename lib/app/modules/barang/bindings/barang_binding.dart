import 'package:get/get.dart';

import '../../../data/repositories/barang_repository.dart';
import '../controllers/barang_controller.dart';

class BarangBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BarangRepository>(() => BarangRepository());

    Get.lazyPut<BarangController>(
      () => BarangController(repository: Get.find<BarangRepository>()),
    );
  }
}
