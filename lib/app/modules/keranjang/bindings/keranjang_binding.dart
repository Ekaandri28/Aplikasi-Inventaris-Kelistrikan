import 'package:get/get.dart';

import '../../scan/controllers/scan_controller.dart';
import '../viewmodels/keranjang_viewmodel.dart';

class KeranjangBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KeranjangViewModel>(
      () => KeranjangViewModel(scanController: Get.find<ScanController>()),
    );
  }
}
