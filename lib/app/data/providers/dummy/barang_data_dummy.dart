import '../../models/barang/barang_model.dart';

class BarangMockProvider {
  static const List<_BarangSeed> _seeds = [
    // LAB PENGUKURAN LISTRIK
    _BarangSeed(
      'KYR-2002PA',
      'Kyoritsu 2002PA Digital Clamp Meter',
      'Kyoritsu',
      '2002PA',
      'Lab Pengukuran Listrik',
      'Lemari B1',
      'Rak 1 (Atas)',
    ),
    _BarangSeed(
      'KYR-4105A',
      'Kyoritsu 4105A Earth Tester',
      'Kyoritsu',
      '4105A',
      'Lab Pengukuran Listrik',
      'Lemari B2',
      'Rak 2 (Tengah)',
    ),
    _BarangSeed(
      'FLK-1587',
      'Fluke 1587 Insulation Multimeter',
      'Fluke',
      '1587',
      'Lab Pengukuran Listrik',
      'Lemari B3',
      'Rak 3 (Bawah)',
    ),

    // LAB INSTALASI TENAGA LISTRIK
    _BarangSeed(
      'FLK-1AC-II',
      'Fluke 1AC-II VoltAlert',
      'Fluke',
      '1AC-II',
      'Lab Instalasi Tenaga Listrik',
      'Lemari C1',
      'Rak 1 (Atas)',
    ),
    _BarangSeed(
      'MEG-MIT420',
      'Megger MIT420/2 Insulation Tester',
      'Megger',
      'MIT420/2',
      'Lab Instalasi Tenaga Listrik',
      'Lemari C2',
      'Rak 2 (Tengah)',
    ),
    _BarangSeed(
      'UNI-T-UT501A',
      'UNI-T UT501A Insulation Tester',
      'UNI-T',
      'UT501A',
      'Lab Instalasi Tenaga Listrik',
      'Lemari C3',
      'Rak 3 (Bawah)',
    ),

    // LAB OTOMASI & KONTROL
    _BarangSeed(
      'PLC-S7-1200',
      'Siemens S7-1200 PLC Trainer',
      'Siemens',
      'S7-1200',
      'Lab Otomasi & Kontrol (PLC)',
      'Lemari D1',
      'Rak 1 (Tengah)',
    ),
    _BarangSeed(
      'RIG-DS1054Z',
      'Rigol DS1054Z Digital Oscilloscope',
      'Rigol',
      'DS1054Z',
      'Lab Otomasi & Kontrol (PLC)',
      'Lemari D2',
      'Rak 2 (Atas)',
    ),
    _BarangSeed(
      'OMR-CP1E',
      'Omron CP1E PLC Trainer',
      'Omron',
      'CP1E',
      'Lab Otomasi & Kontrol (PLC)',
      'Lemari D3',
      'Rak 3 (Bawah)',
    ),

    // LAB ELEKTRONIKA DAYA
    _BarangSeed(
      'FLK-87V',
      'Fluke 87V Industrial Multimeter',
      'Fluke',
      '87V',
      'Lab Elektronika Daya',
      'Lemari A1',
      'Rak 1 (Atas)',
    ),
    _BarangSeed(
      'HIOKI-3280-10F',
      'Hioki 3280-10F Clamp Meter',
      'Hioki',
      '3280-10F',
      'Lab Elektronika Daya',
      'Lemari A2',
      'Rak 2 (Tengah)',
    ),
    _BarangSeed(
      'GW-GPS3303',
      'GW Instek GPS-3303 Power Supply',
      'GW Instek',
      'GPS-3303',
      'Lab Elektronika Daya',
      'Lemari A3',
      'Rak 3 (Bawah)',
    ),

    // BENGKEL MESIN LISTRIK
    _BarangSeed(
      'LUT-DT2234C',
      'Lutron DT-2234C Digital Tachometer',
      'Lutron',
      'DT-2234C',
      'Bengkel Mesin Listrik',
      'Lemari E1',
      'Rak 1 (Bawah)',
    ),
    _BarangSeed(
      'SAN-LCR700',
      'Sanwa LCR700 LCR Meter',
      'Sanwa',
      'LCR700',
      'Bengkel Mesin Listrik',
      'Lemari E2',
      'Rak 2 (Tengah)',
    ),
    _BarangSeed(
      'EXTECH-RPM10',
      'Extech RPM10 Tachometer',
      'Extech',
      'RPM10',
      'Bengkel Mesin Listrik',
      'Lemari E3',
      'Rak 3 (Atas)',
    ),
  ];

