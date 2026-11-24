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

  RxList<Map<String, dynamic>> get keranjang =>
      scanController.keranjang;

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
      barangTidakDipilih.addAll(
        keranjang.map(keyBarang),
      );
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

    final keysDihapus = barangTerpilih
        .map(keyBarang)
        .toSet();

    keranjang.removeWhere(
      (barang) => keysDihapus.contains(keyBarang(barang)),
    );

    barangTidakDipilih.removeWhere(
      (key) => keysDihapus.contains(key),
    );

    accordionTerbuka.removeWhere(
      (key) => keysDihapus.contains(key),
    );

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

    final daftarBarang = barangTerpilih
        .map(
          (barang) =>
              '• ${barang['namaBarang'] ?? 'Tanpa Nama'}',
        )
        .join('\n');

    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text(
          'Konfirmasi Peminjaman',
          style: TextStyle(
            fontFamily: 'Plus Jakarta Sans',
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1E293B),
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${barangTerpilih.length} barang dipilih:',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                daftarBarang,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.7,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Daftar barang sudah siap untuk proses pengajuan. '
                'Penyimpanan pengajuan ke Firebase akan dihubungkan '
                'pada tahap implementasi fitur peminjaman.',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Kembali'),
          ),
          ElevatedButton(
            onPressed: Get.back,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF046E63),
              foregroundColor: Colors.white,
            ),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }
}