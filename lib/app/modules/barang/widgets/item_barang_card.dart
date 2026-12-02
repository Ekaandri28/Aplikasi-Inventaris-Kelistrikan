import 'package:flutter/material.dart';

import '../styles/barang_style.dart';

class ItemBarangCard extends StatefulWidget {
  const ItemBarangCard({
    super.key,
    this.kodeBarang = 'FLK-87V-001',
    this.namaBarang = 'Fluke 87V Industrial Multimeter',
    this.status = 'READY',
    this.ruangan,
    this.lemari,
    this.rak,
    this.image,
    this.onActionPressed,
    this.onLocationPressed,
    this.spesifikasi = const [],
    this.namaPeminjam,
    this.jabatanPeminjam,
    this.inisialPeminjam,
    this.batasPengembalian,
  });

  final String kodeBarang;
  final String namaBarang;
  final String status;
  final String? ruangan;
  final String? lemari;
  final String? rak;
  final ImageProvider? image;
  final VoidCallback? onActionPressed;
  final VoidCallback? onLocationPressed;

  final List<Map<String, String>> spesifikasi;
  final String? namaPeminjam;
  final String? jabatanPeminjam;
  final String? inisialPeminjam;
  final String? batasPengembalian;

  @override
  State<ItemBarangCard> createState() => _ItemBarangCardState();
}

class _ItemBarangCardState extends State<ItemBarangCard> {
  bool _isExpanded = true;

  bool get _isReady => widget.status.toUpperCase() == 'READY';

  bool get _isBorrowed => widget.status.toUpperCase() == 'DIPINJAM';

  bool get _isMaintenance => widget.status.toUpperCase() == 'MAINTENANCE';

  bool get _hasLocation =>
      widget.ruangan != null || widget.lemari != null || widget.rak != null;

  // =========================================================
  // SPECIFICATIONS
  // =========================================================

  List<Map<String, String>> get _specifications {
    if (widget.spesifikasi.isNotEmpty) {
      return widget.spesifikasi;
    }

    // Data contoh Kyoritsu sesuai desain Figma sebelumnya.
    if (widget.kodeBarang == 'KYO-2002-002') {
      return [
        {'label': 'Tipe & Fitur:', 'value': 'Tang Ampere Digital, True-RMS'},
        {
          'label': 'Rating Keselamatan:',
          'value': 'CAT IV 600V / CAT III 1000V',
        },
        {'label': 'Rentang Arus AC:', 'value': '2000A AC • Jaw Ø55mm'},
      ];
    }

    return [];
  }

  // =========================================================
  // BORROWER DATA
  // =========================================================

  String? get _borrowerName {
    if (widget.namaPeminjam != null) return widget.namaPeminjam;

    if (widget.kodeBarang == 'KYO-2002-002') {
      return 'Ahmad Rifai';
    }

    return null;
  }

  String? get _borrowerRole {
    if (widget.jabatanPeminjam != null) {
      return widget.jabatanPeminjam;
    }

    if (widget.kodeBarang == 'KYO-2002-002') {
      return 'Teknisi Listrik Maintenance';
    }

    return null;
  }

  String? get _borrowerInitial {
    if (widget.inisialPeminjam != null) {
      return widget.inisialPeminjam;
    }

    if (widget.kodeBarang == 'KYO-2002-002') {
      return 'AR';
    }

    if (_borrowerName != null && _borrowerName!.isNotEmpty) {
      return _borrowerName!
          .trim()
          .split(' ')
          .map((e) => e.isNotEmpty ? e[0] : '')
          .take(2)
          .join()
          .toUpperCase();
    }

    return null;
  }

