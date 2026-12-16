from fastapi import APIRouter, Depends, HTTPException, status
from typing import List

from app.viewmodels.item_viewmodel import ItemViewModel
from app.models.barang_model import BarangModel, BarangCreateModel, BarangUpdateModel

# Router for item endpoints
item_router = APIRouter(prefix="/items", tags=["Items"])

# Inisialisasi ViewModel
item_viewmodel = ItemViewModel()

@item_router.get("/", response_model=List[BarangModel], summary="Get all items")
async def get_all_items():
    """Get daftar semua barang"""
    return item_viewmodel.get_all()

@item_router.get("/low-stock", response_model=List[BarangModel], summary="Get low stock items")
async def get_low_stock_items(threshold: int = 5):
    """Get barang dengan stok di bawah threshold"""
    return item_viewmodel.get_low_stock(threshold)

@item_router.get("/{barang_id}", response_model=BarangModel, summary="Get item by ID")
async def get_item_by_id(barang_id: int):
    """Get barang berdasarkan ID"""
    barang = item_viewmodel.get_by_id(barang_id)
    if not barang:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Barang with id {barang_id} not found"
        )
    return barang

@item_router.post("/", response_model=BarangModel, status_code=status.HTTP_201_CREATED, summary="Create new item")
async def create_item(data: BarangCreateModel):
    """Create barang baru"""
    barang = item_viewmodel.create(data)
    return barang

@item_router.put("/{barang_id}", response_model=BarangModel, summary="Update item")
async def update_item(barang_id: int, data: BarangUpdateModel):
    """Update barang exist"""
    barang = item_viewmodel.update(barang_id, data)
    if not barang:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Barang with id {barang_id} not found"
        )
    return barang

@item_router.delete("/{barang_id}", status_code=status.HTTP_204_NO_CONTENT, summary="Delete item")
async def delete_item(barang_id: int):
    """Delete barang"""
    success = item_viewmodel.delete(barang_id)
    if not success:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Barang with id {barang_id} not found"
        )
    return None