  static const List<String> _borrowers = [
    'Ahmad Rifai',
    'Bambang Setiawan',
    'Hendra Kusuma',
    'Dedi Kurniawan',
    'Rizky Pratama',
    'Andi Setiawan',
    'Fajar Nugraha',
    'Rina Wulandari',
    'Agus Santoso',
    'Dimas Pratama',
    'Yusuf Maulana',
    'Rudi Hartono',
    'Eko Saputra',
    'Arif Rahman',
    'Siti Nurhaliza',
    'Taufik Hidayat',
    'Dewi Anggraini',
    'Bayu Prakoso',
    'Fikri Ramadhan',
    'Wahyu Firmansyah',
    'Doni Setiawan',
    'Rian Kurniawan',
    'Putra Wijaya',
    'Nanda Pratama',
    'Feri Irawan',
    'Agung Nugroho',
    'Maya Sari',
    'Rizal Akbar',
    'Irfan Maulana',
    'Gilang Ramadhan',
  ];

  static const List<String> _positions = [
    'Teknisi Listrik Industri',
    'Instruktur Elektronika',
    'Instruktur Pengukuran',
    'Teknisi Instalasi',
    'Instruktur Otomasi',
    'Teknisi Otomasi',
    'Instruktur Mesin Listrik',
    'Teknisi Laboratorium',
    'Instruktur Praktik',
    'Instruktur Kelistrikan',
  ];

  static BarangResponseModel get barangData {
    final groups = _seeds.map((seed) {
      return _createGroup(seed);
    }).toList();

    final items = <BarangItemModel>[];

    for (var groupIndex = 0; groupIndex < groups.length; groupIndex++) {
      final group = groups[groupIndex];

      for (final unit in group.units) {
        final globalIndex = groupIndex * 10 + unit.unitNumber - 1;

        items.add(
          BarangItemModel(
            idEquipment: unit.idEquipment,
            itemName: group.itemName,
            imageUrl: null,
            status: unit.status,
            location: BarangLocationModel(
              roomName: group.roomName,
              cabinetName: group.cabinetName,
              locationInRoom: group.locationInRoom,
            ),
            specifications: _specifications(group.itemCode),
            activeLoan: _activeLoan(globalIndex),
          ),
        );
      }
    }

    final units = groups.expand((group) => group.units).toList();

    return BarangResponseModel(
      summary: BarangSummaryModel(
        totalUnits: units.length,
        readyUnits: units.where((unit) => unit.status == 'Ready').length,
        borrowedUnits: units.where((unit) => unit.status == 'Dipinjam').length,
        maintenanceUnits: units
            .where((unit) => unit.status == 'Maintenance')
            .length,
      ),
      filterOptions: const BarangFilterOptionsModel(
        status: [
          BarangFilterOptionModel(label: 'Semua', value: null),
          BarangFilterOptionModel(label: 'Ready', value: 'Ready'),
          BarangFilterOptionModel(label: 'Dipinjam', value: 'Dipinjam'),
          BarangFilterOptionModel(label: 'Maintenance', value: 'Maintenance'),
        ],
        roomName: [
          BarangFilterOptionModel(label: 'Semua Ruangan', value: null),
          BarangFilterOptionModel(
            label: 'Lab Pengukuran Listrik',
            value: 'Lab Pengukuran Listrik',
          ),
          BarangFilterOptionModel(
            label: 'Lab Instalasi Tenaga Listrik',
            value: 'Lab Instalasi Tenaga Listrik',
          ),
          BarangFilterOptionModel(
            label: 'Lab Otomasi & Kontrol (PLC)',
            value: 'Lab Otomasi & Kontrol (PLC)',
          ),
          BarangFilterOptionModel(
            label: 'Lab Elektronika Daya',
            value: 'Lab Elektronika Daya',
          ),
          BarangFilterOptionModel(
            label: 'Bengkel Mesin Listrik',
            value: 'Bengkel Mesin Listrik',
          ),
        ],
      ),
      search: const BarangSearchModel(
        query: '',
        searchFields: [
          'item_code',
          'item_name',
          'brand',
          'status',
          'room_name',
          'cabinet_name',
          'location_in_room',
          'id_equipment',
        ],
      ),
      data: groups,
      items: items,
    );
  }

  static BarangModel _createGroup(_BarangSeed seed) {
    return BarangModel(
      itemCode: seed.itemCode,
      itemName: seed.itemName,
      brand: seed.brand,
      model: seed.model,
      roomName: seed.roomName,
      cabinetName: seed.cabinetName,
      locationInRoom: seed.locationInRoom,
      units: List.generate(10, (index) {
        final unitNumber = index + 1;
        final globalIndex = _seeds.indexOf(seed) * 10 + index;

        final id = '${seed.itemCode}-${unitNumber.toString().padLeft(3, '0')}';

        return BarangUnitModel(
          unitNumber: unitNumber,
          idEquipment: id,
          serialNumber: 'SN-$id',
          assetTag:
              'BBPPMPV-2023-${(211 + globalIndex).toString().padLeft(4, '0')}',
          status: _status(globalIndex),
        );
      }),
    );
  }

