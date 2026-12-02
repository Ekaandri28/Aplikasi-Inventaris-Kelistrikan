import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/profil_controller.dart';
import '../styles/profil_style.dart';

class ProfilView extends GetView<ProfilController> {
  const ProfilView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProfilStyle.background,
      appBar: AppBar(
        backgroundColor: ProfilStyle.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text('Profil Saya', style: ProfilStyle.appBarTitle),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 22),

            _buildSectionTitle('INFORMASI AKUN'),
            const SizedBox(height: 10),
            _buildAccountCard(),

            const SizedBox(height: 22),

            _buildSectionTitle('INFORMASI INSTANSI'),
            const SizedBox(height: 10),
            _buildInstitutionCard(),

            const SizedBox(height: 22),

            _buildSectionTitle('TENTANG APLIKASI'),
            const SizedBox(height: 10),
            _buildAboutCard(),

            const SizedBox(height: 24),

            _buildLogoutButton(),

            const SizedBox(height: 22),

            const Text(
              'Electrical Inventory • Versi 1.0.0',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ProfilStyle.muted,
                fontSize: 10,
                fontWeight: FontWeight.w500,
                fontFamily: 'Plus Jakarta Sans',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // PROFILE HEADER
  // ==========================================

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [ProfilStyle.primary, ProfilStyle.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.all(Radius.circular(22)),
        boxShadow: [
          BoxShadow(
            color: Color(0x260D9488),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF99F6E4), width: 3),
            ),
            child: const Center(
              child: Icon(
                Icons.person_rounded,
                color: ProfilStyle.primary,
                size: 45,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Text(controller.namaPengguna, style: ProfilStyle.name),

          const SizedBox(height: 5),

          Text(controller.jabatan, style: ProfilStyle.subtitleWhite),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline_rounded, size: 13, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  'Akun belum terhubung',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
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

  // ==========================================
  // SECTION TITLE
  // ==========================================

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: ProfilStyle.sectionTitle.copyWith(letterSpacing: 0.6),
    );
  }

  // ==========================================
  // ACCOUNT CARD
  // ==========================================

  Widget _buildAccountCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ProfilStyle.cardDecoration,
      child: Column(
        children: [
          _buildInfoRow(
            icon: Icons.person_outline_rounded,
            label: 'Nama Pengguna',
            value: controller.namaPengguna,
          ),
          _buildDivider(),
          _buildInfoRow(
            icon: Icons.email_outlined,
            label: 'Alamat Email',
            value: controller.email,
          ),
          _buildDivider(),
          _buildInfoRow(
            icon: Icons.badge_outlined,
            label: 'Jabatan',
            value: controller.jabatan,
          ),
          _buildDivider(),
          _buildInfoRow(
            icon: Icons.login_rounded,
            label: 'Metode Login',
            value: 'Google (Simulasi)',
          ),
        ],
      ),
    );
  }

  // ==========================================
  // INSTITUTION CARD
  // ==========================================

  Widget _buildInstitutionCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ProfilStyle.cardDecoration,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFCCFBF1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.account_balance_rounded,
                  color: ProfilStyle.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(controller.namaInstansi, style: ProfilStyle.value),
                    const SizedBox(height: 4),
                    Text(controller.kementerian, style: ProfilStyle.label),
                  ],
                ),
              ),
              const Icon(
                Icons.verified_rounded,
                color: ProfilStyle.primary,
                size: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // ABOUT CARD
  // ==========================================

  Widget _buildAboutCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ProfilStyle.cardDecoration,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFCCFBF1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.electrical_services_rounded,
                  color: ProfilStyle.primary,
                  size: 25,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(controller.namaAplikasi, style: ProfilStyle.value),
                    const SizedBox(height: 4),
                    Text(
                      controller.deskripsiAplikasi,
                      style: ProfilStyle.label,
                    ),
                  ],
                ),
              ),
            ],
          ),
          _buildDivider(),
          _buildInfoRow(
            icon: Icons.info_outline_rounded,
            label: 'Versi Aplikasi',
            value: controller.versiAplikasi,
          ),
        ],
      ),
    );
  }

  // ==========================================
  // INFORMATION ROW
  // ==========================================

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 19, color: ProfilStyle.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: ProfilStyle.label),
                const SizedBox(height: 4),
                Text(value, style: ProfilStyle.value),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, thickness: 1, color: ProfilStyle.border);
  }

  // ==========================================
  // LOGOUT BUTTON
  // ==========================================

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        onPressed: _showLogoutConfirmation,
        icon: const Icon(Icons.logout_rounded, size: 19),
        label: const Text(
          'Keluar dari Aplikasi',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            fontFamily: 'Plus Jakarta Sans',
          ),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: ProfilStyle.red,
          backgroundColor: ProfilStyle.redBackground,
          side: const BorderSide(color: Color(0xFFFECDD3)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // LOGOUT CONFIRMATION
  // ==========================================

  void _showLogoutConfirmation() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Keluar dari Aplikasi?',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            fontFamily: 'Plus Jakarta Sans',
          ),
        ),
        content: const Text(
          'Apakah Anda yakin ingin keluar dan kembali ke halaman login?',
          style: TextStyle(
            fontSize: 12,
            height: 1.5,
            color: ProfilStyle.subtitle,
            fontFamily: 'Plus Jakarta Sans',
          ),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text(
              'Batal',
              style: TextStyle(
                color: ProfilStyle.subtitle,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: controller.logout,
            style: ElevatedButton.styleFrom(
              backgroundColor: ProfilStyle.red,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Ya, Keluar'),
          ),
        ],
      ),
    );
  }
}
