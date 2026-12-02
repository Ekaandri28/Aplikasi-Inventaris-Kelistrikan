import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';

import '../services/pdf_peminjaman_service.dart';
import '../views/pdf_preview_view.dart';

class FormulirPeminjamanController extends GetxController {
  final RxList<Map<String, dynamic>> daftarBarang =
      <Map<String, dynamic>>[].obs;

  // Data pemohon dummy (read-only).
  final RxString namaPemohon = 'Ahmad Rifai, S.T. (Dummy)'.obs;
  final RxString idPemohon = '00000000 000000 0 000'.obs;

  // Controller formulir.
  final namaController = TextEditingController();
  final idController = TextEditingController();
  final keperluanController = TextEditingController();

  // Accordion daftar alat.
  final RxBool daftarAlatTerbuka = false.obs;

  // Accordion pakta integritas.
  final RxBool paktaIntegritasTerbuka = false.obs;

  // Jadwal peminjaman.
  final Rx<DateTime> tanggalMulai = DateTime.now().obs;
  final Rx<TimeOfDay> waktuMulai = const TimeOfDay(hour: 8, minute: 0).obs;

  // Jadwal pengembalian.
  final Rx<DateTime> tanggalKembali = DateTime.now()
      .add(const Duration(days: 2))
      .obs;
  final Rx<TimeOfDay> waktuKembali = const TimeOfDay(hour: 16, minute: 0).obs;

  // =========================================================
  // TANDA TANGAN ELEKTRONIK
  // =========================================================

  late final SignatureController signatureController;

  // Hasil tanda tangan PNG di memori.
  final Rxn<Uint8List> tandaTanganPng = Rxn<Uint8List>();

  final RxBool tandaTanganTersimpan = false.obs;

  // =========================================================
  // STATUS PENGAJUAN
  // =========================================================

  final RxBool sedangMengirim = false.obs;
  final RxBool pengajuanBerhasil = false.obs;
  final Rx<DateTime?> waktuPengajuan = Rx<DateTime?>(null);

  // Nomor formulir.
  final String nomorFormulir =
      'FP-${DateTime.now().year}/EL/'
      '${DateTime.now().month.toString().padLeft(2, '0')}-'
      '${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

  @override
  void onInit() {
    super.onInit();

    signatureController = SignatureController(
      penStrokeWidth: 2.5,
      penColor: const Color(0xFF172554),
      exportBackgroundColor: Colors.white,
    );

    final arguments = Get.arguments;

    if (arguments is List) {
      daftarBarang.assignAll(
        arguments.whereType<Map>().map(
          (item) => Map<String, dynamic>.from(item),
        ),
      );
    }
  }

  // =========================================================
  // GETTERS
  // =========================================================

  int get jumlahBarang => daftarBarang.length;

  bool get adaTandaTangan => tandaTanganPng.value != null;

  // =========================================================
  // ACCORDION BARANG
  // =========================================================

  void toggleDaftarAlat() {
    daftarAlatTerbuka.toggle();
  }

  // ACCORDION PAKTA INTEGRITAS

  void togglePaktaIntegritas() {
    paktaIntegritasTerbuka.toggle();
  }

  // =========================================================
  // DATE PICKER
  // =========================================================

