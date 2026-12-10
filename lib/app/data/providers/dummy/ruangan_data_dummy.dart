import '../../models/ruangan/ruangan_model.dart';
import 'barang_data_dummy.dart';

class RuanganMockProvider {
  static RuanganResponseModel get ruanganData {
    final barangData = BarangMockProvider.barangData;

    const roomMetadata = [
      (
        name: 'Lab Pengukuran Listrik',
        description: 'Lab Kalibrasi & Metering • Gd. Listrik Lt. 1',
        personInCharge: 'Ir. Bambang, M.T.',
      ),
      (
        name: 'Lab Instalasi Tenaga Listrik',
        description: 'Bengkel Panel & Instalasi • Gd. B Lt. 1',
        personInCharge: 'Dedi Supriadi, S.T.',
      ),
      (
        name: 'Lab Otomasi & Kontrol (PLC)',
        description: 'PLC & Motor Drive • Gd. B Lt. 2',
        personInCharge: 'Hendra Kusuma, S.Pd.',
      ),
      (
        name: 'Lab Elektronika Daya',
        description: 'Mikroprosesor & Instrumentasi • Gd. C Lt. 1',
        personInCharge: 'Rina Wulandari, S.T.',
      ),
      (
        name: 'Bengkel Mesin Listrik',
        description: 'Gulung Dinamo & Fabrikasi • Gd. D Lt. 1',
        personInCharge: 'Agus Santoso, S.ST.',
      ),
    ];

    final rooms = roomMetadata.map((metadata) {
      final roomItems = barangData.data
          .where((item) => item.roomName == metadata.name)
          .toList();

      final units = roomItems.expand((item) => item.units).toList();

      final readyCount = units.where((unit) => unit.status == 'Ready').length;
      final borrowedCount = units
          .where((unit) => unit.status == 'Dipinjam')
          .length;
      final maintenanceCount = units
          .where((unit) => unit.status == 'Maintenance')
          .length;

      final roomStatus = maintenanceCount > 0
          ? 'Maintenance'
          : borrowedCount > 0
          ? 'Dipinjam'
          : 'Ready';

      return RuanganModel(
        roomName: metadata.name,
        description: metadata.description,
        personInCharge: metadata.personInCharge,
        status: roomStatus,
        available: readyCount,
        total: units.length,
      );
    }).toList();

    return RuanganResponseModel(
      totalUnits: rooms.fold<int>(0, (sum, room) => sum + room.total),
      search: const RuanganSearchModel(
        placeholder: 'Cari ruangan, barang, kode alat, lemari, atau PJ',
        searchFields: [
          'room_name',
          'description',
          'person_in_charge',
          'status',
          'item_code',
          'item_name',
          'brand',
          'model',
          'cabinet_name',
          'location_in_room',
          'id_equipment',
        ],
        matchType: 'contains',
        caseSensitive: false,
        trimQuery: true,
      ),
      data: rooms,
      filters: const RuanganFilterConfigModel(
        availability: RuanganAvailabilityFilterModel(
          label: 'Ketersediaan Alat',
          description:
              'Cari ruangan berdasarkan persentase unit alat berstatus Ready.',
          field: 'availability_percentage',
          options: [
            RuanganFilterOptionModel(label: 'Semua', value: 'all'),
            RuanganFilterOptionModel(
              label: 'Lengkap',
              value: 'complete',
              min: 100,
              max: 100,
            ),
            RuanganFilterOptionModel(
              label: 'Hampir Lengkap',
              value: 'almost_complete',
              min: 70,
              max: 99.99,
            ),
            RuanganFilterOptionModel(
              label: 'Ketersediaan Rendah',
              value: 'low_availability',
              min: 0,
              max: 69.99,
            ),
          ],
        ),
        condition: RuanganConditionFilterModel(
          label: 'Kondisi Alat',
          description:
              'Cari ruangan berdasarkan kondisi unit alat di dalamnya.',
          field: 'status',
          options: [
            RuanganFilterOptionModel(label: 'Semua Kondisi', value: 'all'),
            RuanganFilterOptionModel(label: 'Ready', value: 'Ready'),
            RuanganFilterOptionModel(label: 'Dipinjam', value: 'Dipinjam'),
            RuanganFilterOptionModel(
              label: 'Maintenance',
              value: 'Maintenance',
            ),
          ],
        ),
        sort: RuanganSortFilterModel(
          label: 'Urutkan Ruangan',
          description: 'Atur urutan daftar ruangan berdasarkan kriteria.',
          options: [
            RuanganFilterOptionModel(label: 'Default', value: 'default'),
            RuanganFilterOptionModel(label: 'Nama A–Z', value: 'name_asc'),
            RuanganFilterOptionModel(label: 'Nama Z–A', value: 'name_desc'),
            RuanganFilterOptionModel(
              label: 'Ketersediaan Tertinggi',
              value: 'availability_desc',
            ),
            RuanganFilterOptionModel(
              label: 'Ketersediaan Terendah',
              value: 'availability_asc',
            ),
            RuanganFilterOptionModel(
              label: 'Jumlah Alat Terbanyak',
              value: 'total_desc',
            ),
            RuanganFilterOptionModel(
              label: 'Jumlah Alat Tersedikit',
              value: 'total_asc',
            ),
          ],
        ),
      ),
    );
  }
}
