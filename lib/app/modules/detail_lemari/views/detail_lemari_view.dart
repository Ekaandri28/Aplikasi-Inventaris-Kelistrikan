import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../controllers/detail_lemari_controller.dart';
import '../styles/detail_lemari_style.dart';

class DetailLemariView extends GetView<DetailLemariController> {
  const DetailLemariView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DetailLemariStyle.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          children: [
            _buildHeader(),
            const SizedBox(height: 22),
            _buildItemsSection(),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 4,
        onTap: _changeMenu,
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Row(
      children: [
        _headerButton(Icons.arrow_back_rounded, () => Get.back()),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Detail Lemari', style: DetailLemariStyle.heading),
              SizedBox(height: 3),
              Text(
                'Informasi dan ketersediaan barang',
                style: DetailLemariStyle.subtitleText,
              ),
            ],
          ),
        ),
        _headerButton(Icons.inventory_2_outlined, () {}, isCabinet: true),
      ],
    );
  }

  Widget _headerButton(
    IconData icon,
    VoidCallback onTap, {
    bool isCabinet = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: isCabinet ? const Color(0xFFE6F7F5) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isCabinet
                ? const Color(0xFFCCFBF1)
                : DetailLemariStyle.border,
          ),
        ),
        child: Icon(icon, color: DetailLemariStyle.primary, size: 20),
      ),
    );
  }

  // DAFTAR BARANG
  Widget _buildItemsSection() {
    final items = controller.visibleItems;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Daftar Barang', style: DetailLemariStyle.sectionTitle),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F7F5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${controller.totalJenisBarang} Jenis Barang',
                style: const TextStyle(
                  color: DetailLemariStyle.primary,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Plus Jakarta Sans',
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // SETIAP ALAT MEMILIKI CARD TERPISAH
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildItemRow(item),
          ),
        ),

        const SizedBox(height: 3),

        // TOTAL KESELURUHAN
        _buildTotalSummary(),
      ],
    );
  }

  // KARTU BARANG
  // SELURUH CONTAINER DAPAT DITEKAN
  Widget _buildItemRow(Map<String, dynamic> item) {
    final kode = item['kodeBarang'] as String;
    final nama = item['namaBarang'] as String;
    final total = controller.totalItemUnits(item);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openItemDetail(item, kode),
        borderRadius: BorderRadius.circular(17),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: DetailLemariStyle.border),
            boxShadow: const [
              BoxShadow(
                color: Color(0x06000000),
                blurRadius: 9,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // IKON ALAT
                  Container(
                    width: 46,
                    height: 46,
                    decoration: DetailLemariStyle.itemIconDecoration,
                    child: Icon(
                      _getItemIcon(nama),
                      color: DetailLemariStyle.primary,
                      size: 22,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // INFORMASI ALAT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nama,
                          style: DetailLemariStyle.itemName.copyWith(
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item['deskripsi']?.toString() ?? '-',
                          style: DetailLemariStyle.itemDescription,
                        ),
                        const SizedBox(height: 7),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 12,
                              color: DetailLemariStyle.subtitle,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                item['rak']?.toString() ?? '-',
                                style: DetailLemariStyle.itemLocation.copyWith(
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  // JUMLAH UNIT
                  // BUKAN TOMBOL TERPISAH
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: DetailLemariStyle.totalUnitDecoration,
                    child: Text(
                      '$total Unit',
                      style: DetailLemariStyle.quantityText.copyWith(
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // RINGKASAN STATUS
              _buildStatusBar(item),

              const SizedBox(height: 12),

              // PETUNJUK NAVIGASI
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'Lihat detail alat',
                    style: TextStyle(
                      color: DetailLemariStyle.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Plus Jakarta Sans',
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 11,
                    color: DetailLemariStyle.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // RINGKASAN STATUS
  Widget _buildStatusBar(Map<String, dynamic> item) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _statusCount(
              item['ready'] as int,
              'Ready',
              DetailLemariStyle.green,
            ),
          ),
          Expanded(
            child: _statusCount(
              item['dipinjam'] as int,
              'Dipinjam',
              DetailLemariStyle.yellowDark,
            ),
          ),
          Expanded(
            child: _statusCount(
              item['maintenance'] as int,
              'Maintenance',
              DetailLemariStyle.redDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusCount(int count, String label, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            '$count $label',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: color,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              fontFamily: 'Plus Jakarta Sans',
            ),
          ),
        ),
      ],
    );
  }

  // TOTAL KESELURUHAN
  Widget _buildTotalSummary() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: DetailLemariStyle.summaryDecoration,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Keseluruhan',
                  style: DetailLemariStyle.summaryTitle,
                ),
                const SizedBox(height: 4),
                Text(
                  '${controller.totalJenisBarang} Jenis Perangkat',
                  style: DetailLemariStyle.summarySubtitle,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
            decoration: DetailLemariStyle.totalBadgeDecoration,
            child: Text(
              '${controller.totalUnits} Unit',
              style: DetailLemariStyle.summaryTotal,
            ),
          ),
        ],
      ),
    );
  }

  // NAVIGASI DETAIL UNIT
  void _openItemDetail(Map<String, dynamic> item, String kode) {
    Get.toNamed(
      Routes.detailUnitLemari,
      arguments: {
        'item': item,
        'units': controller.getUnits(kode),
        'cabinet': controller.cabinet,
      },
    );
  }

  IconData _getItemIcon(String name) {
    final value = name.toLowerCase();

    if (value.contains('multimeter')) {
      return Icons.speed_rounded;
    }

    if (value.contains('clamp') || value.contains('tang')) {
      return Icons.electrical_services_rounded;
    }

    if (value.contains('voltage') || value.contains('tester')) {
      return Icons.bolt_rounded;
    }

    return Icons.precision_manufacturing_outlined;
  }

  void _changeMenu(int index) {
    final routes = [
      Routes.home,
      Routes.barang,
      Routes.scan,
      Routes.dataPeminjam,
      Routes.ruangan,
    ];

    if (index < 0 || index >= routes.length || index == 4) return;

    Get.offAllNamed(routes[index]);
  }
}
