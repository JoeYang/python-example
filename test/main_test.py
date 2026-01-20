import pytest
from app.main import app

@pytest.fixture
def client():
    app.config.update({"TESTING": True})
    with app.test_client() as client:
        yield client

def test_ping(client):
    response = client.get('/ping')
    assert response.status_code == 200
    assert response.get_json() == {"message": "pong"}

if __name__ == "__main__":
    import sys
    import pytest
    # This allows running the file directly if PYTHONPATH is set
    sys.exit(pytest.main([__file__]))
