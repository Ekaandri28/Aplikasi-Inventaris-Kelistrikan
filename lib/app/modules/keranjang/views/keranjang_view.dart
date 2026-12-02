import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/keranjang_controller.dart';
import '../styles/keranjang_style.dart';

class KeranjangView extends GetView<KeranjangController> {
  const KeranjangView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KeranjangStyle.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Obx(
                () => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPanduan(),
                      const SizedBox(height: 14),
                      _buildPilihSemua(),
                      const SizedBox(height: 16),
                      _buildDaftarBarang(),
                    ],
                  ),
                ),
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  // HEADER

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
      decoration: BoxDecoration(
        color: KeranjangStyle.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 25,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            tooltip: 'Kembali ke hasil scan',
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Keranjang Peminjaman',
              style: KeranjangStyle.headerTitle,
            ),
          ),
          Obx(
            () => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: KeranjangStyle.orange,
                borderRadius: BorderRadius.circular(9999),
              ),
              child: Text(
                '${controller.jumlahBarang} Alat',
                style: KeranjangStyle.headerBadge,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PANDUAN PEMINJAMAN

  Widget _buildPanduan() {
    return Obx(() {
      final terbuka = controller.panduanTerbuka.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F3FB),
          border: Border.all(color: const Color(0xFFE2E8F4), width: 1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 2),
              child: Icon(
                Icons.info_outline_rounded,
                size: 20,
                color: Color(0xFF0B7A70),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Panduan Peminjaman Lab',
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 5),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: Text(
                      terbuka
                          ? 'Pilih alat yang ingin Anda ajukan sekarang. '
                                'Pastikan barang sesuai dengan kebutuhan penggunaan.\n\n'
                                'Periksa kembali jumlah dan kondisi alat sebelum '
                                'melanjutkan pengajuan peminjaman. Barang yang '
                                'tidak dipilih tidak akan dimasukkan ke dalam '
                                'pengajuan peminjaman.'
                          : 'Pilih alat yang ingin Anda ajukan sekarang...',
                      style: const TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.63,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  InkWell(
                    onTap: controller.togglePanduan,
                    borderRadius: BorderRadius.circular(6),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 2,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            terbuka ? 'Lebih sedikit' : 'Selengkapnya',
                            style: const TextStyle(
                              fontFamily: 'Plus Jakarta Sans',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              height: 1.63,
                              color: Color(0xFF0B7A70),
                            ),
                          ),
                          const SizedBox(width: 2),
                          AnimatedRotation(
                            turns: terbuka ? 0.5 : 0,
                            duration: const Duration(milliseconds: 200),
                            child: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              size: 16,
                              color: Color(0xFF0B7A70),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  // SELECT ALL

  Widget _buildPilihSemua() {
    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: KeranjangStyle.sectionDecoration,
        child: Row(
          children: [
            _buildCheckbox(
              selected: controller.semuaDipilih,
              onTap: controller.togglePilihSemua,
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pilih Semua Alat',
                    style: KeranjangStyle.selectAllTitle,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${controller.jumlahDipilih} dari '
                    '${controller.jumlahBarang} alat terpilih',
                    style: KeranjangStyle.selectAllCaption,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: KeranjangStyle.greenSoft,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${controller.jumlahDipilih}/${controller.jumlahBarang}',
                style: KeranjangStyle.selectedBadge,
              ),
            ),
            const SizedBox(width: 12),
            InkWell(
              onTap: controller.hapusBarangTerpilih,
              borderRadius: BorderRadius.circular(8),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 3, vertical: 5),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.delete_outline_rounded,
                      color: KeranjangStyle.red,
                      size: 17,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Hapus',
                      style: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: KeranjangStyle.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ITEM LIST

  Widget _buildDaftarBarang() {
    if (controller.keranjang.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: controller.keranjang.map((barang) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildBarangCard(barang),
        );
      }).toList(),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      decoration: KeranjangStyle.cardDecoration,
      child: const Column(
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 48,
            color: KeranjangStyle.textMuted,
          ),
          SizedBox(height: 12),
          Text('Keranjang Masih Kosong', style: KeranjangStyle.sectionTitle),
          SizedBox(height: 6),
          Text(
            'Silakan pindai barang untuk menambahkannya '
            'ke keranjang peminjaman.',
            textAlign: TextAlign.center,
            style: KeranjangStyle.sectionDescription,
          ),
        ],
      ),
    );
  }

  // ITEM CARD

  Widget _buildBarangCard(Map<String, dynamic> barang) {
    return Obx(() {
      final dipilih = controller.isDipilih(barang);
      final accordionTerbuka = controller.isAccordionTerbuka(barang);

      final nama = _text(barang['namaBarang'], 'Tanpa Nama');

      final equipmentCode = _text(
        barang['equipmentCode'] ?? barang['kodeBarang'] ?? barang['documentId'],
      );

      final status = _text(barang['status'], 'READY').toUpperCase();

      final foto = _text(
        barang['fotoUrl'] ?? barang['gambarUrl'] ?? barang['imageUrl'],
        '',
      );

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: KeranjangStyle.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCheckbox(
                  selected: dipilih,
                  onTap: () => controller.togglePilihan(barang),
                ),
                const SizedBox(width: 11),
                _buildFoto(foto),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        equipmentCode,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Plus Jakarta Sans',
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: KeranjangStyle.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        nama,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: KeranjangStyle.itemName,
                      ),
                      const SizedBox(height: 7),
                      _buildStatusBadge(status),
                      const SizedBox(height: 7),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 13,
                            color: KeranjangStyle.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              _lokasiBarang(barang),
                              style: KeranjangStyle.itemLocation,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (!dipilih) ...[
              const SizedBox(height: 12),
              _buildBelumDipilih(),
              const SizedBox(height: 7),
              const Text(
                'Tersimpan di Keranjang',
                style: KeranjangStyle.savedCaption,
              ),
            ],
            const SizedBox(height: 13),
            _buildAccordion(barang, terbuka: accordionTerbuka),
          ],
        ),
      );
    });
  }

  // CHECKBOX

  Widget _buildCheckbox({required bool selected, required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: selected ? KeranjangStyle.primaryDeep : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected
                  ? KeranjangStyle.primaryDeep
                  : const Color(0xFFCBD5E1),
              width: selected ? 1 : 2,
            ),
          ),
          child: selected
              ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
              : null,
        ),
      ),
    );
  }

  // ITEM IMAGE

  Widget _buildFoto(String foto) {
    return Container(
      width: 76,
      height: 76,
      decoration: KeranjangStyle.imageDecoration,
      clipBehavior: Clip.antiAlias,
      child: foto.isNotEmpty
          ? Image.network(
              foto,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _placeholderFoto();
              },
            )
          : _placeholderFoto(),
    );
  }

  Widget _placeholderFoto() {
    return const Center(
      child: Icon(
        Icons.inventory_2_outlined,
        size: 32,
        color: KeranjangStyle.textMuted,
      ),
    );
  }

  // STATUS BADGE

  Widget _buildStatusBadge(String status) {
    final ready = status == 'READY' || status == 'TERSEDIA';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: ready ? KeranjangStyle.greenLight : const Color(0xFFEDF0F7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        ready ? 'READY' : status,
        style: ready ? KeranjangStyle.itemStatus : KeranjangStyle.itemCode,
      ),
    );
  }

  Widget _buildBelumDipilih() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: KeranjangStyle.yellowBackground,
        borderRadius: BorderRadius.circular(7),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: KeranjangStyle.yellowText,
            size: 12,
          ),
          SizedBox(width: 5),
          Text('Belum dipilih', style: KeranjangStyle.notSelected),
        ],
      ),
    );
  }

  // SPECIFICATION ACCORDION

  Widget _buildAccordion(Map<String, dynamic> barang, {required bool terbuka}) {
    return Container(
      width: double.infinity,
      decoration: KeranjangStyle.specificationDecoration,
      child: Column(
        children: [
          InkWell(
            onTap: () => controller.toggleAccordion(barang),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
              child: Row(
                children: [
                  const Icon(
                    Icons.tune_rounded,
                    color: KeranjangStyle.primaryDark,
                    size: 16,
                  ),
                  const SizedBox(width: 7),
                  const Expanded(
                    child: Text(
                      'Spesifikasi',
                      style: KeranjangStyle.specificationTitle,
                    ),
                  ),
                  Icon(
                    terbuka
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: KeranjangStyle.primaryDark,
                    size: 21,
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: _buildDetailSpesifikasi(barang),
            crossFadeState: terbuka
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSpesifikasi(Map<String, dynamic> barang) {
    final spesifikasi = barang['spesifikasi'];

    final rows = <Widget>[
      _buildSpecificationRow(
        'Merek',
        _text(barang['merek'] ?? barang['brand'] ?? barang['merk']),
      ),
    ];

    if (spesifikasi is List) {
      for (final item in spesifikasi) {
        if (item is Map) {
          final label = item['label']?.toString() ?? '';
          final value = item['value']?.toString() ?? '';

          if (label.isNotEmpty && value.isNotEmpty) {
            rows.add(_buildSpecificationRow(label, value));
          }
        }
      }
    } else if (spesifikasi is String && spesifikasi.trim().isNotEmpty) {
      rows.add(_buildSpecificationRow('Spesifikasi', spesifikasi));
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(11, 0, 11, 11),
      child: Column(
        children: [
          const Divider(height: 1, color: KeranjangStyle.border),
          const SizedBox(height: 9),
          ...rows,
        ],
      ),
    );
  }

  Widget _buildSpecificationRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(label, style: KeranjangStyle.specificationLabel),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: KeranjangStyle.specificationValue,
            ),
          ),
        ],
      ),
    );
  }

  // LOCATION

  String _lokasiBarang(Map<String, dynamic> barang) {
    final lokasi = _text(
      barang['lokasiRingkas'] ??
          barang['lokasiPenyimpanan'] ??
          barang['lokasi'],
      '',
    );

    if (lokasi.isNotEmpty) {
      return lokasi;
    }

    final rak = _text(barang['rak'], '');
    final lemari = _text(barang['lemari'] ?? barang['kodeLemari'], '');

    final parts = <String>[
      if (rak.isNotEmpty) rak,
      if (lemari.isNotEmpty) lemari,
    ];

    if (parts.isNotEmpty) {
      return parts.join(' • ');
    }

    return 'Lokasi belum diisi';
  }

  // FOOTER

  Widget _buildFooter() {
    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE2E8F0), width: 1)),
          boxShadow: [
            BoxShadow(
              color: Color(0x0C000000),
              blurRadius: 20,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const Text(
                        'TOTAL\nPINJAM',
                        style: KeranjangStyle.footerLabel,
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: KeranjangStyle.greenSoft,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.circle,
                              size: 6,
                              color: KeranjangStyle.primaryDeep,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Aktif',
                              style: TextStyle(
                                fontFamily: 'Plus Jakarta Sans',
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: KeranjangStyle.primaryDeep,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        controller.jumlahDipilih.toString(),
                        style: KeranjangStyle.footerNumber,
                      ),
                      const SizedBox(width: 5),
                      const Text('Alat Lab', style: KeranjangStyle.footerUnit),
                    ],
                  ),
                  const SizedBox(height: 2),
                  const Row(
                    children: [
                      Icon(
                        Icons.verified_outlined,
                        size: 14,
                        color: KeranjangStyle.textSecondary,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Siap diverifikasi',
                        style: KeranjangStyle.footerCaption,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: controller.ajukanPeminjaman,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: KeranjangStyle.primaryDark,
                    foregroundColor: Colors.white,
                    elevation: 1,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.assignment_turned_in_outlined, size: 17),
                      SizedBox(width: 7),
                      Flexible(
                        child: Text(
                          'Ajukan Peminjaman',
                          textAlign: TextAlign.center,
                          style: KeranjangStyle.submitButton,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.arrow_forward_rounded, size: 17),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TEXT HELPER

  String _text(dynamic value, [String fallback = '-']) {
    if (value == null || value.toString().trim().isEmpty) {
      return fallback;
    }

    return value.toString();
  }
}
