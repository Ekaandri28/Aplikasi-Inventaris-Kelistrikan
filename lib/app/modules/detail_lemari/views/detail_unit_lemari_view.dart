import '../widgets/inventory_summary_badges_bar.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../styles/detail_lemari_style.dart';
import '../widgets/physical_unit_filter.dart';
import '../widgets/physical_unit_list_header.dart';
import '../widgets/technical_specification_section.dart';

class DetailUnitLemariView extends StatefulWidget {
  const DetailUnitLemariView({super.key});

  @override
  State<DetailUnitLemariView> createState() => _DetailUnitLemariViewState();
}

class _DetailUnitLemariViewState extends State<DetailUnitLemariView> {
  String selectedFilter = 'Semua';

  List<Map<String, dynamic>> _filteredUnits(List<Map<String, dynamic>> units) {
    if (selectedFilter == 'Semua') return units;

    return units.where((unit) => unit['status'] == selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments as Map<String, dynamic>;
    final item = Map<String, dynamic>.from(arguments['item'] as Map);
    final cabinet = Map<String, dynamic>.from(
      arguments['cabinet'] as Map? ?? {},
    );

    final units = (arguments['units'] as List)
        .map((unit) => Map<String, dynamic>.from(unit as Map))
        .toList();

    final specifications = units.isNotEmpty
        ? units.first['spesifikasi'] as List? ?? []
        : [];

    // Jumlah unit menggunakan nilai yang sudah disediakan data item.
    final total = item['total'] as int? ?? units.length;
    final ready = item['ready'] as int? ?? 0;
    final borrowed = item['dipinjam'] as int? ?? 0;
    final maintenance = item['maintenance'] as int? ?? 0;

    return Scaffold(
      backgroundColor: DetailLemariStyle.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 22),
          children: [
            _buildCabinetCard(cabinet),
            const SizedBox(height: 15),
            _buildProductCard(
              item,
              total,
              ready,
              borrowed,
              maintenance,
              specifications,
            ),
            const SizedBox(height: 22),
            const PhysicalUnitListHeader(),
            const SizedBox(height: 12),
            PhysicalUnitFilter(
              selectedFilter: selectedFilter,
              units: units,
              onChanged: (filter) {
                setState(() => selectedFilter = filter);
              },
            ),
            const SizedBox(height: 14),
            if (_filteredUnits(units).isEmpty)
              _buildEmptyState()
            else
              ..._filteredUnits(units).map(_buildUnitCard),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 4,
        onTap: _changeMenu,
      ),
    );
  }

