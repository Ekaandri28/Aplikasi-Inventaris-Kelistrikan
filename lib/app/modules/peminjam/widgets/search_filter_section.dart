import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/peminjam_controller.dart';
import '../styles/peminjam_style.dart';

class SearchFilterSection extends GetView<PeminjamController> {
  const SearchFilterSection({super.key});

  static const Color _primary = Color(0xFF0D9488);
  static const Color _text = Color(0xFF1E293B);
  static const Color _muted = Color(0xFF64748B);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _surface = Color(0xFFF8FAFC);

  void _showFilter(BuildContext context) {
    var temporaryStatus = controller.selectedFilter.value;
    var temporaryPeriod = controller.selectedPeriod.value;
    var temporarySort = controller.selectedSort.value;
    var sortExpanded = false;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final activeCount =
                (temporaryStatus != 'Semua' ? 1 : 0) +
                (temporaryPeriod != 'Semua Periode' ? 1 : 0) +
                (temporarySort != 'Terbaru' ? 1 : 0);

            return Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.78,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildHeader(context, activeCount),
                    const Divider(height: 1, color: _border),
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionHeading(
                              Icons.assignment_outlined,
                              'Status Peminjaman',
                              'Pilih status peminjaman',
                            ),
                            const SizedBox(height: 13),
                            Wrap(
                              spacing: 8,
                              runSpacing: 9,
                              children: controller.statusFilters.map((filter) {
                                final value = filter['value'].toString();
                                final label = filter['label'].toString();

                                final color = switch (value) {
                                  'Dipinjam' => const Color(0xFFD97706),
                                  'Terlambat' => const Color(0xFFDC2626),
                                  'Dikembalikan' => const Color(0xFF059669),
                                  _ => _primary,
                                };

                                return _statusChip(
                                  label,
                                  value,
                                  temporaryStatus,
                                  color,
                                  (selected) => setModalState(
                                    () => temporaryStatus = selected,
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 26),
                            _sectionHeading(
                              Icons.calendar_month_outlined,
                              'Periode Peminjaman',
                              'Pilih rentang waktu transaksi',
                            ),
                            const SizedBox(height: 13),
                            Wrap(
                              spacing: 8,
                              runSpacing: 9,
                              children: PeminjamController.periodFilters.map((
                                filter,
                              ) {
                                final value = filter['value']!;
                                final label = filter['label']!;

                                return _statusChip(
                                  label,
                                  value,
                                  temporaryPeriod,
                                  const Color(0xFF2563EB),
                                  (selected) => setModalState(
                                    () => temporaryPeriod = selected,
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 26),
                            _sectionHeading(
                              Icons.sort_rounded,
                              'Urutkan Data',
                              'Atur urutan daftar peminjam',
                            ),
                            const SizedBox(height: 12),
                            _accordion(
                              title: temporarySort,
                              subtitle: 'Ketuk untuk mengubah urutan',
                              expanded: sortExpanded,
                              onTap: () => setModalState(
                                () => sortExpanded = !sortExpanded,
                              ),
                              child: Column(
                                children: controller.sortFilters.map((filter) {
                                  final value = filter['value'].toString();
                                  final label = filter['label'].toString();

                                  return _optionTile(
                                    title: label,
                                    selected: temporarySort == value,
                                    onTap: () {
                                      setModalState(() {
                                        temporarySort = value;
                                        sortExpanded = false;
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 13, 20, 16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(top: BorderSide(color: _border)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                setModalState(() {
                                  temporaryStatus = 'Semua';
                                  temporaryPeriod = 'Semua Periode';
                                  temporarySort = 'Terbaru';
                                  sortExpanded = false;
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: _muted,
                                side: const BorderSide(color: _border),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Reset',
                                style: TextStyle(
                                  fontFamily: 'Plus Jakarta Sans',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton(
                              onPressed: () {
                                controller.applyFilters(
                                  status: temporaryStatus,
                                  period: temporaryPeriod,
                                  sort: temporarySort,
                                );
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primary,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Terapkan Filter',
                                style: TextStyle(
                                  fontFamily: 'Plus Jakarta Sans',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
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
            );
          },
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, int activeCount) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 16, 16),
      child: Column(
        children: [
          Container(
            width: 38,
            height: 4,
            decoration: BoxDecoration(
              color: _border,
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
                  color: _primary,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Filter Peminjam',
                      style: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _text,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      activeCount == 0
                          ? 'Atur tampilan data peminjaman'
                          : '$activeCount pengaturan aktif',
                      style: const TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 11,
                        color: _muted,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded, color: _muted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(IconData icon, String title, String subtitle) {
    return Row(
      children: [
        Icon(icon, size: 18, color: _primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: _text,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 10,
                  color: _muted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _statusChip(
    String label,
    String value,
    String selected,
    Color color,
    ValueChanged<String> onTap,
  ) {
    final isSelected = selected == value;

    return InkWell(
      onTap: () => onTap(value),
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.10) : _surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? color : _border,
            width: isSelected ? 1.4 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              Icon(Icons.check_circle, size: 14, color: color),
              const SizedBox(width: 6),
            ] else ...[
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 7),
            ],
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected ? color : _muted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _accordion({
    required String title,
    required String subtitle,
    required bool expanded,
    required VoidCallback onTap,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(13),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: _text,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 9,
                            color: _muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 22,
                      color: _muted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: child,
            ),
            crossFadeState: expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }

  Widget _optionTile({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFE0F2F1) : Colors.white,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: selected ? _primary : _border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontSize: 10,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                    color: selected ? _primary : _text,
                  ),
                ),
              ),
              if (selected)
                const Icon(
                  Icons.check_circle_rounded,
                  size: 16,
                  color: _primary,
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: PeminjamStyle.searchDecoration,
      child: Row(
        children: [
          const Icon(Icons.search, size: 19, color: PeminjamStyle.textMuted),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              onChanged: controller.updateSearch,
              style: const TextStyle(
                fontSize: 12,
                color: PeminjamStyle.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: controller.searchPlaceholder,
                hintStyle: TextStyle(
                  fontSize: 12,
                  color: PeminjamStyle.textMuted,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          Container(width: 1, height: 25, color: PeminjamStyle.border),
          const SizedBox(width: 8),
          Obx(() {
            final activeCount =
                (controller.selectedFilter.value != 'Semua' ? 1 : 0) +
                (controller.selectedPeriod.value != 'Semua Periode' ? 1 : 0) +
                (controller.selectedSort.value != 'Terbaru' ? 1 : 0);

            return InkWell(
              onTap: () => _showFilter(context),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: activeCount > 0
                      ? const Color(0xFFE0F2F1)
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: activeCount > 0
                        ? const Color(0xFF99D5CE)
                        : Colors.transparent,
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
                          ? _primary
                          : PeminjamStyle.textSecondary,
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
                            color: _primary,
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
}
