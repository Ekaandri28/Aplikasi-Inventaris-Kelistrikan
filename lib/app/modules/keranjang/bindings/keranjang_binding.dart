import 'package:get/get.dart';

import '../../scan/controllers/scan_controller.dart';
import '../controllers/keranjang_controller.dart';

class KeranjangBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KeranjangController>(
      () => KeranjangController(
        scanController: Get.find<ScanController>(),
      ),
    );
  }
}