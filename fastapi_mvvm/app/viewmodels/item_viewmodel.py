from typing import List, Optional
from datetime import datetime
from app.models.barang_model import BarangModel, BarangCreateModel, BarangUpdateModel

class ItemViewModel:
    """ViewModel untuk menangani logika bisnis barang"""
    
    def __init__(self):
        self._barangs: dict = {}  # In-memory storage
        self._id_counter = 1
    
    def get_all(self) -> List[BarangModel]:
        """Get semua barang"""
        return list(self._barangs.values())
    
    def get_by_id(self, barang_id: int) -> Optional[BarangModel]:
        """Get barang by ID"""
        return self._barangs.get(barang_id)
    
    def create(self, data: BarangCreateModel) -> BarangModel:
        """Create barang baru"""
        barang = BarangModel(
            id=self._id_counter,
            nama=data.nama,
            kode=data.kode,
            deskripsi=data.deskripsi,
            kategori=data.kategori,
            stok=data.stok,
            lokasi=data.lokasi,
            created_at=datetime.now(),
            updated_at=datetime.now()
        )
        self._barangs[self._id_counter] = barang
        self._id_counter += 1
        return barang
    
    def update(self, barang_id: int, data: BarangUpdateModel) -> Optional[BarangModel]:
        """Update barang exist"""
        barang = self._barangs.get(barang_id)
        if not barang:
            return None
        
        if data.nama is not None:
            barang.nama = data.nama
        if data.deskripsi is not None:
            barang.deskripsi = data.deskripsi
        if data.kategori is not None:
            barang.kategori = data.kategori
        if data.stok is not None:
            barang.stok = data.stok
        if data.lokasi is not None:
            barang.lokasi = data.lokasi
        
        barang.updated_at = datetime.now()
        return barang
    
    def delete(self, barang_id: int) -> bool:
        """Delete barang"""
        if barang_id in self._barangs:
            del self._barangs[barang_id]
            return True
        return False
    
    def get_low_stock(self, threshold: int = 5) -> List[BarangModel]:
        """Get barang dengan stok rendah"""
        return [b for b in self._barangs.values() if b.stok < threshold]
