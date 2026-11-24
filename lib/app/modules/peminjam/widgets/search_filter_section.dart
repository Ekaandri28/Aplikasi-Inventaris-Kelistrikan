import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/peminjam_controller.dart';
import '../styles/peminjam_style.dart';

class SearchFilterSection extends GetView<PeminjamController> {
  const SearchFilterSection({super.key});

  void _showFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: PeminjamStyle.white,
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
                'Filter Peminjaman',
                style: PeminjamStyle.sectionTitle,
              ),
              const SizedBox(height: 16),
              ...controller.filters.map(
                (filter) => Obx(
                  () => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      filter,
                      style: const TextStyle(fontSize: 13),
                    ),
                    trailing: controller.selectedFilter.value == filter
                        ? const Icon(
                            Icons.check_circle,
                            color: PeminjamStyle.primary,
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
      decoration: PeminjamStyle.searchDecoration,
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: 19,
            color: PeminjamStyle.textMuted,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              onChanged: controller.updateSearch,
              style: const TextStyle(
                fontSize: 12,
                color: PeminjamStyle.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Cari nama peminjam, NIP/NIM, atau alat',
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
          Container(
            width: 1,
            height: 25,
            color: PeminjamStyle.border,
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: () => _showFilter(context),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.tune,
                size: 17,
                color: PeminjamStyle.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}