import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/peminjam_controller.dart';
import 'peminjam_item_detail.dart';

class PeminjamCard extends GetView<PeminjamController> {
  final Map<String, dynamic> peminjam;

  const PeminjamCard({super.key, required this.peminjam});

  bool get _isLate => (peminjam['terlambat'] as int) > 0;

  bool get _isReturned => peminjam['status'] == 'Dikembalikan';

  String get _id => peminjam['id'].toString();

  List<dynamic> get _alat => peminjam['alat'] as List<dynamic>;

  Color get _statusColor {
    if (_isLate) return const Color(0xFFBE123C);
    if (_isReturned) return const Color(0xFF047857);
    return const Color(0xFFB45309);
  }

  Color get _statusBackground {
    if (_isLate) return const Color(0xFFFFF1F2);
    if (_isReturned) return const Color(0xFFECFDF5);
    return const Color(0xFFFFFBEB);
  }

  Color get _statusBorder {
    if (_isLate) return const Color(0xFFFDA4AF);
    if (_isReturned) return const Color(0xFFA7F3D0);
    return const Color(0xFFFDE68A);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _isLate ? const Color(0xE5FECDD3) : const Color(0xCCE2E8F0),
          width: _isLate ? 2 : 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildIdentity(),
          const SizedBox(height: 12),
          _buildSummary(),
          const SizedBox(height: 12),
          _buildActions(),
          Obx(() {
            final isExpanded = controller.isExpanded(_id);

            return AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: isExpanded && _alat.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 4),
                      child: Column(
                        children: _alat.map((item) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: PeminjamItemDetail(
                              item: Map<String, dynamic>.from(item),
                            ),
                          );
                        }).toList(),
                      ),
                    )
                  : const SizedBox(width: double.infinity, height: 0),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildIdentity() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(peminjam['warna'] as int),
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0C000000),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Text(
            peminjam['inisial'].toString(),
            style: const TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                peminjam['nama'].toString(),
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 14,
                  height: 1.25,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                peminjam['identitas'].toString().startsWith('NIM:')
                    ? peminjam['identitas'].toString()
                    : 'NIP: ${peminjam['identitas']}',
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 10,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF94A3B8),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                peminjam['pekerjaan'].toString(),
                style: TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 11,
                  height: 1.25,
                  fontWeight: FontWeight.w600,
                  color: _isLate
                      ? const Color(0xFFDC2626)
                      : _isReturned
                      ? const Color(0xFF0D9488)
                      : const Color(0xFF2563EB),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(
                color: _statusBackground,
                border: Border.all(color: _statusBorder),
                borderRadius: BorderRadius.circular(9999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isLate) ...[
                    const Text('⚠️', style: TextStyle(fontSize: 10)),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    peminjam['statusLabel'].toString(),
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: _statusColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(9999),
              ),
              child: Text(
                '${peminjam['jumlahAlat']} Unit Alat',
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF475569),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _summaryItem(
              label: '${peminjam['terlambat']} Terlambat',
              color: _isLate
                  ? const Color(0xFFBE123C)
                  : const Color(0xFF64748B),
              background: _isLate
                  ? const Color(0xFFFFF1F2)
                  : Colors.transparent,
              border: _isLate ? const Color(0xFFFECDD3) : Colors.transparent,
              dotColor: _isLate
                  ? const Color(0xFFF43F5E)
                  : const Color(0xFF94A3B8),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _summaryItem(
              label: '${peminjam['dipinjam']} Dipinjam',
              color: (peminjam['dipinjam'] as int) > 0
                  ? const Color(0xFF92400E)
                  : const Color(0xFF64748B),
              background: (peminjam['dipinjam'] as int) > 0
                  ? const Color(0xFFFFFBEB)
                  : Colors.transparent,
              border: (peminjam['dipinjam'] as int) > 0
                  ? const Color(0xFFFDE68A)
                  : Colors.transparent,
              dotColor: const Color(0xFFF59E0B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryItem({
    required String label,
    required Color color,
    required Color background,
    required Color border,
    required Color dotColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(8),
        boxShadow: background == Colors.transparent
            ? null
            : const [
                BoxShadow(
                  color: Color(0x0C000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 38,
              child: ElevatedButton(
                onPressed: _isReturned
                    ? null
                    : () {
                        if (_isLate) {
                          controller.kirimPeringatan(
                            peminjam['nama'].toString(),
                          );
                        } else {
                          controller.kembalikanBarang(
                            peminjam['nama'].toString(),
                          );
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isLate
                      ? const Color(0xFFE11D48)
                      : const Color(0xFF00897B),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: const Color(0xFF059669),
                  disabledForegroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _isLate
                            ? Icons.notifications_active_outlined
                            : _isReturned
                            ? Icons.check_circle_outline
                            : Icons.assignment_return_outlined,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _isLate
                            ? 'Kirim Peringatan'
                            : _isReturned
                            ? 'Dikembalikan'
                            : 'Kembalikan',
                        style: const TextStyle(
                          fontFamily: 'Plus Jakarta Sans',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Obx(() {
              final isExpanded = controller.isExpanded(_id);

              return SizedBox(
                height: 38,
                child: OutlinedButton(
                  onPressed: () => controller.toggleExpanded(_id),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF334155),
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 7),
                    side: const BorderSide(color: Color(0xFFCBD5E1)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          isExpanded
                              ? 'Tutup Rincian'
                              : 'Rincian (${peminjam['jumlahAlat']} Alat)',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      AnimatedRotation(
                        turns: isExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 250),
                        child: const Icon(Icons.keyboard_arrow_down, size: 16),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
