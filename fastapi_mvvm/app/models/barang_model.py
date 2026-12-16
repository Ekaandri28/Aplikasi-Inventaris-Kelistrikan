from pydantic import BaseModel, Field
from typing import Optional
from datetime import datetime

class BarangModel(BaseModel):
    """Model untuk barang (barang elektris) - sesuai dengan Flutter MVVM"""
    id: Optional[int] = None
    nama: str = Field(..., description="Nama barang")
    kode: str = Field(..., description="Kode barang unik")
    deskripsi: Optional[str] = None
    kategori: Optional[str] = None
    stok: int = Field(0, description="Stok jumlah")
    lokasi: Optional[str] = None
    created_at: Optional[datetime] = None
    updated_at: Optional[datetime] = None
    
    class Config:
        from_attributes = True
        json_encoders = {
            datetime: lambda v: v.isoformat() if v else None
        }

class BarangCreateModel(BaseModel):
    """Model untuk membuat barang baru"""
    nama: str
    kode: str
    deskripsi: Optional[str] = None
    kategori: Optional[str] = None
    stok: int = 0
    lokasi: Optional[str] = None

class BarangUpdateModel(BaseModel):
    """Model untuk memperbarui barang"""
    nama: Optional[str] = None
    deskripsi: Optional[str] = None
    kategori: Optional[str] = None
    stok: Optional[int] = None
    lokasi: Optional[str] = None
