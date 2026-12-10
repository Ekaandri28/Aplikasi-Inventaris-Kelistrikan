import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfPeminjamanService {
  static String _formatTanggal(DateTime tanggal) {
    const bulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    return '${tanggal.day} ${bulan[tanggal.month - 1]} ${tanggal.year}';
  }

  static String _formatWaktu(TimeOfDay waktu) {
    return '${waktu.hour.toString().padLeft(2, '0')}:'
        '${waktu.minute.toString().padLeft(2, '0')} WIB';
  }

  static String _teks(dynamic value, {String fallback = '-'}) {
    if (value == null || value.toString().trim().isEmpty) {
      return fallback;
    }

    return value.toString();
  }

  static Future<Uint8List> generate({
    required String nomorFormulir,
    required String namaPemohon,
    required String idPemohon,
    required List<Map<String, dynamic>> daftarBarang,
    required DateTime tanggalMulai,
    required TimeOfDay waktuMulai,
    required DateTime tanggalKembali,
    required TimeOfDay waktuKembali,
    required String agendaKeperluan,
    required String keperluan,
    required Uint8List tandaTanganPng,
    required DateTime waktuPengajuan,
  }) async {
    final pdf = pw.Document();

    final signatureImage = pw.MemoryImage(tandaTanganPng);
    final logoBytes = (await rootBundle.load('assets/images/logo1.png')).buffer
        .asUint8List();
    final logoImage = pw.MemoryImage(logoBytes);

    final primaryColor = PdfColor.fromHex('#0D9488');
    final darkColor = PdfColor.fromHex('#1E293B');
    final mutedColor = PdfColor.fromHex('#64748B');
    final borderColor = PdfColor.fromHex('#DCE3EA');
    final backgroundColor = PdfColor.fromHex('#F1F5F9');

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        theme: pw.ThemeData.withFont(
          base: pw.Font.helvetica(),
          bold: pw.Font.helveticaBold(),
        ),
        footer: (context) {
          return pw.Container(
            margin: const pw.EdgeInsets.only(top: 16),
            padding: const pw.EdgeInsets.only(top: 8),
            decoration: pw.BoxDecoration(
              border: pw.Border(
                top: pw.BorderSide(color: borderColor, width: 0.7),
              ),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'Dokumen simulasi peminjaman alat',
                  style: pw.TextStyle(color: mutedColor, fontSize: 8),
                ),
                pw.Text(
                  'Halaman ${context.pageNumber} / ${context.pagesCount}',
                  style: pw.TextStyle(color: mutedColor, fontSize: 8),
                ),
              ],
            ),
          );
        },
        build: (context) => [
          // HEADER DOKUMEN
          pw.Container(
            padding: const pw.EdgeInsets.only(bottom: 14),
            decoration: pw.BoxDecoration(
              border: pw.Border(
                bottom: pw.BorderSide(color: primaryColor, width: 2),
              ),
            ),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.center,
              children: [
                pw.Image(
                  logoImage,
                  width: 48,
                  height: 48,
                  fit: pw.BoxFit.contain,
                ),
                pw.SizedBox(width: 12),
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'ELECTRICAL INVENTORY',
                        style: pw.TextStyle(
                          color: darkColor,
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 3),
                      pw.Text(
                        'Sistem Informasi Peminjaman Peralatan',
                        style: pw.TextStyle(color: mutedColor, fontSize: 9),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          pw.SizedBox(height: 22),

          // JUDUL
          pw.Center(
            child: pw.Column(
              children: [
                pw.Text(
                  'SURAT PERMOHONAN',
                  style: pw.TextStyle(
                    color: darkColor,
                    fontSize: 15,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  'PEMINJAMAN PERALATAN',
                  style: pw.TextStyle(
                    color: darkColor,
                    fontSize: 15,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 7),
                pw.Container(width: 100, height: 2, color: primaryColor),
              ],
            ),
          ),

          pw.SizedBox(height: 12),

          pw.Center(
            child: pw.Text(
              'Nomor: $nomorFormulir',
              style: pw.TextStyle(color: mutedColor, fontSize: 9),
            ),
          ),

          pw.SizedBox(height: 22),

          // IDENTITAS PEMOHON
          pw.Text(
            'IDENTITAS PEMOHON',
            style: pw.TextStyle(
              color: primaryColor,
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 8),

          _infoTable(
            [
              ['Nama Pemohon', namaPemohon],
              ['ID', idPemohon],
            ],
            borderColor,
            darkColor,
          ),

          pw.SizedBox(height: 18),

          // JADWAL
          pw.Text(
            'JADWAL PEMINJAMAN',
            style: pw.TextStyle(
              color: primaryColor,
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 8),

          _infoTable(
            [
              [
                'Mulai Peminjaman',
                '${_formatTanggal(tanggalMulai)} | ${_formatWaktu(waktuMulai)}',
              ],
              [
                'Batas Pengembalian',
                '${_formatTanggal(tanggalKembali)} | ${_formatWaktu(waktuKembali)}',
              ],
            ],
            borderColor,
            darkColor,
          ),

          pw.SizedBox(height: 18),

          // AGENDA KEPERLUAN
          pw.Text(
            'AGENDA KEPERLUAN',
            style: pw.TextStyle(
              color: primaryColor,
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 8),

          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: backgroundColor,
              border: pw.Border.all(color: borderColor),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Text(
              agendaKeperluan,
              style: pw.TextStyle(color: darkColor, fontSize: 10),
            ),
          ),

          pw.SizedBox(height: 18),

          // TUJUAN PEMINJAMAN
          pw.Text(
            'TUJUAN PEMINJAMAN',
            style: pw.TextStyle(
              color: primaryColor,
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 8),

          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: backgroundColor,
              border: pw.Border.all(color: borderColor),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Text(
              keperluan.trim().isEmpty ? '-' : keperluan.trim(),
              style: pw.TextStyle(
                color: darkColor,
                fontSize: 10,
                lineSpacing: 3,
              ),
            ),
          ),

          pw.SizedBox(height: 18),

          // DAFTAR BARANG
          pw.Text(
            'DAFTAR PERALATAN YANG DIPINJAM',
            style: pw.TextStyle(
              color: primaryColor,
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 8),

          pw.Table(
            border: pw.TableBorder.all(color: borderColor, width: 0.7),
            columnWidths: {
              0: const pw.FixedColumnWidth(28),
              1: const pw.FlexColumnWidth(3),
              2: const pw.FlexColumnWidth(2),
              3: const pw.FlexColumnWidth(2),
            },
            children: [
              pw.TableRow(
                decoration: pw.BoxDecoration(color: primaryColor),
                children: [
                  _tableHeader('No'),
                  _tableHeader('Nama Peralatan'),
                  _tableHeader('Kode Barang'),
                  _tableHeader('Lokasi'),
                ],
              ),
              ...List.generate(daftarBarang.length, (index) {
                final barang = daftarBarang[index];

                final nama = _teks(
                  barang['namaBarang'] ?? barang['nama'],
                  fallback: 'Barang tanpa nama',
                );

                final kode = _teks(barang['kodeBarang'] ?? barang['sku']);

                final lemari = _teks(barang['lemari'], fallback: '');
                final rak = _teks(barang['rak'], fallback: '');

                final lokasi = _teks(
                  barang['lokasi'],
                  fallback: [
                    if (lemari.isNotEmpty) lemari,
                    if (rak.isNotEmpty) rak,
                  ].join(' / '),
                );

                return pw.TableRow(
                  decoration: pw.BoxDecoration(
                    color: index.isEven ? PdfColors.white : backgroundColor,
                  ),
                  children: [
                    _tableCell('${index + 1}', darkColor),
                    _tableCell(nama, darkColor),
                    _tableCell(kode, darkColor),
                    _tableCell(lokasi, darkColor),
                  ],
                );
              }),
            ],
          ),

          pw.SizedBox(height: 20),

          // PAKTA / PERNYATAAN
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: borderColor),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'PERNYATAAN PEMOHON',
                  style: pw.TextStyle(
                    color: darkColor,
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 7),
                pw.Text(
                  'Saya menyatakan bahwa peralatan yang tercantum '
                  'dalam dokumen ini akan digunakan sesuai tujuan '
                  'peminjaman, dijaga dengan baik, dan dikembalikan '
                  'sesuai jadwal serta ketentuan yang berlaku. '
                  'Dokumen ini merupakan keluaran simulasi aplikasi.',
                  style: pw.TextStyle(
                    color: darkColor,
                    fontSize: 9,
                    lineSpacing: 3,
                  ),
                ),
              ],
            ),
          ),

          pw.SizedBox(height: 22),

          // TANDA TANGAN DAN PERSETUJUAN
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // PERSETUJUAN PEJABAT - SEBELAH KIRI
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    pw.Text(
                      'Menyetujui,',
                      style: pw.TextStyle(color: darkColor, fontSize: 10),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Container(
                      height: 90,
                      width: double.infinity,
                      alignment: pw.Alignment.center,
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: borderColor, width: 0.7),
                        borderRadius: pw.BorderRadius.circular(5),
                        color: backgroundColor,
                      ),
                      child: pw.Text(
                        'Tanda Tangan Pejabat',
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(color: mutedColor, fontSize: 8),
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Container(
                      width: 180,
                      decoration: pw.BoxDecoration(
                        border: pw.Border(
                          bottom: pw.BorderSide(color: darkColor, width: 0.8),
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Text(
                      'Nama Pejabat',
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        color: darkColor,
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Text(
                      'Jabatan Pejabat',
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(color: mutedColor, fontSize: 8),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Container(
                      padding: const pw.EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: pw.BoxDecoration(
                        color: PdfColor.fromHex('#FFF7ED'),
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Text(
                        'Menunggu Persetujuan',
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(
                          color: PdfColor.fromHex('#9A3412'),
                          fontSize: 7,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              pw.SizedBox(width: 20),

              // TANDA TANGAN PEMOHON - SEBELAH KANAN
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    pw.Text(
                      'Pemohon Peminjaman,',
                      style: pw.TextStyle(color: darkColor, fontSize: 10),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Container(
                      height: 90,
                      width: double.infinity,
                      alignment: pw.Alignment.center,
                      child: pw.Image(signatureImage, fit: pw.BoxFit.contain),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Container(
                      width: 180,
                      decoration: pw.BoxDecoration(
                        border: pw.Border(
                          bottom: pw.BorderSide(color: darkColor, width: 0.8),
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Text(
                      namaPemohon,
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        color: darkColor,
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Text(
                      'ID: $idPemohon',
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(color: mutedColor, fontSize: 8),
                    ),
                  ],
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 18),

          // STATUS DOKUMEN
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromHex('#FFF7ED'),
              borderRadius: pw.BorderRadius.circular(5),
            ),
            child: pw.Text(
              'Catatan: Tanda tangan pada dokumen ini merupakan '
              'gambar tanda tangan yang dimasukkan secara elektronik. '
              'Identitas penandatangan, sertifikat digital, dan '
              'keabsahan dokumen belum diverifikasi secara resmi.',
              style: pw.TextStyle(
                color: PdfColor.fromHex('#9A3412'),
                fontSize: 8,
                lineSpacing: 2,
              ),
            ),
          ),

          pw.SizedBox(height: 12),

          pw.Text(
            'Dibuat pada: ${_formatTanggal(waktuPengajuan)} '
            '${waktuPengajuan.hour.toString().padLeft(2, '0')}:'
            '${waktuPengajuan.minute.toString().padLeft(2, '0')} WIB',
            style: pw.TextStyle(color: mutedColor, fontSize: 8),
          ),
        ],
      ),
    );

    return pdf.save();
  }

  // =========================================================
  // KOMPONEN TABEL INFORMASI
  // =========================================================

  static pw.Widget _infoTable(
    List<List<String>> rows,
    PdfColor borderColor,
    PdfColor textColor,
  ) {
    return pw.Table(
      border: pw.TableBorder.all(color: borderColor, width: 0.6),
      columnWidths: {
        0: const pw.FlexColumnWidth(2),
        1: const pw.FlexColumnWidth(4),
      },
      children: rows.map((row) {
        return pw.TableRow(
          children: [
            pw.Container(
              padding: const pw.EdgeInsets.all(9),
              color: PdfColor.fromHex('#F1F5F9'),
              child: pw.Text(
                row[0],
                style: pw.TextStyle(
                  color: textColor,
                  fontSize: 9,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.Container(
              padding: const pw.EdgeInsets.all(9),
              child: pw.Text(
                row[1],
                style: pw.TextStyle(color: textColor, fontSize: 9),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  static pw.Widget _tableHeader(String text) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 8),
      alignment: pw.Alignment.center,
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: pw.TextStyle(
          color: PdfColors.white,
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  static pw.Widget _tableCell(String text, PdfColor textColor) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 7),
      alignment: pw.Alignment.centerLeft,
      child: pw.Text(text, style: pw.TextStyle(color: textColor, fontSize: 8)),
    );
  }
}
