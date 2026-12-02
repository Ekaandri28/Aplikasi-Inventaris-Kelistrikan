import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class ProfilController extends GetxController {
  // Data sementara selama Google Authentication belum aktif.
  final String namaPengguna = 'Eka';
  final String email = 'Email belum terhubung';
  final String jabatan = 'Pengguna Aplikasi';

  final String namaInstansi = 'BBPPMPV BMTI';
  final String kementerian = 'KEMENDIKDASMEN';

  final String namaAplikasi = 'Electrical Inventory';
  final String deskripsiAplikasi = 'Sistem Inventaris Peralatan Kelistrikan';

  final String versiAplikasi = '1.0.0';

  void logout() {
    Get.offAllNamed(Routes.login);
  }
}
