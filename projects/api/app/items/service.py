from app.items.schemas import Item


def list_items() -> list[Item]:
    return [Item(id=1, name="Example item")]
