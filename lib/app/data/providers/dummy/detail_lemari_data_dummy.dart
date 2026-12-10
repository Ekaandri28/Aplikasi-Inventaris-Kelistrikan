class DetailLemariMockProvider {
  static Map<String, dynamic> get detailLemariData => {
    'cabinet': {
      'cabinet_code': 'CAB-LAB1-01',
      'cabinet_name': 'Lemari 01: Multimeter & Tester',
      'location_in_room': 'Rak A (Sisi Kiri Lab, Posisi 1)',
      'description': 'Penyimpanan alat ukur listrik dan tester',
      'room_name': 'Lab Pengukuran Listrik',
    },
    'summary': {
      'total_item_types': 3,
      'total_units': 11,
      'ready_units': 9,
      'borrowed_units': 2,
      'maintenance_units': 0,
    },
    'items': [
      {
        'item_code': 'FLK-87V',
        'item_name': 'Fluke 87V Industrial True-RMS Multimeter',
        'description': 'Alat Ukur Presisi Digital',
        'brand': 'Fluke',
        'model': '87V',
        'location_in_room': 'Rak Utama (Kiri)',
        'total_units': 5,
        'ready_units': 4,
        'borrowed_units': 1,
        'maintenance_units': 0,
        'units': [
          {
            'id_equipment': 'FLK-87V-001',
            'serial_number': 'SN-FLK-87V-001',
            'asset_tag': 'BBPPMPV-2023-0211',
            'status': 'Ready',
            'specifications': _flukeSpecifications,
            'active_loan': null,
            'last_loan': {
              'namaPeminjam': 'Dedi Wahyudi',
              'jabatan': 'Magang PLN',
              'waktuPinjam': '21 Okt 2024, 14:00 WIB',
              'waktuKembali': '22 Okt 2024, 10:15 WIB',
              'penerima': 'Dedi Supriadi, S.T.',
            },
          },
          {
            'id_equipment': 'FLK-87V-002',
            'serial_number': 'SN-FLK-87V-002',
            'asset_tag': 'BBPPMPV-2023-0212',
            'status': 'Ready',
            'specifications': _flukeSpecifications,
            'active_loan': null,
            'last_loan': {
              'namaPeminjam': 'Andi Pratama',
              'jabatan': 'Instruktur Elektronika',
              'waktuPinjam': '18 Okt 2024, 09:00 WIB',
              'waktuKembali': '18 Okt 2024, 15:30 WIB',
              'penerima': 'Petugas Inventaris',
            },
          },
          {
            'id_equipment': 'FLK-87V-003',
            'serial_number': 'SN-FLK-87V-003',
            'asset_tag': 'BBPPMPV-2023-0210',
            'status': 'Dipinjam',
            'specifications': _flukeSpecifications,
            'active_loan': {
              'namaPeminjam': 'Ahmad Rifai',
              'jabatan': 'Teknisi Listrik Industri',
              'waktuPinjam': '24 Okt 2024, 08:30 WIB',
              'tenggatPengembalian': '25 Okt 2024, 16:00 WIB',
            },
            'last_loan': null,
          },
          {
            'id_equipment': 'FLK-87V-004',
            'serial_number': 'SN-FLK-87V-004',
            'asset_tag': 'BBPPMPV-2023-0214',
            'status': 'Ready',
            'specifications': _flukeSpecifications,
            'active_loan': null,
            'last_loan': {
              'namaPeminjam': 'Rizky Maulana',
              'jabatan': 'Teknisi Laboratorium',
              'waktuPinjam': '10 Okt 2024, 08:30 WIB',
              'waktuKembali': '10 Okt 2024, 14:00 WIB',
              'penerima': 'Petugas Inventaris',
            },
          },
          {
            'id_equipment': 'FLK-87V-005',
            'serial_number': 'SN-FLK-87V-005',
            'asset_tag': 'BBPPMPV-2023-0215',
            'status': 'Ready',
            'specifications': _flukeSpecifications,
            'active_loan': null,
            'last_loan': {
              'namaPeminjam': 'Budi Santoso',
              'jabatan': 'Teknisi Listrik',
              'waktuPinjam': '15 Okt 2024, 08:00 WIB',
              'waktuKembali': '15 Okt 2024, 16:00 WIB',
              'penerima': 'Petugas Inventaris',
            },
          },
        ],
      },
      {
        'item_code': 'KYR-2002PA',
        'item_name': 'Kyoritsu Clamp Meter 2002PA',
        'description': 'Tang Ampere Digital High-Precision',
        'brand': 'Kyoritsu',
        'model': '2002PA',
        'location_in_room': 'Rak A2',
        'total_units': 4,
        'ready_units': 3,
        'borrowed_units': 1,
        'maintenance_units': 0,
        'units': [
          for (int i = 1; i <= 4; i++)
            {
              'id_equipment': 'KYR-2002PA-${i.toString().padLeft(3, '0')}',
              'serial_number': 'SN-KYR-2002-${i.toString().padLeft(3, '0')}',
              'asset_tag': 'BBPPMPV-2023-02${20 + i}',
              'status': i == 4 ? 'Dipinjam' : 'Ready',
              'specifications': _kyoritsuSpecifications,
              'active_loan': i == 4
                  ? {
                      'namaPeminjam': 'Bambang Setiawan',
                      'jabatan': 'Instruktur Elektronika',
                      'waktuPinjam': '24 Okt 2024, 09:00 WIB',
                      'tenggatPengembalian': '25 Okt 2024, 16:00 WIB',
                    }
                  : null,
              'last_loan': i != 4
                  ? {
                      'namaPeminjam': 'Petugas Laboratorium',
                      'jabatan': 'Teknisi',
                      'waktuPinjam': '20 Okt 2024, 08:00 WIB',
                      'waktuKembali': '20 Okt 2024, 15:00 WIB',
                      'penerima': 'Petugas Inventaris',
                    }
                  : null,
            },
        ],
      },
      {
        'item_code': 'FLK-1AC-II',
        'item_name': 'Voltage Tester Fluke 1AC-II',
        'description': 'Detektor Tegangan AC Non-Kontak',
        'brand': 'Fluke',
        'model': '1AC-II',
        'location_in_room': 'Rak A3',
        'total_units': 2,
        'ready_units': 2,
        'borrowed_units': 0,
        'maintenance_units': 0,
        'units': [
          for (int i = 1; i <= 2; i++)
            {
              'id_equipment': 'FLK-1AC-II-${i.toString().padLeft(3, '0')}',
              'serial_number': 'SN-FLK-1AC-${i.toString().padLeft(3, '0')}',
              'asset_tag': 'BBPPMPV-2023-03${i.toString().padLeft(2, '0')}',
              'status': 'Ready',
              'specifications': _testerSpecifications,
              'active_loan': null,
              'last_loan': {
                'namaPeminjam': 'Teknisi Laboratorium',
                'jabatan': 'Teknisi',
                'waktuPinjam': '19 Okt 2024, 08:00 WIB',
                'waktuKembali': '19 Okt 2024, 12:00 WIB',
                'penerima': 'Petugas Inventaris',
              },
            },
        ],
      },
    ],
  };

  static const List<Map<String, dynamic>> _flukeSpecifications = [
    {
      'type': 'security',
      'label': 'Rating Keamanan',
      'value': 'CAT IV 600V',
      'secondary': 'CAT III 1000V',
    },
    {
      'type': 'accuracy',
      'label': 'Akurasi Dasar',
      'value': '0.05% DC',
      'secondary': '4-1/2 Digit (20.000 count)',
    },
    {
      'type': 'features',
      'label': 'Spesifikasi & Fitur Utama',
      'features': [
        'Low-pass filter motor drives (VFD)',
        'Min/Max/Avg recording & Fast Peak Capture (250 µs)',
        'Built-in Thermometer (-200°C s/d 1090°C)',
        'Dual display resolution 4-1/2 digit (20.000 count)',
      ],
    },
  ];

  static const List<Map<String, dynamic>> _kyoritsuSpecifications = [
    {'label': 'Tipe', 'value': 'Digital Clamp Meter'},
    {'label': 'Rating Keamanan', 'value': 'CAT IV 600V / CAT III 1000V'},
    {'label': 'Arus AC', 'value': '2000 A'},
    {'label': 'Tegangan AC', 'value': '750 V'},
    {'label': 'Tegangan DC', 'value': '1000 V'},
    {'label': 'Diameter Rahang', 'value': '55 mm'},
  ];

  static const List<Map<String, dynamic>> _testerSpecifications = [
    {'label': 'Tipe', 'value': 'Non-Contact Voltage Tester'},
    {'label': 'Deteksi Tegangan', 'value': '90–1000 V AC'},
    {'label': 'Frekuensi', 'value': '50/60 Hz'},
  ];
}
