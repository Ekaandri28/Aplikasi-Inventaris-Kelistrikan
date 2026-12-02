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
          // STATUS BAR
          SizedBox(height: MediaQuery.of(context).padding.top),

          // =========================
          // HEADER IDENTITAS
          // =========================
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // LOGO SEMENTARA
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.electrical_services_rounded,
                  color: HomeStyle.primary,
                  size: 25,
                ),
              ),

              const SizedBox(width: 10),

              // IDENTITAS INSTANSI
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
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

              // AVATAR PROFIL
              Material(
                color: HomeStyle.orange,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => Get.toNamed('/profil'),
                  child: const SizedBox(
                    width: 38,
                    height: 38,
                    child: Icon(
                      Icons.person_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // =========================
          // INFORMASI PENGGUNA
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

          const SizedBox(height: 8),

          // EMAIL
          Row(
            children: [
              const Icon(
                Icons.email_outlined,
                size: 13,
                color: HomeStyle.mintLight,
              ),
              const SizedBox(width: 6),
              Text(
                'Email belum terhubung',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: HomeStyle.mintLight,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // SUBTITLE APLIKASI
          const Text(
            'Sistem Inventaris Peralatan Kelistrikan',
            style: HomeStyle.applicationSubtitle,
          ),

          const SizedBox(height: 20),

          // =========================
          // PANEL PENGELOLAAN
          // =========================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: HomeStyle.primaryDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0x330D9488),
                width: 1,
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.dashboard_customize_rounded,
                  size: 16,
                  color: HomeStyle.mintLight,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Panel Pengelolaan Inventaris',
                    style: TextStyle(
                      color: HomeStyle.mintLight,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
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
