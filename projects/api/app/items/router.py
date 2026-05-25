from fastapi import APIRouter

from app.items.schemas import Item
from app.items.service import list_items

router = APIRouter()


@router.get("/items", response_model=list[Item])
def get_items() -> list[Item]:
    return list_items()
