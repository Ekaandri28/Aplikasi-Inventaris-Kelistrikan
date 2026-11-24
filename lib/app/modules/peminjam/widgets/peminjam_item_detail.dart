import 'package:flutter/material.dart';

class PeminjamItemDetail extends StatelessWidget {
  final Map<String, dynamic> item;

  const PeminjamItemDetail({
    super.key,
    required this.item,
  });

  String get _jenis => item['jenis']?.toString() ?? 'aktif';

  Color get _iconBackground {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFFFE4E6);
      case 'aktifMint':
        return const Color(0xFFCCFBF1);
      case 'kembali':
        return const Color(0xFFD1FAE5);
      default:
        return const Color(0xFFE0F2FE);
    }
  }

  Color get _cardBackground {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFFFFAFB);
      case 'kembali':
        return const Color(0xFFFAFFFD);
      default:
        return const Color(0xFFFBFDFF);
    }
  }

  Color get _borderColor {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFFECDD3);
      case 'kembali':
        return const Color(0xCCA7F3D0);
      default:
        return const Color(0xFFE0F2FE);
    }
  }

  Color get _codeBackground {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFFFF1F2);
      case 'aktifMint':
        return const Color(0xFFF0FDFA);
      case 'kembali':
        return const Color(0xFFECFDF5);
      default:
        return const Color(0xFFF0F9FF);
    }
  }

  Color get _codeBorder {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFFECDD3);
      case 'aktifMint':
        return const Color(0xFF99F6E4);
      case 'kembali':
        return const Color(0xFFA7F3D0);
      default:
        return const Color(0xFFBAE6FD);
    }
  }

  Color get _codeColor {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFE11D48);
      case 'aktifMint':
        return const Color(0xFF0F766E);
      case 'kembali':
        return const Color(0xFF047857);
      default:
        return const Color(0xFF0284C7);
    }
  }

  Color get _statusBackground {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFFFF1F2);
      case 'kembali':
        return const Color(0xFFECFDF5);
      default:
        return const Color(0xFFFFFBEB);
    }
  }

  Color get _statusBorder {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFFECDD3);
      case 'kembali':
        return const Color(0xFFA7F3D0);
      default:
        return const Color(0xFFFDE68A);
    }
  }

  Color get _statusColor {
    switch (_jenis) {
      case 'terlambat':
        return const Color(0xFFBE123C);
      case 'kembali':
        return const Color(0xFF047857);
      default:
        return const Color(0xFFB45309);
    }
  }

  IconData get _itemIcon {
    final nama = item['nama'].toString().toLowerCase();

    if (nama.contains('megger')) {
      return Icons.electrical_services_outlined;
    }

    if (nama.contains('tang')) {
      return Icons.handyman_outlined;
    }

    if (nama.contains('oscilloscope')) {
      return Icons.monitor_outlined;
    }

    if (nama.contains('sanwa')) {
      return Icons.speed_outlined;
    }

    return Icons.electrical_services_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // BARIS PERTAMA: IKON, NAMA, DAN KODE BARANG
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: _iconBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _itemIcon,
                  size: 14,
                  color: _codeColor,
                ),
              ),
              const SizedBox(width: 8),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    item['nama'].toString(),
                    style: const TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 12,
                      height: 1.33,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 6),

              // KOLOM KANAN: KODE DAN STATUS
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // KODE BARANG
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: _codeBackground,
                      border: Border.all(color: _codeBorder),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      item['kode'].toString(),
                      style: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 9,
                        height: 1.5,
                        letterSpacing: 0.2,
                        fontWeight: FontWeight.w600,
                        color: _codeColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  // STATUS TEPAT DI BAWAH KODE BARANG
                  _buildStatus(),
                ],
              ),
            ],
          ),

          const SizedBox(height: 7),

          // BARIS KEDUA: TANGGAL BATAS / PENGEMBALIAN
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              item['tanggal'].toString(),
              style: const TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 10,
                height: 1.5,
                fontWeight: FontWeight.w400,
                color: Color(0xFF64748B),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatus() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: _statusBackground,
        border: Border.all(color: _statusBorder),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_jenis == 'aktif' || _jenis == 'aktifMint') ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: _statusColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
          ],

          if (_jenis == 'terlambat') ...[
            const Text(
              '⚠️',
              style: TextStyle(fontSize: 9),
            ),
            const SizedBox(width: 4),
          ],

          Text(
            item['status'].toString(),
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 9,
              height: 1.5,
              fontWeight: FontWeight.w600,
              color: _statusColor,
            ),
          ),
        ],
      ),
    );
  }
}