from fastapi.testclient import TestClient

from app.main import app


def test_get_items_returns_ok() -> None:
    client = TestClient(app)

    response = client.get("/items")

    assert response.status_code == 200


def test_get_items_returns_example_items() -> None:
    client = TestClient(app)

    response = client.get("/items")

    assert response.json() == [{"id": 1, "name": "Example item"}]