  Future<void> pilihTanggalMulai(BuildContext context) async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: tanggalMulai.value,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      helpText: 'Pilih Tanggal Mulai',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );

    if (hasil != null) {
      tanggalMulai.value = hasil;

      if (tanggalKembali.value.isBefore(hasil)) {
        tanggalKembali.value = hasil;
      }
    }
  }

  Future<void> pilihTanggalKembali(BuildContext context) async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: tanggalKembali.value,
      firstDate: tanggalMulai.value,
      lastDate: tanggalMulai.value.add(const Duration(days: 30)),
      helpText: 'Pilih Batas Pengembalian',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );

    if (hasil != null) {
      tanggalKembali.value = hasil;
    }
  }

  // =========================================================
  // TIME PICKER
  // =========================================================

  Future<void> pilihWaktuMulai(BuildContext context) async {
    final hasil = await showTimePicker(
      context: context,
      initialTime: waktuMulai.value,
      helpText: 'Pilih Waktu Mulai',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );

    if (hasil != null) {
      waktuMulai.value = hasil;
    }
  }

  Future<void> pilihWaktuKembali(BuildContext context) async {
    final hasil = await showTimePicker(
      context: context,
      initialTime: waktuKembali.value,
      helpText: 'Pilih Waktu Pengembalian',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );

    if (hasil != null) {
      waktuKembali.value = hasil;
    }
  }

  // =========================================================
  // TANDA TANGAN
  // =========================================================

  void ulangiTandaTangan() {
    if (pengajuanBerhasil.value) return;

    signatureController.clear();
    tandaTanganPng.value = null;
    tandaTanganTersimpan.value = false;
  }

  Future<void> simpanTandaTangan() async {
    if (pengajuanBerhasil.value) return;

    if (signatureController.isEmpty) {
      _pesanValidasi('Silakan bubuhkan tanda tangan terlebih dahulu.');
      return;
    }

    try {
      final hasil = await signatureController.toPngBytes();

      if (hasil == null || hasil.isEmpty) {
        _pesanValidasi('Tanda tangan gagal diproses. Silakan ulangi.');
        return;
      }

      tandaTanganPng.value = hasil;
      tandaTanganTersimpan.value = true;

      Get.snackbar(
        'Tanda Tangan Tersimpan',
        'Tanda tangan berhasil disimpan pada formulir.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF0D9488),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
    } catch (e) {
      _pesanValidasi('Gagal menyimpan tanda tangan.');
    }
  }

  // =========================================================
  // VALIDASI FORMULIR
  // =========================================================

  bool validasiFormulir() {
    if (pengajuanBerhasil.value) {
      _pesanValidasi('Formulir ini sudah berhasil diajukan.');
      return false;
    }

    if (daftarBarang.isEmpty) {
      _pesanValidasi('Tidak ada barang yang diajukan.');
      return false;
    }

    if (keperluanController.text.trim().isEmpty) {
      _pesanValidasi('Rincian tujuan peminjaman wajib diisi.');
      return false;
    }

    if (!tandaTanganTersimpan.value || tandaTanganPng.value == null) {
      _pesanValidasi('Silakan buat dan simpan tanda tangan terlebih dahulu.');
      return false;
    }

    final mulai = DateTime(
      tanggalMulai.value.year,
      tanggalMulai.value.month,
      tanggalMulai.value.day,
      waktuMulai.value.hour,
      waktuMulai.value.minute,
    );

    final kembali = DateTime(
      tanggalKembali.value.year,
      tanggalKembali.value.month,
      tanggalKembali.value.day,
      waktuKembali.value.hour,
      waktuKembali.value.minute,
    );

    if (mulai.isBefore(DateTime.now())) {
      _pesanValidasi('Jadwal mulai tidak boleh di waktu yang sudah lewat.');
      return false;
    }

    if (!kembali.isAfter(mulai)) {
      _pesanValidasi('Jadwal pengembalian harus setelah jadwal peminjaman.');
      return false;
    }

    // Batas pengembalian maksimal pukul 16:00.
    if (waktuKembali.value.hour > 16 ||
        (waktuKembali.value.hour == 16 && waktuKembali.value.minute > 0)) {
      _pesanValidasi('Batas waktu pengembalian maksimal pukul 16:00 WIB.');
      return false;
    }

    return true;
  }

  // =========================================================
  // SIMULASI PENGAJUAN
  // =========================================================

  Future<void> kirimPeminjaman() async {
    if (sedangMengirim.value || pengajuanBerhasil.value) return;

    if (!validasiFormulir()) return;

    sedangMengirim.value = true;

    try {
      await Future.delayed(const Duration(seconds: 2));

      final waktu = DateTime.now();
      final tandaTangan = tandaTanganPng.value;

      if (tandaTangan == null) {
        throw Exception('Tanda tangan belum tersedia.');
      }

      // Generate dokumen PDF.
      final pdfBytes = await PdfPeminjamanService.generate(
        nomorFormulir: nomorFormulir,
        namaPemohon: namaPemohon.value,
        idPemohon: idPemohon.value,
        daftarBarang: daftarBarang.toList(),
        tanggalMulai: tanggalMulai.value,
        waktuMulai: waktuMulai.value,
        tanggalKembali: tanggalKembali.value,
        waktuKembali: waktuKembali.value,
        keperluan: keperluanController.text.trim(),
        tandaTanganPng: tandaTangan,
        waktuPengajuan: waktu,
      );

      // Simpan status pengajuan.
      waktuPengajuan.value = waktu;
      pengajuanBerhasil.value = true;

      // Buka halaman preview PDF.
      Get.to(
        () => const PdfPreviewView(),
        arguments: {
          'bytes': pdfBytes,
          'filename':
              'Surat_Peminjaman_${nomorFormulir.replaceAll('/', '_')}.pdf',
        },
      );
    } catch (e) {
      Get.snackbar(
        'Pengajuan Gagal',
        'Terjadi kesalahan saat membuat dokumen PDF.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE11D48),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      sedangMengirim.value = false;
    }
  }

  // =========================================================
  // VALIDASI SNACKBAR
  // =========================================================

  void _pesanValidasi(String pesan) {
    Get.snackbar(
      'Periksa Formulir',
      pesan,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFFFF3E0),
      colorText: const Color(0xFF855300),
      margin: const EdgeInsets.all(16),
    );
  }

  // =========================================================
  // FORMATTER
  // =========================================================

  String formatTanggal(DateTime tanggal) {
    const bulan = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];

    return "${tanggal.day.toString().padLeft(2, '0')} "
        "${bulan[tanggal.month - 1]} ${tanggal.year}";
  }

  String formatWaktu(TimeOfDay waktu) {
    return '${waktu.hour.toString().padLeft(2, '0')}:'
        '${waktu.minute.toString().padLeft(2, '0')}';
  }

  String teks(dynamic value, [String fallback = '-']) {
    if (value == null || value.toString().trim().isEmpty) {
      return fallback;
    }

    return value.toString();
  }

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void onClose() {
    signatureController.dispose();
    namaController.dispose();
    idController.dispose();
    keperluanController.dispose();
    super.onClose();
  }
}
