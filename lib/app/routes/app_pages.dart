import 'package:get/get.dart';

import '../modules/barang/bindings/barang_binding.dart';
import '../modules/barang/views/barang_view.dart';

import '../modules/peminjam/bindings/peminjam_binding.dart';
import '../modules/peminjam/views/peminjam_view.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';

import '../modules/profil/bindings/profil_binding.dart';
import '../modules/profil/views/profil_view.dart';

import '../modules/ruangan/bindings/ruangan_binding.dart';
import '../modules/ruangan/views/ruangan_view.dart';

import '../modules/scan/bindings/scan_binding.dart';
import '../modules/scan/views/scan_camera_view.dart';

import '../modules/keranjang/bindings/keranjang_binding.dart';
import '../modules/keranjang/views/keranjang_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.login;

  static final routes = [
    GetPage(
      name: _Paths.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.barang,
      page: () => const BarangView(),
      binding: BarangBinding(),
    ),
    GetPage(
      name: _Paths.scan,
      page: () => const ScanCameraView(),
      binding: ScanBinding(),
    ),
    GetPage(
      name: _Paths.dataPeminjam,
      page: () => const PeminjamView(),
      binding: PeminjamBinding(),
    ),
    GetPage(
      name: _Paths.ruangan,
      page: () => const RuanganView(),
      binding: RuanganBinding(),
    ),
    GetPage(
      name: _Paths.profil,
      page: () => const ProfilView(),
      binding: ProfilBinding(),
    ),
    GetPage(
      name: _Paths.keranjang,
      page: () => const KeranjangView(),
      binding: KeranjangBinding(),
    ),
  ];
}