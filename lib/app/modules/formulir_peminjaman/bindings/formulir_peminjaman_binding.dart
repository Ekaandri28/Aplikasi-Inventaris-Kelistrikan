import 'package:get/get.dart';

import '../controllers/formulir_peminjaman_controller.dart';

class FormulirPeminjamanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FormulirPeminjamanController>(
      () => FormulirPeminjamanController(),
    );
  }
}
