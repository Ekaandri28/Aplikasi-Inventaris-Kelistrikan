import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/widgets/bottom_navigation.dart';
import '../controllers/scan_controller.dart';
import '../styles/scan_result_style.dart';

class ScanResultView extends StatefulWidget {
  final Map<String, dynamic> barang;

  const ScanResultView({super.key, required this.barang});

  @override
  State<ScanResultView> createState() => _ScanResultViewState();
}

class _ScanResultViewState extends State<ScanResultView> {
  bool _detailExpanded = false;

  Map<String, dynamic> get barang => widget.barang;

  String _text(dynamic value, [String fallback = '-']) {
    if (value == null || value.toString().trim().isEmpty) {
      return fallback;
    }
    return value.toString();
  }

  String _waktuScan() {
    final value = barang['_waktuScan'];
    final date = value is DateTime
        ? value
        : value is String
        ? DateTime.tryParse(value)
        : null;

    final waktu = date ?? DateTime.now();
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

    final tanggal = waktu.day.toString().padLeft(2, '0');
    final jam = waktu.hour.toString().padLeft(2, '0');
    final menit = waktu.minute.toString().padLeft(2, '0');

    return '$tanggal ${bulan[waktu.month - 1]} ${waktu.year} • $jam:$menit WIB';
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScanController>();

    final namaBarang = _text(barang['namaBarang'], 'Tanpa Nama');
    final kodeBarang = _text(
      barang['kodeBarang'],
      barang['documentId']?.toString() ?? '-',
    );
    final idBarang = _text(barang['idBarang']);
    final status = _text(barang['status'], 'READY');

    final foto = _text(
      barang['fotoUrl'] ?? barang['gambarUrl'] ?? barang['imageUrl'],
      '',
    );

    return Scaffold(
      backgroundColor: ScanResultStyle.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(controller),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 16, 14, 24),
                child: Column(
                  children: [
                    _buildStatusCard(),
                    const SizedBox(height: 14),
                    _buildBarangCard(
                      foto: foto,
                      namaBarang: namaBarang,
                      kodeBarang: kodeBarang,
                      idBarang: idBarang,
                      status: status,
                    ),
                    const SizedBox(height: 16),
                    _buildActionButtons(controller),
                  ],
                ),
              ),
            ),
            HomeBottomNavigation(selectedIndex: 2, onTap: _changeMenu),
          ],
        ),
      ),
    );
  }

  // HEADER

  Widget _buildHeader(ScanController controller) {
    return Container(
      width: double.infinity,
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: ScanResultStyle.primaryDark,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Scan Barcode',
              textAlign: TextAlign.center,
              style: ScanResultStyle.headerTitle,
            ),
          ),
          Obx(
            () => Stack(
              clipBehavior: Clip.none,
              children: [
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(40),
                    onTap: () {
                      Get.toNamed('/keranjang');
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
                        size: 21,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: -3,
                  right: -3,
                  child: Container(
                    constraints: const BoxConstraints(
                      minWidth: 17,
                      minHeight: 17,
                    ),
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: ScanResultStyle.orange,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      controller.keranjang.length.toString(),
                      textAlign: TextAlign.center,
                      style: ScanResultStyle.cartBadge,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // BARCODE STATUS

  Widget _buildStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: ScanResultStyle.statusCardDecoration,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: ScanResultStyle.statusIconBackground,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.qr_code_scanner_rounded,
              color: ScanResultStyle.primaryDark,
              size: 21,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Barcode Berhasil Terdeteksi',
                  style: ScanResultStyle.statusTitle,
                ),
                const SizedBox(height: 4),
                Text(_waktuScan(), style: ScanResultStyle.scanTimestamp),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: ScanResultStyle.verifiedBadgeDecoration,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  size: 11,
                  color: ScanResultStyle.verifiedColor,
                ),
                SizedBox(width: 4),
                Text('VERIFIED', style: ScanResultStyle.verifiedText),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // MAIN ITEM CARD

  Widget _buildBarangCard({
    required String foto,
    required String namaBarang,
    required String kodeBarang,
    required String idBarang,
    required String status,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: ScanResultStyle.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFoto(foto),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 5,
                            runSpacing: 5,
                            children: [
                              _buildKodeBadge(kodeBarang),
                              _buildStatusBadge(status),
                            ],
                          ),
                        ),
                        const SizedBox(width: 5),
                        _buildAccordionToggle(),
                      ],
                    ),
                    const SizedBox(height: 9),
                    Text(namaBarang, style: ScanResultStyle.itemName),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.verified_user_outlined,
                          size: 13,
                          color: ScanResultStyle.primary,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            'Asset Tag: $idBarang',
                            style: ScanResultStyle.itemId,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.only(top: 18),
              child: _buildDetailContent(),
            ),
            crossFadeState: _detailExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
            sizeCurve: Curves.easeInOut,
          ),
        ],
      ),
    );
  }

  // ACCORDION TOGGLE

  Widget _buildAccordionToggle() {
    return Material(
      color: ScanResultStyle.accordionIconBackground,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          setState(() {
            _detailExpanded = !_detailExpanded;
          });
        },
        child: SizedBox(
          width: 26,
          height: 26,
          child: Icon(
            _detailExpanded
                ? Icons.keyboard_arrow_up_rounded
                : Icons.keyboard_arrow_down_rounded,
            size: 19,
            color: ScanResultStyle.primaryDark,
          ),
        ),
      ),
    );
  }

  // ITEM PHOTO

  Widget _buildFoto(String foto) {
    return Container(
      width: ScanResultStyle.imageSize,
      height: ScanResultStyle.imageSize,
      decoration: ScanResultStyle.imageDecoration,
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
        size: 38,
        color: ScanResultStyle.textMuted,
      ),
    );
  }

  // CODE BADGE

  Widget _buildKodeBadge(String kode) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: ScanResultStyle.blueLight,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(kode, style: ScanResultStyle.itemCode),
    );
  }

  // STATUS BADGE

  Widget _buildStatusBadge(String status) {
    final normalizedStatus = status.toUpperCase();
    final isReady =
        normalizedStatus == 'READY' || normalizedStatus == 'TERSEDIA';

    final label = isReady ? 'READY' : normalizedStatus;
    final color = isReady
        ? ScanResultStyle.green
        : ScanResultStyle.textSecondary;

    final background = isReady
        ? ScanResultStyle.greenLight
        : const Color(0xFFF1F5F9);

    final border = isReady
        ? ScanResultStyle.greenBorder
        : ScanResultStyle.border;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // SPECIFICATION AND LOCATION

  Widget _buildDetailContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSpecificationRow(
          icon: Icons.bolt_outlined,
          label: 'RATING TEGANGAN',
          value:
              _ambilSpesifikasi(
                ['Rating tegangan', 'Tegangan'],
                ['ratingTegangan', 'tegangan'],
              ) ??
              '-',
        ),
        const SizedBox(height: 9),
        _buildSpecificationRow(
          icon: Icons.speed_outlined,
          label: 'TINGKAT AKURASI',
          value:
              _ambilSpesifikasi(
                ['Tingkat akurasi', 'Akurasi'],
                ['tingkatAkurasi', 'akurasi'],
              ) ??
              '-',
        ),
        const SizedBox(height: 9),
        _buildSpecificationRow(
          icon: Icons.calendar_month_outlined,
          label: 'MASA KALIBRASI',
          value:
              _ambilSpesifikasi(
                ['Masa kalibrasi', 'Kalibrasi'],
                ['masaKalibrasi', 'kalibrasi'],
              ) ??
              '-',
        ),
        const SizedBox(height: 9),
        _buildLokasiCard(),
      ],
    );
  }

  Widget _buildSpecificationRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: ScanResultStyle.specificationDecoration,
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: ScanResultStyle.accordionIconBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: ScanResultStyle.primaryDark),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(label, style: ScanResultStyle.specificationLabel),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: ScanResultStyle.specificationValue,
            ),
          ),
        ],
      ),
    );
  }

  // STORAGE LOCATION

  Widget _buildLokasiCard() {
    final gedung = _textValue('gedung');
    final ruangan = _textValue('ruangan');
    final lantai = _textValue('lantai');
    final lemari = _textValue('lemari');
    final kodeLemari = _textValue('kodeLemari', 'kodeLokasi');
    final rak = _textValue('rak');
    final tingkat = _textValue('tingkat');
    final sisi = _textValue('sisi');
    final lokasi = _textValue('lokasi');

    final parts = <String>[];

    if (ruangan != '-') {
      parts.add(ruangan);
    }

    final gedungLantai = [
      if (gedung != '-') gedung,
      if (lantai != '-') lantai,
    ].join(' ');

    if (gedungLantai.isNotEmpty) {
      parts.add('($gedungLantai)');
    }

    if (lemari != '-') {
      parts.add('Lemari $lemari');
    }

    if (kodeLemari != '-') {
      parts.add('($kodeLemari)');
    }

    if (rak != '-') {
      parts.add('Rak $rak');
    }

    if (tingkat != '-') {
      parts.add('Tingkat $tingkat');
    }

    if (sisi != '-') {
      parts.add(sisi.toLowerCase().startsWith('sisi') ? sisi : 'Sisi $sisi');
    }

    final deskripsiLokasi = parts.isEmpty
        ? (lokasi != '-' ? lokasi : 'Lokasi penyimpanan belum diisi.')
        : parts.join(' • ');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: ScanResultStyle.locationDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 16,
                color: ScanResultStyle.primaryDark,
              ),
              SizedBox(width: 6),
              Text(
                'Lokasi Penyimpanan Unit',
                style: ScanResultStyle.locationTitle,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(deskripsiLokasi, style: ScanResultStyle.locationDescription),
        ],
      ),
    );
  }

  // FIRESTORE FIELD HELPER

  String _textValue(String key, [String alternateKey = '']) {
    final value = barang[key];

    if (value != null && value.toString().trim().isNotEmpty) {
      return value.toString();
    }

    if (alternateKey.isNotEmpty) {
      final alternateValue = barang[alternateKey];

      if (alternateValue != null &&
          alternateValue.toString().trim().isNotEmpty) {
        return alternateValue.toString();
      }
    }

    return '-';
  }

  // FIND SPECIFICATION

  String? _ambilSpesifikasi(List<String> labels, List<String> fieldKeys) {
    final data = barang['spesifikasi'];

    if (data is List) {
      for (final item in data) {
        if (item is Map) {
          final nama = item['label']?.toString().trim().toLowerCase() ?? '';

          for (final label in labels) {
            if (nama == label.toLowerCase()) {
              final value = item['value']?.toString();

              if (value != null && value.trim().isNotEmpty) {
                return value;
              }
            }
          }
        }
      }
    }

    for (final key in fieldKeys) {
      final value = barang[key];

      if (value != null && value.toString().trim().isNotEmpty) {
        return value.toString();
      }
    }

    return null;
  }

  // ACTION BUTTONS

  Widget _buildActionButtons(ScanController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 36, 16, 16),
      decoration: ScanResultStyle.actionCardDecoration,
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                controller.tambahKeKeranjang(barang);
              },
              icon: const Icon(Icons.add_rounded, size: 20),
              label: const Text(
                'Masukkan ke Keranjang',
                style: ScanResultStyle.actionPrimaryText,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: ScanResultStyle.primaryDark,
                foregroundColor: Colors.white,
                elevation: 2,
                shadowColor: const Color(0x260D7D74),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton.icon(
              onPressed: controller.scanBarangLain,
              icon: const Icon(Icons.qr_code_scanner_rounded, size: 19),
              label: const Text(
                'Pindai Barang Lain',
                style: ScanResultStyle.actionSecondaryText,
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: ScanResultStyle.primaryDark,
                side: const BorderSide(
                  color: ScanResultStyle.secondaryButtonBorder,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION

  void _changeMenu(int index) {
    switch (index) {
      case 0:
        Get.offAllNamed('/home');
        break;
      case 1:
        Get.offAllNamed('/barang');
        break;
      case 2:
        break;
      case 3:
        Get.offAllNamed('/data-peminjam');
        break;
      case 4:
        Get.offAllNamed('/ruangan');
        break;
    }
  }
}
