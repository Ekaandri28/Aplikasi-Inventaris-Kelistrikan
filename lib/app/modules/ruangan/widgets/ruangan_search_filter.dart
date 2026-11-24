import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ruangan_controller.dart';
import '../styles/ruangan_style.dart';

class RuanganSearchFilter extends GetView<RuanganController> {
  const RuanganSearchFilter({super.key});

  void _showFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: RuanganStyle.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Ruangan',
                style: RuanganStyle.sectionTitle,
              ),
              const SizedBox(height: 16),
              ...controller.filters.map(
                (filter) => Obx(
                  () => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      filter == 'Semua' ? 'Semua Ruangan' : filter,
                      style: const TextStyle(
                        fontSize: 13,
                        color: RuanganStyle.textPrimary,
                        fontFamily: 'Plus Jakarta Sans',
                      ),
                    ),
                    trailing: controller.selectedFilter.value == filter
                        ? const Icon(
                            Icons.check_circle,
                            color: RuanganStyle.primary,
                          )
                        : null,
                    onTap: () {
                      controller.changeFilter(filter);
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: RuanganStyle.searchDecoration,
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: 19,
            color: RuanganStyle.textMuted,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.searchRooms,
              style: const TextStyle(
                fontSize: 12,
                color: RuanganStyle.textPrimary,
                fontFamily: 'Plus Jakarta Sans',
              ),
              decoration: const InputDecoration(
                hintText: 'Cari nama ruangan, lokasi, atau PJ',
                hintStyle: TextStyle(
                  fontSize: 12,
                  color: RuanganStyle.textMuted,
                  fontFamily: 'Plus Jakarta Sans',
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 10,
                ),
              ),
            ),
          ),
          Container(
            width: 1,
            height: 25,
            color: RuanganStyle.border,
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: () => _showFilter(context),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: Color(0xFFF1F5F9),
                borderRadius: BorderRadius.all(
                  Radius.circular(8),
                ),
              ),
              child: const Icon(
                Icons.tune,
                size: 17,
                color: RuanganStyle.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}