  // Setiap 5 unit terdapat 1 unit Dipinjam.
  // Setiap 10 unit terdapat 1 unit Maintenance.
  static String _status(int index) {
    if (index % 10 == 5) return 'Maintenance';
    if (index % 5 == 3) return 'Dipinjam';
    return 'Ready';
  }

  static Map<String, dynamic>? _activeLoan(int index) {
    if (_status(index) != 'Dipinjam') return null;

    final borrowerIndex = index ~/ 5;

    return {
      'namaPeminjam': _borrowers[borrowerIndex],
      'jabatan': _positions[borrowerIndex % _positions.length],
      'waktuPinjam': '24 Okt 2024 08:30 WIB',
      'tenggatPengembalian': '25 Okt 2024 16:00 WIB',
    };
  }

  static List<BarangSpecificationModel> _specifications(String code) {
    final values = <String, List<String>>{
      'KYR-2002PA': [
        'Digital Clamp Meter',
        'Arus AC hingga 2000 A',
        'Pengukuran arus dan tegangan listrik',
      ],
      'KYR-4105A': [
        'Digital Earth Tester',
        'Pengukuran tahanan pembumian',
        'Pengujian sistem grounding',
      ],
      'FLK-1587': [
        'Insulation Multimeter',
        'Pengukuran tegangan dan tahanan isolasi',
        'True-RMS',
      ],
      'FLK-1AC-II': [
        'Non-Contact Voltage Tester',
        'Deteksi tegangan AC tanpa kontak langsung',
        'Indikator visual dan audio',
      ],
      'MEG-MIT420': [
        'Digital Insulation Tester',
        'Pengujian tahanan isolasi',
        'Pemeriksaan isolasi instalasi listrik',
      ],
      'UNI-T-UT501A': [
        'Digital Insulation Tester',
        'Pengujian tahanan isolasi',
        'Pengujian instalasi listrik',
      ],
      'PLC-S7-1200': [
        'Programmable Logic Controller',
        'Siemens S7-1200',
        'Sistem otomasi dan kontrol industri',
      ],
      'RIG-DS1054Z': [
        'Digital Oscilloscope',
        '4 Channel',
        'Pengamatan bentuk gelombang sinyal',
      ],
      'OMR-CP1E': [
        'Programmable Logic Controller',
        'Omron CP1E',
        'Praktik otomasi industri',
      ],
      'FLK-87V': [
        'Digital Multimeter, True-RMS',
        'CAT IV 600V / CAT III 1000V',
        '0.05% DC • 4-1/2 Digit',
      ],
      'HIOKI-3280-10F': [
        'Digital Clamp Meter',
        'Pengukuran arus AC',
        'Pengukuran parameter kelistrikan',
      ],
      'GW-GPS3303': [
        'DC Power Supply',
        'Catu daya DC untuk pengujian',
        'Praktik rangkaian elektronika',
      ],
      'LUT-DT2234C': [
        'Digital Tachometer',
        'Pengukuran kecepatan putaran',
        'Pemeriksaan putaran motor listrik',
      ],
      'SAN-LCR700': [
        'Digital LCR Meter',
        'Pengukuran induktansi, kapasitansi, dan resistansi',
        'Pengujian komponen elektronika',
      ],
      'EXTECH-RPM10': [
        'Digital Tachometer',
        'Pengukuran kecepatan rotasi',
        'Pemeriksaan mesin berputar',
      ],
    };

    final specification = values[code] ?? [];

    return [
      BarangSpecificationModel(
        label: 'Tipe & Fitur',
        value: specification.isNotEmpty ? specification[0] : '-',
      ),
      BarangSpecificationModel(
        label: 'Rentang / Seri',
        value: specification.length > 1 ? specification[1] : '-',
      ),
      BarangSpecificationModel(
        label: 'Fungsi',
        value: specification.length > 2 ? specification[2] : '-',
      ),
    ];
  }
}

class _BarangSeed {
  final String itemCode;
  final String itemName;
  final String brand;
  final String model;
  final String roomName;
  final String cabinetName;
  final String locationInRoom;

  const _BarangSeed(
    this.itemCode,
    this.itemName,
    this.brand,
    this.model,
    this.roomName,
    this.cabinetName,
    this.locationInRoom,
  );
}
