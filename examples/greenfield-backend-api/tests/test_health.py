from apps.api.app import healthcheck


def test_healthcheck() -> None:
    assert healthcheck()["status"] == "ok"
