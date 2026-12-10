import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../controllers/isi_ruangan_controller.dart';
import '../styles/isi_ruangan_style.dart';
import '../../ruangan/styles/ruangan_style.dart';
import '../widgets/status_donut_chart.dart';

class IsiRuanganView extends GetView<IsiRuanganController> {
  const IsiRuanganView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: IsiRuanganStyle.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 20),
          children: [
            _buildHeader(),
            const SizedBox(height: 12),
            _buildPicCard(),
            const SizedBox(height: 10),
            _buildSummaryCard(),
            const SizedBox(height: 14),
            _buildSearch(),
            const SizedBox(height: 13),
            _buildCabinetHeader(),
            const SizedBox(height: 9),
            Obx(() {
              final cabinets = controller.filteredCabinets;

              if (cabinets.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(25),
                  decoration: IsiRuanganStyle.cardDecoration,
                  child: const Center(
                    child: Text(
                      'Lemari tidak ditemukan.',
                      style: IsiRuanganStyle.normal,
                    ),
                  ),
                );
              }

              return Column(children: cabinets.map(_buildCabinetCard).toList());
            }),
            const SizedBox(height: 8),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 4,
        onTap: _changeMenu,
      ),
    );
  }

  // HEADER RUANGAN

  Widget _buildHeader() {
    final room = controller.room;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
              iconSize: 17,
              color: IsiRuanganStyle.title,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: IsiRuanganStyle.blueBadgeDecoration,
              child: Text(
                room['kodeRuangan']?.toString() ?? 'KODE RUANGAN',
                style: const TextStyle(
                  color: IsiRuanganStyle.blueDark,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Plus Jakarta Sans',
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                room['namaRuangan']?.toString() ?? 'Nama Ruangan',
                style: IsiRuanganStyle.heading,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: IsiRuanganStyle.blue,
                borderRadius: BorderRadius.circular(13),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x263B82F6),
                    blurRadius: 7,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.meeting_room_rounded,
                color: Colors.white,
                size: 23,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            const Icon(
              Icons.location_on,
              size: 12,
              color: IsiRuanganStyle.blue,
            ),
            const SizedBox(width: 3),
            Expanded(
              child: Text(
                '${room['deskripsi'] ?? ''} • BBPPMPV BMTI',
                style: IsiRuanganStyle.normal,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // KARTU PIC

  Widget _buildPicCard() {
    final room = controller.room;
    final name = room['picNama']?.toString() ?? '-';
    final id = room['picId']?.toString() ?? '-';

    final initials = name
        .split(' ')
        .where((word) => word.isNotEmpty)
        .take(2)
        .map((word) => word[0].toUpperCase())
        .join();

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: IsiRuanganStyle.picDecoration,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: IsiRuanganStyle.blueDark,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0C000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Text(
              initials.isEmpty ? '-' : initials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                fontFamily: 'Plus Jakarta Sans',
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Penanggung Jawab (PIC Ruangan)',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 11,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  name,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 14,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'ID: $id',
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 11,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.verified_outlined,
            color: Color(0xFF2563EB),
            size: 24,
          ),
        ],
      ),
    );
  }

  // RINGKASAN STATUS INSTRUMEN

  Widget _buildSummaryCard() {
    final total = controller.totalCabinetItems;
    final ready = controller.totalAvailable;
    final dipinjam = controller.totalBorrowed;
    final maintenance = controller.totalMaintenance;

    double percentage(int value) {
      return total == 0 ? 0 : value / total * 100;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.analytics_outlined,
                color: Color(0xFF2563EB),
                size: 19,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Status & Kesiapan Instrumen',
                  style: TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x08000000),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: Center(
                        child: StatusDonutChart(
                          total: total,
                          ready: ready,
                          dipinjam: dipinjam,
                          maintenance: maintenance,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 6,
                      child: Column(
                        children: [
                          _buildChartLegend(
                            'Ready',
                            ready,
                            percentage(ready),
                            RuanganStyle.greenText,
                          ),
                          const Divider(height: 14, color: Color(0xFFF1F5F9)),
                          _buildChartLegend(
                            'Dipinjam',
                            dipinjam,
                            percentage(dipinjam),
                            RuanganStyle.orangeText,
                          ),
                          const Divider(height: 14, color: Color(0xFFF1F5F9)),
                          _buildChartLegend(
                            'Maintenance',
                            maintenance,
                            percentage(maintenance),
                            RuanganStyle.redText,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: RuanganStyle.greenBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: RuanganStyle.greenBorder),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.verified_outlined,
                        color: RuanganStyle.greenText,
                        size: 19,
                      ),
                      const SizedBox(width: 9),
                      const Expanded(
                        child: Text(
                          'Unit Berstatus Ready',
                          style: TextStyle(
                            color: RuanganStyle.greenText,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Plus Jakarta Sans',
                          ),
                        ),
                      ),
                      Text(
                        '$ready / $total Unit\\n'
                        '(${percentage(ready).toStringAsFixed(1)}%)',
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: RuanganStyle.greenText,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'Plus Jakarta Sans',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SEARCH DAN FILTER

  Widget _buildSearch() {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 16, 0, 14),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, size: 18, color: Color(0xFF94A3B8)),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.searchCabinets,
              style: const TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 12,
                color: Color(0xFF1E293B),
              ),
              decoration: const InputDecoration(
                hintText: 'Cari kode lemari, nama alat, rak...',
                hintStyle: TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 12,
                  color: Color(0xFF94A3B8),
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Container(width: 1, height: 25, color: const Color(0xFFE2E8F0)),
          const SizedBox(width: 8),
          Obx(() {
            final activeCount = controller.activeFilterCount;

            return InkWell(
              onTap: _showFilter,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: activeCount > 0
                      ? const Color(0xFFE0F2F1)
                      : const Color(0xFFF0FDFA),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: activeCount > 0
                        ? const Color(0xFF99D5CE)
                        : const Color(0xFFCCFBF1),
                  ),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.tune_rounded,
                      size: 17,
                      color: activeCount > 0
                          ? IsiRuanganStyle.primary
                          : IsiRuanganStyle.subtitle,
                    ),
                    if (activeCount > 0)
                      Positioned(
                        top: -7,
                        right: -7,
                        child: Container(
                          width: 16,
                          height: 16,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: IsiRuanganStyle.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$activeCount',
                            style: const TextStyle(
                              fontFamily: 'Plus Jakarta Sans',
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildChartLegend(
    String label,
    int value,
    double percentage,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF334155),
              fontSize: 11,
              fontWeight: FontWeight.w500,
              fontFamily: 'Plus Jakarta Sans',
            ),
          ),
        ),
        Text(
          '$value',
          style: const TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 12,
            fontWeight: FontWeight.w800,
            fontFamily: 'Plus Jakarta Sans',
          ),
        ),
        const SizedBox(width: 3),
        Text(
          '(${percentage.toStringAsFixed(1)}%)',
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            fontFamily: 'Plus Jakarta Sans',
          ),
        ),
      ],
    );
  }

  // FILTER STATUS LEMARI

  int get _draftFilterCount {
    var count = 0;

    if (controller.draftStatus.value != 'Semua Status') count++;
    if (controller.draftCabinet.value != 'Semua Lemari') count++;
    if (controller.draftLocationInRoom.value != 'Semua Lokasi') count++;
    if (controller.draftAvailability.value != 'Semua Ketersediaan') count++;

    return count;
  }

  Widget _filterSectionHeading(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: IsiRuanganStyle.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: IsiRuanganStyle.title,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: IsiRuanganStyle.subtitle,
                    fontSize: 10,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterOptions({
    required List<String> options,
    required RxString selected,
  }) {
    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: IsiRuanganStyle.border),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: options.contains(selected.value)
                ? selected.value
                : options.first,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: IsiRuanganStyle.primary,
              size: 23,
            ),
            borderRadius: BorderRadius.circular(12),
            dropdownColor: Colors.white,
            style: const TextStyle(
              color: IsiRuanganStyle.title,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              fontFamily: 'Plus Jakarta Sans',
            ),
            items: options.map((option) {
              final active = selected.value == option;

              return DropdownMenuItem<String>(
                value: option,
                child: Row(
                  children: [
                    Expanded(child: Text(option)),
                    if (active)
                      const Icon(
                        Icons.check_circle_rounded,
                        color: IsiRuanganStyle.primary,
                        size: 17,
                      ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                selected.value = value;
              }
            },
          ),
        ),
      ),
    );
  }

  void _showFilter() {
    controller.beginFilterEditing();

    Get.bottomSheet(
      Builder(
        builder: (context) {
          return SafeArea(
            top: false,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.78,
              ),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 16, 16),
                      child: Column(
                        children: [
                          Container(
                            width: 38,
                            height: 4,
                            decoration: BoxDecoration(
                              color: const Color(0xFFCBD5E1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE0F2F1),
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: const Icon(
                                  Icons.tune_rounded,
                                  color: IsiRuanganStyle.primary,
                                  size: 21,
                                ),
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Filter Isi Ruangan',
                                      style: TextStyle(
                                        color: IsiRuanganStyle.title,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        fontFamily: 'Plus Jakarta Sans',
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Obx(
                                      () => Text(
                                        _draftFilterCount > 0
                                            ? '$_draftFilterCount kriteria filter dipilih'
                                            : 'Atur pencarian lemari dan unit alat',
                                        style: const TextStyle(
                                          color: IsiRuanganStyle.subtitle,
                                          fontSize: 11,
                                          fontFamily: 'Plus Jakarta Sans',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: Get.back,
                                icon: const Icon(
                                  Icons.close_rounded,
                                  color: IsiRuanganStyle.subtitle,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1, color: IsiRuanganStyle.border),
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // FILTER STATUS UNIT
                            _filterSectionHeading(
                              Icons.inventory_2_outlined,
                              'Status Unit',
                              'Pilih status alat yang ingin ditampilkan.',
                            ),
                            _filterOptions(
                              options: IsiRuanganController.statusOptions,
                              selected: controller.draftStatus,
                            ),

                            const SizedBox(height: 22),

                            // FILTER LEMARI
                            _filterSectionHeading(
                              Icons.inventory_2_rounded,
                              'Nama Lemari',
                              'Pilih lemari penyimpanan tertentu.',
                            ),
                            _filterOptions(
                              options: controller.cabinetOptions,
                              selected: controller.draftCabinet,
                            ),

                            const SizedBox(height: 22),

                            // FILTER LOKASI DALAM RUANGAN
                            _filterSectionHeading(
                              Icons.location_on_outlined,
                              'Lokasi dalam Ruangan',
                              'Pilih lokasi penyimpanan alat.',
                            ),
                            _filterOptions(
                              options: controller.locationOptions,
                              selected: controller.draftLocationInRoom,
                            ),

                            const SizedBox(height: 22),

                            // FILTER KETERSEDIAAN
                            _filterSectionHeading(
                              Icons.check_circle_outline_rounded,
                              'Ketersediaan Lemari',
                              'Pilih berdasarkan persentase unit Ready.',
                            ),
                            _filterOptions(
                              options: IsiRuanganController.availabilityOptions,
                              selected: controller.draftAvailability,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 13, 20, 16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          top: BorderSide(color: IsiRuanganStyle.border),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: controller.resetFilters,
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(0, 45),
                                foregroundColor: IsiRuanganStyle.subtitle,
                                side: const BorderSide(
                                  color: IsiRuanganStyle.border,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Reset',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Plus Jakarta Sans',
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton(
                              onPressed: () {
                                controller.applyFilters();
                                Get.back();
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(0, 45),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                backgroundColor: IsiRuanganStyle.primary,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Terapkan Filter',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  fontFamily: 'Plus Jakarta Sans',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  // JUDUL DAFTAR LEMARI

  Widget _buildCabinetHeader() {
    return Row(
      children: [
        const Icon(
          Icons.view_list_rounded,
          color: IsiRuanganStyle.blue,
          size: 15,
        ),
        const SizedBox(width: 5),
        const Expanded(
          child: Text(
            'Daftar Lemari Khusus',
            style: IsiRuanganStyle.sectionTitle,
          ),
        ),
        Obx(
          () => Text(
            '${controller.filteredCabinets.length} dari ${controller.cabinets.length} Ditampilkan',
            style: IsiRuanganStyle.smallLabel,
          ),
        ),
      ],
    );
  }

  // KARTU LEMARI

  Widget _buildCabinetCard(Map<String, dynamic> cabinet) {
    final total = cabinet['jumlahBarang'] as int;
    final available = cabinet['jumlahTersedia'] as int;

    final percentage = total == 0 ? 0.0 : available / total;

    // Status ketersediaan mengikuti aturan halaman Ruangan.
    final int availabilityPercent = total == 0
        ? 0
        : (available / total * 100).round();

    final String availabilityLabel;
    final Color statusColor;
    final Color statusBackground;
    final Color statusBorder;

    if (availabilityPercent == 100) {
      availabilityLabel = 'Lengkap';
      statusColor = RuanganStyle.greenText;
      statusBackground = RuanganStyle.greenBackground;
      statusBorder = RuanganStyle.greenBorder;
    } else if (availabilityPercent >= 70) {
      availabilityLabel = 'Hampir Lengkap';
      statusColor = RuanganStyle.orangeText;
      statusBackground = RuanganStyle.orangeBackground;
      statusBorder = RuanganStyle.orangeBorder;
    } else {
      availabilityLabel = 'Ketersediaan Rendah';
      statusColor = RuanganStyle.redText;
      statusBackground = RuanganStyle.redBackground;
      statusBorder = RuanganStyle.redBorder;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(10),
      decoration: IsiRuanganStyle.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 29,
                height: 29,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFBFDBFE)),
                ),
                child: Text(
                  'L',
                  style: const TextStyle(
                    color: IsiRuanganStyle.blueDark,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PENYIMPANAN',
                      style: const TextStyle(
                        color: IsiRuanganStyle.blueDark,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      cabinet['namaLemari'].toString(),
                      style: IsiRuanganStyle.cardTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBackground,
                  border: Border.all(color: statusBorder),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  availabilityLabel,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 11,
                color: IsiRuanganStyle.subtitle,
              ),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  cabinet['location_in_room'].toString(),
                  style: IsiRuanganStyle.smallLabel,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Ketersediaan Unit Fisik',
                  style: IsiRuanganStyle.smallLabel,
                ),
              ),
              Text(
                '$available / $total Unit',
                style: const TextStyle(
                  color: IsiRuanganStyle.title,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${(percentage * 100).round()}%',
                style: TextStyle(
                  color: statusColor,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percentage,
              minHeight: 5,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: AlwaysStoppedAnimation<Color>(statusColor),
            ),
          ),
          const SizedBox(height: 9),
          SizedBox(
            width: double.infinity,
            height: 29,
            child: ElevatedButton(
              onPressed: () {
                Get.toNamed(
                  Routes.detailLemari,
                  arguments: {
                    ...cabinet,
                    'namaRuangan': controller.room['namaRuangan'],
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: IsiRuanganStyle.blue,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    cabinet['labelAksi'].toString(),
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Plus Jakarta Sans',
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward_rounded, size: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // NAVIGASI BAWAH

  void _changeMenu(int index) {
    final routes = [
      Routes.home,
      Routes.barang,
      Routes.scan,
      Routes.dataPeminjam,
      Routes.ruangan,
    ];

    if (index >= 0 && index < routes.length && index != 4) {
      Get.offAllNamed(routes[index]);
    }
  }
}
