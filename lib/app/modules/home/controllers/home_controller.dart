import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class HomeController extends GetxController {
  final selectedIndex = 0.obs;

  final List<String> menuRoutes = [
    Routes.home,
    Routes.barang,
    Routes.scan,
    Routes.dataPeminjam,
    Routes.ruangan,
  ];

  void changeMenu(int index) {
    if (index < 0 || index >= menuRoutes.length) return;

    if (selectedIndex.value == index) return;

    selectedIndex.value = index;

    if (index == 2) {
      Get.toNamed(Routes.scan);
      return;
    }

    Get.offNamed(menuRoutes[index]);
  }

  void openProfil() {
    Get.toNamed(Routes.profil);
  }
}