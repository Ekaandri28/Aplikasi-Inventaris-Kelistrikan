import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';

import '../controllers/formulir_peminjaman_controller.dart';
import '../styles/formulir_peminjaman_style.dart';

class FormulirPeminjamanView extends GetView<FormulirPeminjamanController> {
  const FormulirPeminjamanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FormulirPeminjamanStyle.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildIdentitasFormulir(),
                    const SizedBox(height: 14),
                    _buildDataPemohon(),
                    const SizedBox(height: 14),
                    _buildDaftarAlat(),
                    const SizedBox(height: 14),
                    _buildJadwalPeminjaman(context),
                    const SizedBox(height: 14),
                    _buildKeperluan(),
                    const SizedBox(height: 14),
                    _buildPaktaIntegritas(),
                    const SizedBox(height: 14),
                    _buildTandaTangan(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            _buildBottomAction(),
          ],
        ),
      ),
    );
  }

  // HEADER

  Widget _buildHeader() {
    return Container(
      height: 64,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(color: FormulirPeminjamanStyle.primary),
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 23,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            tooltip: 'Kembali',
          ),
          const SizedBox(width: 8),
          const Text(
            'Formulir Peminjaman',
            style: FormulirPeminjamanStyle.headerTitle,
          ),
        ],
      ),
    );
  }

  // IDENTITAS FORMULIR

  Widget _buildIdentitasFormulir() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: FormulirPeminjamanStyle.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.verified_rounded,
                size: 15,
                color: FormulirPeminjamanStyle.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'FORMULIR PEMINJAMAN RESMI',
                  style: FormulirPeminjamanStyle.badgeText.copyWith(
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: FormulirPeminjamanStyle.orangeBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Draft Siap TTD',
                  style: FormulirPeminjamanStyle.statusText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Nomor Formulir', style: FormulirPeminjamanStyle.label),
          const SizedBox(height: 5),
          Text(
            controller.nomorFormulir,
            style: FormulirPeminjamanStyle.formId.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 15),
          const Divider(height: 1, color: FormulirPeminjamanStyle.border),
          const SizedBox(height: 13),
          const Text(
            'Institusi Penyelenggara',
            style: FormulirPeminjamanStyle.label,
          ),
          const SizedBox(height: 5),
          const Text(
            'BBPPMPV BMTI • Kemendikdasmen RI',
            style: FormulirPeminjamanStyle.value,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.calendar_today_rounded,
                size: 13,
                color: FormulirPeminjamanStyle.textMuted,
              ),
              const SizedBox(width: 7),
              Text(
                'Dibuat ${controller.formatTanggal(DateTime.now())}',
                style: FormulirPeminjamanStyle.caption,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // DATA PEMOHON - READ ONLY

  Widget _buildDataPemohon() {
    return _sectionCard(
      title: 'Data Pemohon Alat',
      icon: Icons.person_outline_rounded,
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: FormulirPeminjamanStyle.innerCardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Nama Lengkap & ID'),
            const SizedBox(height: 10),
            _buildReadOnlyIdentity(
              icon: Icons.person_outline_rounded,
              label: 'Nama Lengkap',
              value: controller.namaPemohon.value,
            ),
            const SizedBox(height: 9),
            _buildReadOnlyIdentity(
              icon: Icons.badge_outlined,
              label: 'ID',
              value: controller.idPemohon.value,
            ),
            const SizedBox(height: 9),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  size: 13,
                  color: FormulirPeminjamanStyle.textMuted,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    'Data pemohon diambil dari profil pengguna '
                    'dan tidak dapat diubah melalui formulir ini.',
                    style: FormulirPeminjamanStyle.caption,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReadOnlyIdentity({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: FormulirPeminjamanStyle.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 17, color: FormulirPeminjamanStyle.primary),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: FormulirPeminjamanStyle.caption.copyWith(fontSize: 10),
                ),
                const SizedBox(height: 3),
                Text(value, style: FormulirPeminjamanStyle.inputText),
              ],
            ),
          ),
          const Icon(
            Icons.lock_outline_rounded,
            size: 14,
            color: FormulirPeminjamanStyle.textMuted,
          ),
        ],
      ),
    );
  }

  // DAFTAR ALAT - ACCORDION

  Widget _buildDaftarAlat() {
    return Obx(() {
      final terbuka = controller.daftarAlatTerbuka.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: FormulirPeminjamanStyle.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: controller.toggleDaftarAlat,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    const Icon(
                      Icons.inventory_2_outlined,
                      size: 18,
                      color: FormulirPeminjamanStyle.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Daftar Alat Dipinjam',
                        style: FormulirPeminjamanStyle.sectionTitle,
                      ),
                    ),
                    _smallBadge(
                      '${controller.jumlahBarang} Item Terpilih',
                      background: FormulirPeminjamanStyle.blueBadge,
                    ),
                    const SizedBox(width: 7),
                    AnimatedRotation(
                      turns: terbuka ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 21,
                        color: FormulirPeminjamanStyle.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: terbuka
                  ? Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: _buildIsiDaftarAlat(),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildIsiDaftarAlat() {
    if (controller.daftarBarang.isEmpty) {
      return _emptyState(
        'Belum ada barang yang dipilih.',
        Icons.inventory_2_outlined,
      );
    }

    return Column(
      children: List.generate(controller.daftarBarang.length, (index) {
        final barang = controller.daftarBarang[index];

        final nama = controller.teks(
          barang['namaBarang'] ?? barang['nama'],
          'Barang tanpa nama',
        );

        final kode = controller.teks(barang['kodeBarang'] ?? barang['sku']);

        final status = controller.teks(barang['status'], 'READY');

        final lemari = controller.teks(barang['lemari'], '');
        final rak = controller.teks(barang['rak'], '');

        final lokasi = controller.teks(
          barang['lokasi'],
          [if (lemari.isNotEmpty) lemari, if (rak.isNotEmpty) rak].join(' / '),
        );

        return Padding(
          padding: EdgeInsets.only(
            bottom: index == controller.daftarBarang.length - 1 ? 0 : 10,
          ),
          child: _buildItemBarang(
            nama: nama,
            kode: kode,
            status: status,
            lokasi: lokasi,
          ),
        );
      }),
    );
  }

  Widget _buildItemBarang({
    required String nama,
    required String kode,
    required String status,
    required String lokasi,
  }) {
    final siapPakai =
        status.toUpperCase() == 'READY' || status.toUpperCase() == 'TERSEDIA';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: FormulirPeminjamanStyle.innerCardDecoration,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFE3E8FF),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.electrical_services_rounded,
              color: FormulirPeminjamanStyle.primary,
              size: 21,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nama, style: FormulirPeminjamanStyle.itemName),
                const SizedBox(height: 4),
                Text('SKU: $kode', style: FormulirPeminjamanStyle.itemCode),
                const SizedBox(height: 7),
                Wrap(
                  spacing: 8,
                  runSpacing: 5,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: siapPakai
                            ? const Color(0xFFE0F7EF)
                            : const Color(0xFFFFF1D6),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        siapPakai ? 'Siap Pakai' : status,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: siapPakai
                              ? const Color(0xFF087A55)
                              : FormulirPeminjamanStyle.orangeText,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 11,
                          color: FormulirPeminjamanStyle.textMuted,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          lokasi,
                          style: FormulirPeminjamanStyle.itemLocation,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // JADWAL PEMINJAMAN

  Widget _buildJadwalPeminjaman(BuildContext context) {
    return _sectionCard(
      title: 'Jadwal & Waktu Pinjam',
      icon: Icons.calendar_month_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel('Mulai Peminjaman'),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Obx(
                  () => _dateTimeField(
                    icon: Icons.calendar_today_outlined,
                    value: controller.formatTanggal(
                      controller.tanggalMulai.value,
                    ),
                    onTap: () => controller.pilihTanggalMulai(context),
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Obx(
                  () => _dateTimeField(
                    icon: Icons.access_time_rounded,
                    value: controller.formatWaktu(controller.waktuMulai.value),
                    onTap: () => controller.pilihWaktuMulai(context),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          Row(
            children: [
              Expanded(child: _buildLabel('Batas Pengembalian')),
              _smallBadge(
                'Maks. 16:00 WIB',
                background: const Color(0xFFFFF1D6),
                textColor: FormulirPeminjamanStyle.orangeText,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Obx(
                  () => _dateTimeField(
                    icon: Icons.calendar_today_outlined,
                    value: controller.formatTanggal(
                      controller.tanggalKembali.value,
                    ),
                    onTap: () => controller.pilihTanggalKembali(context),
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Obx(
                  () => _dateTimeField(
                    icon: Icons.access_time_rounded,
                    value: controller.formatWaktu(
                      controller.waktuKembali.value,
                    ),
                    onTap: () => controller.pilihWaktuKembali(context),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          const Text(
            'Jadwal pengembalian mengikuti ketentuan operasional '
            'laboratorium.',
            style: FormulirPeminjamanStyle.caption,
          ),
        ],
      ),
    );
  }

  Widget _dateTimeField({
    required IconData icon,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        constraints: const BoxConstraints(minHeight: 43),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 11),
        decoration: FormulirPeminjamanStyle.fieldDecoration,
        child: Row(
          children: [
            Icon(icon, size: 14, color: FormulirPeminjamanStyle.primary),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FormulirPeminjamanStyle.smallValue.copyWith(
                  fontSize: 10,
                  color: FormulirPeminjamanStyle.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // KEPERLUAN

  Widget _buildKeperluan() {
    return _sectionCard(
      title: 'Keperluan Pemakaian',
      icon: Icons.description_outlined,
      trailing: _smallBadge(
        'Wajib diisi',
        background: const Color(0xFFFFF1D6),
        textColor: FormulirPeminjamanStyle.orangeText,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel('Rincian Tujuan / Agenda Praktikum'),
          const SizedBox(height: 8),
          TextField(
            controller: controller.keperluanController,
            minLines: 4,
            maxLines: 6,
            textCapitalization: TextCapitalization.sentences,
            style: FormulirPeminjamanStyle.inputText,
            decoration: InputDecoration(
              hintText:
                  'Contoh: Praktik Uji Sertifikasi & Kalibrasi Panel '
                  'Daya Listrik',
              hintStyle: FormulirPeminjamanStyle.caption.copyWith(
                color: FormulirPeminjamanStyle.textMuted,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: FormulirPeminjamanStyle.border,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: FormulirPeminjamanStyle.border,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: FormulirPeminjamanStyle.primary,
                  width: 1.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PAKTA INTEGRITAS

  Widget _buildPaktaIntegritas() {
    return Obx(() {
      final terbuka = controller.paktaIntegritasTerbuka.value;

      return Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: FormulirPeminjamanStyle.paktaBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: FormulirPeminjamanStyle.paktaBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER ACCORDION
            Material(
              color: FormulirPeminjamanStyle.paktaHeaderBackground,
              child: InkWell(
                onTap: controller.togglePaktaIntegritas,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.gpp_good_outlined,
                        color: FormulirPeminjamanStyle.paktaAccent,
                        size: 20,
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          'Pakta Integritas & Tanggung Jawab',
                          style: FormulirPeminjamanStyle.cardTitle.copyWith(
                            fontSize: 13,
                            color: FormulirPeminjamanStyle.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      AnimatedRotation(
                        turns: terbuka ? 0.5 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 23,
                          color: FormulirPeminjamanStyle.paktaAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ISI ACCORDION
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: terbuka
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 1,
                            color: FormulirPeminjamanStyle.paktaBorder,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Dengan mengajukan berkas ini, pemohon '
                            'menyatakan bertanggung jawab penuh atas '
                            'pemeliharaan instrumen, keselamatan '
                            'pengoperasian bengkel, serta wajib '
                            'mengembalikan seluruh kelengkapan alat '
                            'tepat waktu sesuai SOP Laboratorium '
                            'BBPPMPV BMTI.',
                            style: TextStyle(
                              fontFamily: 'Plus Jakarta Sans',
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 1.63,
                              color: FormulirPeminjamanStyle.paktaText,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity, height: 0),
            ),
          ],
        ),
      );
    });
  }

  // TANDA TANGAN

  // TANDA TANGAN ELEKTRONIK

  Widget _buildTandaTangan() {
    return _sectionCard(
      title: 'Tanda Tangan Elektrik',
      icon: Icons.draw_outlined,
      child: Obx(() {
        final tersimpan = controller.tandaTanganTersimpan.value;
        final png = controller.tandaTanganPng.value;

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: FormulirPeminjamanStyle.border),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F172A).withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER & STATUS
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Tanda Tangan Elektrik',
                      style: FormulirPeminjamanStyle.sectionTitle.copyWith(
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: tersimpan
                          ? const Color(0xFFD1FAE5)
                          : const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: tersimpan
                                ? const Color(0xFF047857)
                                : const Color(0xFF64748B),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          tersimpan ? 'TTD TERSIMPAN' : 'BELUM DITANDA',
                          style: const TextStyle(
                            color: Color(0xFF334155),
                            fontFamily: 'Inter',
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // SIGNATURE PAD / HASIL TANDA TANGAN
              Container(
                width: double.infinity,
                height: 160,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F3FF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFD9DCEB)),
                ),
                child: Stack(
                  children: [
                    // Garis panduan canvas
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(
                              3,
                              (_) => Container(
                                width: double.infinity,
                                height: 1,
                                color: const Color(0xFFC7C4D7)
                                    .withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Canvas tanda tangan
                    if (!tersimpan)
                      Signature(
                        controller: controller.signatureController,
                        backgroundColor: Colors.transparent,
                      ),

                    // Hasil tanda tangan yang sudah disimpan
                    if (tersimpan && png != null)
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Image.memory(
                            png,
                            fit: BoxFit.contain,
                            gaplessPlayback: true,
                          ),
                        ),
                      ),

                    // ID tanda tangan
                    Positioned(
                      right: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'ID: ${controller.nomorFormulir}',
                          style: const TextStyle(
                            color: Color(0xFF464555),
                            fontFamily: 'Inter',
                            fontSize: 8,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    // Hint sebelum tanda tangan
                    if (!tersimpan && controller.signatureController.isEmpty)
                      const Center(
                        child: IgnorePointer(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.draw_rounded,
                                size: 27,
                                color: Color(0xFF9CA3AF),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'Bubuhkan tanda tangan di area ini',
                                style: TextStyle(
                                  color: Color(0xFF6B7280),
                                  fontFamily: 'Inter',
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // IDENTITAS PEMOHON & TOMBOL ULANGI
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.namaPemohon.value,
                          style: FormulirPeminjamanStyle.value.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Pemohon Peminjaman',
                          style: FormulirPeminjamanStyle.caption.copyWith(
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'ID: ${controller.idPemohon.value}',
                          style: FormulirPeminjamanStyle.caption.copyWith(
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: controller.pengajuanBerhasil.value
                        ? null
                        : controller.ulangiTandaTangan,
                    icon: const Icon(Icons.refresh_rounded, size: 15),
                    label: const Text(
                      'Ulangi',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF334155),
                      backgroundColor: const Color(0xFFEAEDFF),
                      side: BorderSide.none,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // BUTTON SIMPAN TANDA TANGAN
              if (!tersimpan)
                SizedBox(
                  width: double.infinity,
                  height: 43,
                  child: ElevatedButton.icon(
                    onPressed: controller.simpanTandaTangan,
                    icon: const Icon(Icons.save_rounded, size: 17),
                    label: const Text(
                      'Simpan Tanda Tangan',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: FormulirPeminjamanStyle.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),

              if (tersimpan)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F7EF),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFBBE7D0)),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        color: Color(0xFF087A55),
                        size: 16,
                      ),
                      SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          'Tanda tangan berhasil disimpan dan siap '
                          'digunakan pada dokumen peminjaman.',
                          style: TextStyle(
                            color: Color(0xFF087A55),
                            fontFamily: 'Inter',
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 10),

              // DISCLAIMER
              const Text(
                'Tanda tangan ini merupakan tanda tangan elektronik '
                'simulasi untuk formulir peminjaman. Identitas pemohon '
                'dan keabsahan tanda tangan belum diverifikasi secara resmi.',
                style: TextStyle(
                  color: Color(0xFF464555),
                  fontFamily: 'Inter',
                  fontSize: 10,
                  height: 1.5,
                ),
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        );
      }),
    );
  }

  // BOTTOM ACTION

  Widget _buildBottomAction() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 49,
          child: Obx(() {
            final isLoading = controller.sedangMengirim.value;
            final isSuccess = controller.pengajuanBerhasil.value;

            return ElevatedButton.icon(
              onPressed: (isLoading || isSuccess)
                  ? null
                  : controller.kirimPeminjaman,
              icon: isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(
                      isSuccess
                          ? Icons.check_circle_rounded
                          : Icons.send_rounded,
                      size: 17,
                    ),
              label: Text(
                isLoading
                    ? 'Memproses Pengajuan...'
                    : isSuccess
                    ? 'Pengajuan Berhasil'
                    : 'Kirim & Sahkan Peminjaman',
                style: FormulirPeminjamanStyle.buttonText,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: FormulirPeminjamanStyle.primary,
                foregroundColor: Colors.white,
                disabledBackgroundColor: isSuccess
                    ? const Color(0xFF16A34A)
                    : FormulirPeminjamanStyle.primary.withValues(alpha: 0.7),
                disabledForegroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // SHARED WIDGETS

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
    Widget? trailing,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: FormulirPeminjamanStyle.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: FormulirPeminjamanStyle.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title, style: FormulirPeminjamanStyle.sectionTitle),
              ),
              ...?trailing == null ? null : [trailing],
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: FormulirPeminjamanStyle.label.copyWith(fontSize: 11),
    );
  }

  Widget _smallBadge(
    String text, {
    required Color background,
    Color textColor = FormulirPeminjamanStyle.primary,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: FormulirPeminjamanStyle.badgeText.copyWith(
          color: textColor,
          fontSize: 9,
        ),
      ),
    );
  }

  Widget _emptyState(String message, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 25),
      decoration: FormulirPeminjamanStyle.innerCardDecoration,
      child: Column(
        children: [
          Icon(icon, size: 28, color: FormulirPeminjamanStyle.textMuted),
          const SizedBox(height: 8),
          Text(message, style: FormulirPeminjamanStyle.caption),
        ],
      ),
    );
  }
}
