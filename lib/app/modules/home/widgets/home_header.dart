
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../styles/home_style.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: HomeStyle.headerPadding,
      decoration: const BoxDecoration(
        color: HomeStyle.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ruang untuk status bar HP
          SizedBox(
            height: MediaQuery.of(context).padding.top,
          ),

          // =========================
          // INSTITUTION HEADER
          // =========================
          Row(
            children: [
              // Logo sementara
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.electrical_services_rounded,
                  color: HomeStyle.primary,
                  size: 25,
                ),
              ),

              const SizedBox(width: 10),

              // Nama instansi
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BBPPMPV BMTI',
                      style: HomeStyle.institutionTitle,
                    ),
                    SizedBox(height: 3),
                    Text(
                      'KEMENDIKDASMEN',
                      style: HomeStyle.institutionSubtitle,
                    ),
                  ],
                ),
              ),

              // Profile button
              Material(
                color: HomeStyle.orange,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {
                    Get.toNamed('/profil');
                  },
                  child: const SizedBox(
                    width: 42,
                    height: 42,
                    child: Icon(
                      Icons.person_rounded,
                      color: Colors.white,
                      size: 23,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // =========================
          // WELCOME
          // =========================
          const Text(
            'Selamat Datang!',
            style: HomeStyle.welcomeText,
          ),

          const SizedBox(height: 4),

          const Text(
            'Eka',
            style: HomeStyle.userName,
          ),

          const SizedBox(height: 5),

          const Text(
            'Sistem Inventaris Peralatan Kelistrikan',
            style: HomeStyle.applicationSubtitle,
          ),

          const SizedBox(height: 22),

          // =========================
          // MANAGEMENT PANEL
          // =========================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: HomeStyle.primaryDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF327D70),
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.dashboard_customize_rounded,
                  size: 19,
                  color: HomeStyle.mint,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Panel Pengelolaan Inventaris',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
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
}