  // IDENTITAS LEMARI
  Widget _buildCabinetCard(Map<String, dynamic> cabinet) {
    final nama = cabinet['namaLemari']?.toString() ?? 'Lemari';
    final lokasi = cabinet['lokasiRak']?.toString() ?? '-';
    final kode = cabinet['kodeLemari']?.toString() ?? '-';
    final deskripsi = cabinet['deskripsi']?.toString() ?? '-';
    final ruangan = cabinet['namaRuangan']?.toString() ?? '-';

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: DetailLemariStyle.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F7F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.dns_outlined,
              color: DetailLemariStyle.primary,
              size: 23,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        nama.toUpperCase(),
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: DetailLemariStyle.title,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'Plus Jakarta Sans',
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Icon(
                      Icons.circle,
                      color: DetailLemariStyle.green,
                      size: 6,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        lokasi,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: DetailLemariStyle.primary,
                          fontSize: 9,
                          fontFamily: 'Plus Jakarta Sans',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  '$deskripsi • $ruangan',
                  style: DetailLemariStyle.itemDescription,
                ),
              ],
            ),
          ),
          const SizedBox(width: 7),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: DetailLemariStyle.totalUnitDecoration,
            child: Text(
              kode,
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
    );
  }

  // DETAIL PRODUK DAN SPESIFIKASI
  Widget _buildProductCard(
    Map<String, dynamic> item,
    int total,
    int ready,
    int borrowed,
    int maintenance,
    List specifications,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: DetailLemariStyle.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: DetailLemariStyle.border),
                ),
                child: Icon(
                  _getItemIcon(item['namaBarang']?.toString() ?? ''),
                  color: DetailLemariStyle.primary,
                  size: 42,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: DetailLemariStyle.totalUnitDecoration,
                      child: Text(
                        item['kodeBarang']?.toString() ?? '-',
                        style: const TextStyle(
                          color: DetailLemariStyle.primary,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Plus Jakarta Sans',
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['namaBarang']?.toString() ?? '-',
                      style: DetailLemariStyle.itemName.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          _buildSpecificationSection(specifications),
          const SizedBox(height: 15),
          InventorySummaryBadgesBar(
            total: total,
            ready: ready,
            borrowed: borrowed,
            maintenance: maintenance,
          ),
        ],
      ),
    );
  }

  Widget _buildSpecificationSection(List specifications) {
    return TechnicalSpecificationSection(specifications: specifications);
  }

  // HEADER RIWAYAT
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: DetailLemariStyle.cardDecoration,
      child: Text(
        'Tidak ada unit dengan status $selectedFilter.',
        textAlign: TextAlign.center,
        style: DetailLemariStyle.subtitleText,
      ),
    );
  }

  // KARTU UNIT FISIK
  Widget _buildUnitCard(Map<String, dynamic> unit) {
    final status = unit['status']?.toString() ?? 'Ready';
    final isBorrowed = status == 'Dipinjam';
    final isMaintenance = status == 'Maintenance';

    final color = isBorrowed
        ? DetailLemariStyle.yellowDark
        : isMaintenance
        ? DetailLemariStyle.redDark
        : DetailLemariStyle.green;

    final background = isBorrowed
        ? DetailLemariStyle.yellowBackground
        : isMaintenance
        ? DetailLemariStyle.redBackground
        : DetailLemariStyle.greenBackground;

    final border = isBorrowed
        ? DetailLemariStyle.yellowBorder
        : isMaintenance
        ? DetailLemariStyle.redBorder
        : const Color(0xFFE2E8F0);

    final loan = isBorrowed
        ? unit['activeLoan'] as Map<String, dynamic>?
        : unit['lastLoan'] as Map<String, dynamic>?;

    final title = isBorrowed
        ? 'Detail Peminjam Aktif'
        : isMaintenance
        ? 'Informasi Maintenance'
        : 'Riwayat Peminjaman Terakhir';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(isBorrowed ? 16 : 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isBorrowed ? 16 : 15),
        border: Border.all(color: border, width: isBorrowed ? 2 : 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  unit['idEquipment']?.toString() ?? '-',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: DetailLemariStyle.title,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: color.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isBorrowed ? Icons.access_time_rounded : Icons.circle,
                      size: 10,
                      color: color,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      status,
                      style: TextStyle(
                        color: color,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        fontFamily: 'Plus Jakarta Sans',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          _unitMetadata(
            'Serial Number',
            unit['serialNumber']?.toString() ?? '-',
          ),
          const SizedBox(height: 5),
          _unitMetadata('Asset Tag', unit['assetId']?.toString() ?? '-'),
          const SizedBox(height: 5),
          _unitMetadata('Merek', unit['merek']?.toString() ?? '-'),
          const SizedBox(height: 12),
          if (loan != null)
            _buildLoanExpansion(
              loan,
              title,
              isBorrowed,
              background,
              color,
              border,
            )
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                isMaintenance
                    ? 'Informasi maintenance belum tersedia.'
                    : 'Belum ada riwayat peminjaman.',
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontFamily: 'Plus Jakarta Sans',
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _unitMetadata(String label, String value) {
    return Row(
      children: [
        Text('$label: ', style: DetailLemariStyle.itemDescription),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: DetailLemariStyle.subtitle,
              fontSize: 10,
              fontFamily: 'Plus Jakarta Sans',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoanExpansion(
    Map<String, dynamic> loan,
    String title,
    bool isBorrowed,
    Color background,
    Color color,
    Color border,
  ) {
    if (isBorrowed) {
      return Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBEB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xCCFDE68A)),
          ),
          child: ExpansionTile(
            initiallyExpanded: true,
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 2,
            ),
            childrenPadding: EdgeInsets.zero,
            backgroundColor: const Color(0xFFFFFBEB),
            collapsedBackgroundColor: const Color(0xFFFFFBEB),
            shape: const RoundedRectangleBorder(),
            collapsedShape: const RoundedRectangleBorder(),
            leading: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: const Color(0xB2FDE68A),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: Color(0xFF92400E),
                size: 17,
              ),
            ),
            title: const Text(
              'Detail Peminjam Aktif',
              style: TextStyle(
                color: Color(0xFF78350F),
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                fontFamily: 'Plus Jakarta Sans',
              ),
            ),
            iconColor: const Color(0xFF92400E),
            collapsedIconColor: const Color(0xFF92400E),
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFFDF7),
                  border: Border(top: BorderSide(color: Color(0x99FDE68A))),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Icon(
                            Icons.person_rounded,
                            color: Color(0xFFB45309),
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                loan['namaPeminjam']?.toString() ?? '-',
                                style: const TextStyle(
                                  color: DetailLemariStyle.title,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  fontFamily: 'Plus Jakarta Sans',
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                loan['jabatan']?.toString() ?? '-',
                                style: const TextStyle(
                                  color: Color(0xFF64748B),
                                  fontSize: 10,
                                  fontFamily: 'Plus Jakarta Sans',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1, color: Color(0x99FDE68A)),
                    const SizedBox(height: 10),
                    _loanInfo('Waktu Pinjam', loan['waktuPinjam']),
                    _loanInfo(
                      'Tenggat Pengembalian',
                      loan['tenggatPengembalian'],
                      valueColor: const Color(0xFF78350F),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Riwayat peminjaman terakhir untuk unit Ready.
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: ExpansionTile(
          initiallyExpanded: true,
          tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          childrenPadding: EdgeInsets.zero,
          backgroundColor: const Color(0xFFF8FAFC),
          collapsedBackgroundColor: const Color(0xFFF8FAFC),
          shape: const RoundedRectangleBorder(),
          collapsedShape: const RoundedRectangleBorder(),
          leading: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: const Color(0xFFE6F6F4),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Icon(
              Icons.history_rounded,
              color: Color(0xFF0D8A7A),
              size: 15,
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF334155),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              height: 1.5,
              fontFamily: 'Plus Jakarta Sans',
            ),
          ),
          iconColor: const Color(0xFF64748B),
          collapsedIconColor: const Color(0xFF64748B),
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFF1F5F9))),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F6F4),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.person_outline_rounded,
                          color: Color(0xFF0D8A7A),
                          size: 15,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              loan['namaPeminjam']?.toString() ?? '-',
                              style: const TextStyle(
                                color: Color(0xFF1E293B),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                                fontFamily: 'Plus Jakarta Sans',
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              loan['jabatan']?.toString() ?? '-',
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 10,
                                height: 1.5,
                                fontFamily: 'Plus Jakarta Sans',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(height: 1, color: Color(0xFFF1F5F9)),
                  const SizedBox(height: 8),
                  _historyInfo('Waktu Pinjam', loan['waktuPinjam']),
                  _historyInfo(
                    'Dikembalikan',
                    loan['waktuKembali'],
                    valueColor: const Color(0xFF0D8A7A),
                    valueFontWeight: FontWeight.w600,
                  ),
                  _historyInfo(
                    'Penerima',
                    loan['penerima'],
                    labelColor: const Color(0xFF94A3B8),
                    labelFontSize: 10.5,
                    valueFontSize: 10.5,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _historyInfo(
    String label,
    dynamic value, {
    Color labelColor = const Color(0xFF475569),
    Color valueColor = const Color(0xFF1E293B),
    double labelFontSize = 11,
    double valueFontSize = 11,
    FontWeight valueFontWeight = FontWeight.w500,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              '$label:',
              style: TextStyle(
                color: labelColor,
                fontSize: labelFontSize,
                fontWeight: FontWeight.w400,
                height: 1.5,
                fontFamily: 'Plus Jakarta Sans',
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value?.toString() ?? '-',
              textAlign: TextAlign.end,
              style: TextStyle(
                color: valueColor,
                fontSize: valueFontSize,
                fontWeight: valueFontWeight,
                height: 1.5,
                fontFamily: 'Plus Jakarta Sans',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _loanInfo(
    String label,
    dynamic value, {
    Color valueColor = DetailLemariStyle.title,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: DetailLemariStyle.itemDescription.copyWith(fontSize: 9),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value?.toString() ?? '-',
              textAlign: TextAlign.end,
              style: TextStyle(
                color: valueColor,
                fontSize: 9,
                fontWeight: FontWeight.w700,
                fontFamily: 'Plus Jakarta Sans',
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getItemIcon(String name) {
    final value = name.toLowerCase();

    if (value.contains('multimeter')) return Icons.speed_rounded;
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
