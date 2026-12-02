part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const home = _Paths.home;
  static const login = _Paths.login;
  static const barang = _Paths.barang;
  static const scan = _Paths.scan;
  static const dataPeminjam = _Paths.dataPeminjam;
  static const ruangan = _Paths.ruangan;
  static const profil = _Paths.profil;
  static const keranjang = _Paths.keranjang;
  static const isiRuangan = _Paths.isiRuangan;
  static const detailLemari = _Paths.detailLemari;
  static const detailUnitLemari = _Paths.detailUnitLemari;
  static const formulirPeminjaman = _Paths.formulirPeminjaman;
}

abstract class _Paths {
  _Paths._();

  static const home = '/home';
  static const login = '/login';
  static const barang = '/barang';
  static const scan = '/scan';
  static const dataPeminjam = '/data-peminjam';
  static const ruangan = '/ruangan';
  static const profil = '/profil';
  static const keranjang = '/keranjang';
  static const isiRuangan = '/isi-ruangan';
  static const detailLemari = '/detail-lemari';
  static const detailUnitLemari = '/detail-unit-lemari';
  static const formulirPeminjaman = '/formulir-peminjaman';
}