  String? get _returnDate {
    if (widget.batasPengembalian != null) {
      return widget.batasPengembalian;
    }

    if (widget.kodeBarang == 'KYO-2002-002') {
      return '26 Okt 2024, 16:00 WIB';
    }

    return null;
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(BarangStyle.itemCardPadding),
        decoration: BarangStyle.itemCardDecoration.copyWith(
          border: Border.all(color: BarangStyle.itemBorderColor, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildItemHeader(),

            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: _isExpanded
                  ? _buildExpandedContent()
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // EXPANDED CONTENT
  // =========================================================

  Widget _buildExpandedContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),

        // -----------------------------------------------------
        // READY
        // -----------------------------------------------------
        if (_isReady) ...[
          if (_hasLocation)
            _buildLocationSection()
          else
            _buildUnavailableSection(
              icon: Icons.location_on_outlined,
              title: 'LOKASI PENYIMPANAN',
              message: 'Informasi lokasi penyimpanan belum tersedia.',
            ),

          const SizedBox(height: 12),

          if (_specifications.isNotEmpty)
            _buildSpecificationSection()
          else
            _buildUnavailableSection(
              icon: Icons.memory_outlined,
              title: 'SPESIFIKASI TEKNIS',
              message: 'Informasi spesifikasi barang belum tersedia.',
            ),

          if (widget.lemari != null) ...[
            const SizedBox(height: 12),
            _buildLocationButton(),
          ],
        ],

        // -----------------------------------------------------
        // DIPINJAM
        // -----------------------------------------------------
        if (_isBorrowed) ...[
          // Lokasi
          if (_hasLocation)
            _buildLocationSection()
          else
            _buildUnavailableSection(
              icon: Icons.location_on_outlined,
              title: 'LOKASI PENYIMPANAN',
              message: 'Informasi lokasi barang belum tersedia.',
            ),

          const SizedBox(height: 12),

          // Spesifikasi
          if (_specifications.isNotEmpty)
            _buildSpecificationSection()
          else
            _buildUnavailableSection(
              icon: Icons.memory_outlined,
              title: 'SPESIFIKASI TEKNIS',
              message: 'Informasi spesifikasi barang belum tersedia.',
            ),

          const SizedBox(height: 12),

          // Peminjam
          if (_borrowerName != null)
            _buildBorrowerSection()
          else
            _buildUnavailableSection(
              icon: Icons.person_outline,
              title: 'INFORMASI PEMINJAMAN',
              message: 'Data peminjam belum tersedia.',
            ),

          if (widget.lemari != null) ...[
            const SizedBox(height: 12),
            _buildLocationButton(),
          ],
        ],

        // -----------------------------------------------------
        // MAINTENANCE
        // -----------------------------------------------------
        if (_isMaintenance) ...[
          if (_hasLocation)
            _buildLocationSection()
          else
            _buildUnavailableSection(
              icon: Icons.location_on_outlined,
              title: 'LOKASI PENYIMPANAN',
              message: 'Informasi lokasi barang belum tersedia.',
            ),

          const SizedBox(height: 12),

          _buildMaintenanceSection(),

          if (widget.lemari != null) ...[
            const SizedBox(height: 12),
            _buildLocationButton(),
          ],
        ],

        // -----------------------------------------------------
        // STATUS LAIN
        // -----------------------------------------------------
        if (!_isReady && !_isBorrowed && !_isMaintenance)
          _buildUnavailableSection(
            icon: Icons.info_outline,
            title: 'INFORMASI BARANG',
            message: 'Informasi detail barang belum tersedia.',
          ),
      ],
    );
  }

  // =========================================================
  // ITEM HEADER
  // =========================================================

  Widget _buildItemHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemImage(),
        const SizedBox(width: BarangStyle.itemInfoSpacing),
        Expanded(child: _buildItemInformation()),
        const SizedBox(width: 8),
        _buildItemActions(),
      ],
    );
  }

  // =========================================================
  // IMAGE
  // =========================================================

  Widget _buildItemImage() {
    return Container(
      width: BarangStyle.itemImageSize,
      height: BarangStyle.itemImageSize,
      decoration: BoxDecoration(
        color: BarangStyle.itemLocationBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: BarangStyle.itemBorderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: widget.image != null
          ? Image(
              image: widget.image!,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _buildImagePlaceholder(),
            )
          : _buildImagePlaceholder(),
    );
  }

  Widget _buildImagePlaceholder() {
    return const Center(
      child: Icon(
        Icons.electrical_services_outlined,
        size: 28,
        color: BarangStyle.summarySubtitle,
      ),
    );
  }

  // =========================================================
  // ITEM INFORMATION
  // =========================================================

  Widget _buildItemInformation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.kodeBarang,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: BarangStyle.itemCodeStyle,
        ),
        const SizedBox(height: 3),
        Text(
          widget.namaBarang,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: BarangStyle.itemNameStyle,
        ),
      ],
    );
  }

  // =========================================================
  // ACTION / ACCORDION
  // =========================================================

  Widget _buildItemActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildStatusBadge(),
        const SizedBox(height: 8),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });

              widget.onActionPressed?.call();
            },
            borderRadius: BorderRadius.circular(8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: _isExpanded
                    ? BarangStyle.primary
                    : BarangStyle.filterBackground,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: BarangStyle.filterBorderColor),
              ),
              child: AnimatedRotation(
                turns: _isExpanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 250),
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 20,
                  color: _isExpanded ? Colors.white : BarangStyle.primary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // STATUS BADGE
  // =========================================================

  Widget _buildStatusBadge() {
    late Color background;
    late Color dot;
    late Color text;

    if (_isReady) {
      background = BarangStyle.itemReadyBackground;
      dot = BarangStyle.itemReadyDot;
      text = BarangStyle.itemReadyText;
    } else if (_isBorrowed) {
      background = const Color(0xFFFED7AA);
      dot = const Color(0xFFEA580C);
      text = const Color(0xFFC2410C);
    } else if (_isMaintenance) {
      background = const Color(0xFFFECACA);
      dot = const Color(0xFFEF4444);
      text = const Color(0xFFDC2626);
    } else {
      background = BarangStyle.totalBadgeBackground;
      dot = BarangStyle.summarySubtitle;
      text = BarangStyle.summaryTitle;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 4),
          Text(
            widget.status.toUpperCase(),
            style: BarangStyle.itemReadyStyle.copyWith(color: text),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // LOCATION SECTION
  // =========================================================

  Widget _buildLocationSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BarangStyle.itemLocationDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 16,
                color: BarangStyle.itemLocationTitleColor,
              ),
              const SizedBox(width: 6),
              Text(
                'LOKASI PENYIMPANAN',
                style: BarangStyle.itemLocationHeadingStyle,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.ruangan != null)
                Expanded(
                  child: _buildLocationInfo('Ruangan Lab:', widget.ruangan!),
                ),
              if (widget.ruangan != null &&
                  (widget.lemari != null || widget.rak != null))
                const SizedBox(width: 8),
              if (widget.lemari != null || widget.rak != null)
                Expanded(
                  child: _buildLocationInfo(
                    'Lemari & Rak:',
                    [
                      if (widget.lemari != null) widget.lemari!,
                      if (widget.rak != null) widget.rak!,
                    ].join(' • '),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocationInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: BarangStyle.itemLocationLabelStyle),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: BarangStyle.itemLocationValueStyle,
        ),
      ],
    );
  }

  // =========================================================
  // SPECIFICATION SECTION
  // =========================================================

  Widget _buildSpecificationSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BarangStyle.itemLocationDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.memory_outlined,
                size: 16,
                color: BarangStyle.primary,
              ),
              const SizedBox(width: 7),
              Text(
                'SPESIFIKASI TEKNIS',
                style: BarangStyle.specificationHeadingStyle,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._specifications.asMap().entries.map((entry) {
            final spec = entry.value;
            final isLast = entry.key == _specifications.length - 1;

            return Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    spec['label'] ?? '',
                    style: BarangStyle.specificationLabelStyle,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    spec['value'] ?? '',
                    textAlign: TextAlign.left,
                    softWrap: true,
                    style: BarangStyle.specificationValueStyle,
                  ),
                  if (!isLast) ...[
                    const SizedBox(height: 8),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFE2E8F0),
                    ),
                  ],
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // =========================================================
  // BORROWER SECTION
  // =========================================================

  Widget _buildBorrowerSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFED7AA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'DIPINJAM',
                style: TextStyle(
                  color: Color(0xFFB45309),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.28,
                ),
              ),
              if (_returnDate != null)
                Flexible(
                  child: Text(
                    'Batas: $_returnDate',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Color(0xFFD97706),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xFFFED7AA),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    _borrowerInitial ?? '?',
                    style: const TextStyle(
                      color: Color(0xFF92400E),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _borrowerName ?? 'Belum diketahui',
                      style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (_borrowerRole != null)
                      Text(
                        _borrowerRole!,
                        style: const TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 11,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================================
  // MAINTENANCE SECTION
  // =========================================================

  Widget _buildMaintenanceSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.build_outlined, size: 18, color: Color(0xFFDC2626)),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'INFORMASI MAINTENANCE',
                  style: TextStyle(
                    color: Color(0xFFDC2626),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.28,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Barang sedang berstatus maintenance. '
                  'Detail pemeriksaan dan perbaikan belum tersedia.',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // EMPTY / UNAVAILABLE INFORMATION
  // =========================================================

  Widget _buildUnavailableSection({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BarangStyle.itemLocationDecoration,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: BarangStyle.itemLocationTitleColor),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: BarangStyle.itemLocationHeadingStyle),
                const SizedBox(height: 6),
                Text(
                  message,
                  style: BarangStyle.itemLocationLabelStyle.copyWith(
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // LOCATION BUTTON
  // =========================================================

  Widget _buildLocationButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onLocationPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BarangStyle.itemActionDecoration,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 16,
                color: Colors.white,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Lihat & Menuju ${widget.lemari}',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: BarangStyle.itemActionStyle,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, size: 14, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
