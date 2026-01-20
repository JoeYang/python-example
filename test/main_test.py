def test_ping(client):
    """Test the ping pong endpoint."""
    response = client.get("/ping")
    assert response.status_code == 200
    assert response.get_json() == {"message": "pong"}
