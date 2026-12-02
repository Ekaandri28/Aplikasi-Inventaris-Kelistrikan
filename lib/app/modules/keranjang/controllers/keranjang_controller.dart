import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../scan/controllers/scan_controller.dart';

class KeranjangController extends GetxController {
  KeranjangController({required this.scanController});

  final ScanController scanController;

  // Barang yang tidak dicentang.
  // Barang baru otomatis dianggap terpilih.
  final RxSet<String> barangTidakDipilih = <String>{}.obs;

  // Accordion spesifikasi setiap barang.
  final RxSet<String> accordionTerbuka = <String>{}.obs;

  // Accordion panduan peminjaman.
  final RxBool panduanTerbuka = false.obs;

  RxList<Map<String, dynamic>> get keranjang => scanController.keranjang;

  String keyBarang(Map<String, dynamic> barang) {
    return barang['kodeBarang']?.toString() ??
        barang['documentId']?.toString() ??
        barang['idBarang']?.toString() ??
        barang['namaBarang']?.toString() ??
        '';
  }

  bool isDipilih(Map<String, dynamic> barang) {
    return !barangTidakDipilih.contains(keyBarang(barang));
  }

  bool isAccordionTerbuka(Map<String, dynamic> barang) {
    return accordionTerbuka.contains(keyBarang(barang));
  }

  int get jumlahBarang => keranjang.length;

  int get jumlahDipilih =>
      keranjang.where((barang) => isDipilih(barang)).length;

  bool get semuaDipilih =>
      keranjang.isNotEmpty && jumlahDipilih == keranjang.length;

  List<Map<String, dynamic>> get barangTerpilih =>
      keranjang.where((barang) => isDipilih(barang)).toList();

  void togglePilihan(Map<String, dynamic> barang) {
    final key = keyBarang(barang);

    if (isDipilih(barang)) {
      barangTidakDipilih.add(key);
    } else {
      barangTidakDipilih.remove(key);
    }

    barangTidakDipilih.refresh();
  }

  void togglePilihSemua() {
    if (keranjang.isEmpty) return;

    if (semuaDipilih) {
      barangTidakDipilih.addAll(keranjang.map(keyBarang));
    } else {
      barangTidakDipilih.clear();
    }

    barangTidakDipilih.refresh();
  }

  void toggleAccordion(Map<String, dynamic> barang) {
    final key = keyBarang(barang);

    if (accordionTerbuka.contains(key)) {
      accordionTerbuka.remove(key);
    } else {
      accordionTerbuka.add(key);
    }

    accordionTerbuka.refresh();
  }

  void togglePanduan() {
    panduanTerbuka.toggle();
  }

  void hapusBarangTerpilih() {
    if (jumlahDipilih == 0) {
      Get.snackbar(
        'Informasi',
        'Pilih barang yang ingin dihapus terlebih dahulu.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final jumlahDihapus = jumlahDipilih;

    final keysDihapus = barangTerpilih.map(keyBarang).toSet();

    keranjang.removeWhere((barang) => keysDihapus.contains(keyBarang(barang)));

    barangTidakDipilih.removeWhere((key) => keysDihapus.contains(key));

    accordionTerbuka.removeWhere((key) => keysDihapus.contains(key));

    Get.snackbar(
      'Berhasil',
      '$jumlahDihapus barang berhasil dihapus dari keranjang.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF0D6B63),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  void ajukanPeminjaman() {
    if (barangTerpilih.isEmpty) {
      Get.snackbar(
        'Informasi',
        'Pilih minimal satu barang untuk diajukan.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final daftarBarangUntukDiajukan = barangTerpilih
        .map((barang) => Map<String, dynamic>.from(barang))
        .toList();

    Get.toNamed('/formulir-peminjaman', arguments: daftarBarangUntukDiajukan);
  }
}
