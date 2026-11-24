import 'package:get/get.dart';

import '../../../data/repositories/barang_repository.dart';
import '../controllers/scan_controller.dart';

class ScanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BarangRepository>(() => BarangRepository());

    Get.lazyPut<ScanController>(
      () => ScanController(barangRepository: Get.find<BarangRepository>()),
    );
  }
}
