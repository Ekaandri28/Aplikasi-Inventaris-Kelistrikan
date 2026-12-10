import 'package:get/get.dart';

import '../viewmodels/formulir_peminjaman_viewmodel.dart';

class FormulirPeminjamanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FormulirPeminjamanViewModel>(
      () => FormulirPeminjamanViewModel(),
    );
  }
}
