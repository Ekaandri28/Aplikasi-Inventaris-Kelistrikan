import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../data/repositories/barang_repository.dart';
import '../styles/scan_style.dart';
import '../views/scan_camera_view.dart';
import '../views/scan_result_view.dart';

class ScanController extends GetxController {
  ScanController({required this.barangRepository});

  final BarangRepository barangRepository;

  final RxBool isProcessing = false.obs;
  final RxBool isSearching = false.obs;

  // Keranjang sementara selama aplikasi berjalan.
  final RxList<Map<String, dynamic>> keranjang = <Map<String, dynamic>>[].obs;

  final MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
    torchEnabled: false,
  );

  void openScanner() {
    isProcessing.value = false;
    isSearching.value = false;

    Get.to(() => const ScanCameraView());
  }

  void toggleTorch() {
    cameraController.toggleTorch();
  }

  Future<void> onDetect(BarcodeCapture capture) async {
    if (isProcessing.value) return;

    final barcode = capture.barcodes.firstWhereOrNull(
      (item) => item.rawValue != null && item.rawValue!.trim().isNotEmpty,
    );

    if (barcode == null) return;

    isProcessing.value = true;

    final scannedValue = barcode.rawValue!.trim();

    // Hentikan kamera, tetapi jangan tutup route kamera.
    // Route tetap dipertahankan di bawah halaman hasil scan.
    try {
      await cameraController.stop();
    } catch (error) {
      debugPrint('Gagal menghentikan kamera: $error');
    }

    await cariBarang(scannedValue);
  }

  Future<void> cariBarang(String kodeBarang) async {
    isSearching.value = true;

    try {
      final barang = await barangRepository.cariBarang(kodeBarang);

      if (barang == null) {
        _showResultDialog(
          title: 'Barang Tidak Ditemukan',
          icon: Icons.search_off_rounded,
          message: 'Kode "$kodeBarang" belum terdaftar dalam data barang.',
        );
        return;
      }

      // Buka halaman baru untuk menampilkan hasil scan.
      // Simpan waktu ketika barcode berhasil ditemukan.
      final dataBarang = Map<String, dynamic>.from(barang);
      dataBarang['_waktuScan'] = DateTime.now();

      // Buka halaman hasil scan.
      Get.to(() => ScanResultView(barang: dataBarang));
    } catch (error) {
      debugPrint('Kesalahan pencarian barang: $error');

      _showResultDialog(
        title: 'Pencarian Gagal',
        icon: Icons.error_outline_rounded,
        message: 'Terjadi kesalahan ketika mencari data barang.',
      );
    } finally {
      isSearching.value = false;
    }
  }

  void tambahKeKeranjang(Map<String, dynamic> barang) {
    final kode =
        barang['kodeBarang']?.toString() ??
        barang['documentId']?.toString() ??
        '';

    if (kode.isEmpty) {
      Get.snackbar(
        'Gagal',
        'Kode barang tidak tersedia.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final sudahAda = keranjang.any((item) {
      final itemKode =
          item['kodeBarang']?.toString() ??
          item['documentId']?.toString() ??
          '';
      return itemKode == kode;
    });

    if (sudahAda) {
      Get.snackbar(
        'Informasi',
        'Barang sudah ada di keranjang.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    keranjang.add(Map<String, dynamic>.from(barang));

    Get.snackbar(
      'Berhasil',
      'Barang berhasil dimasukkan ke keranjang.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: ScanStyle.primary,
      colorText: ScanStyle.white,
      margin: const EdgeInsets.all(16),
    );
  }

  Future<void> scanBarangLain() async {
    Get.back();

    isProcessing.value = false;
    isSearching.value = false;

    try {
      await cameraController.start();
    } catch (error) {
      debugPrint('Gagal mengaktifkan kamera kembali: $error');
    }
  }

  void _showResultDialog({
    required String title,
    required IconData icon,
    required String message,
  }) {
    Get.dialog(
      AlertDialog(
        backgroundColor: ScanStyle.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(icon, color: ScanStyle.orange, size: 26),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: ScanStyle.textPrimary,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: const TextStyle(
            fontSize: 13,
            color: ScanStyle.textSecondary,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              Get.back();
              isProcessing.value = false;
              await cameraController.start();
            },
            child: const Text('Tutup'),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              isProcessing.value = false;
              await cameraController.start();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ScanStyle.primary,
              foregroundColor: ScanStyle.white,
            ),
            child: const Text('Scan Lagi'),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  void showScanGuide() {
    Get.dialog(
      AlertDialog(
        backgroundColor: ScanStyle.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Panduan Scan QR',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: ScanStyle.textPrimary,
          ),
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _GuideItem(number: '1', text: 'Tekan tombol Mulai Scan.'),
            SizedBox(height: 14),
            _GuideItem(
              number: '2',
              text: 'Izinkan aplikasi menggunakan kamera.',
            ),
            SizedBox(height: 14),
            _GuideItem(number: '3', text: 'Arahkan kamera ke QR Code barang.'),
            SizedBox(height: 14),
            _GuideItem(
              number: '4',
              text: 'Tunggu sampai data barang ditemukan.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text(
              'Mengerti',
              style: TextStyle(
                color: ScanStyle.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    cameraController.dispose();
    super.onClose();
  }
}

class _GuideItem extends StatelessWidget {
  final String number;
  final String text;

  const _GuideItem({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: ScanStyle.primaryLight,
            shape: BoxShape.circle,
          ),
          child: Text(
            number,
            style: const TextStyle(
              color: ScanStyle.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                color: ScanStyle.textSecondary,
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
