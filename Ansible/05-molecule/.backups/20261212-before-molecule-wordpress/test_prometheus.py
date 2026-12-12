import pytest

def test_prometheus_service_running_and_enabled(host):
    svc = host.service("prometheus")
    # Service name may vary if your role names it differently
    assert svc.is_running, "Prometheus service is not running"
    assert svc.is_enabled, "Prometheus service is not enabled"

def test_prometheus_listens_on_9090(host):
    sock = host.socket("tcp://127.0.0.1:9090")
    assert sock.is_listening, "Port 9090 is not listening on loopback"

def test_prometheus_config_file(host):
    f = host.file("/etc/prometheus/prometheus.yml")
    assert f.exists, "prometheus.yml not found in /etc/prometheus/"
    assert f.user in ("prometheus", "root"), "Unexpected owner for prometheus.yml"
    assert f.group in ("prometheus", "root"), "Unexpected group for prometheus.yml"
    assert f.mode & 0o004 == 0, "prometheus.yml must not be world-readable"

def test_prometheus_data_dir(host):
    d = host.file("/var/lib/prometheus")
    assert d.exists and d.is_directory, "/var/lib/prometheus missing"

@pytest.mark.parametrize("path", [
    "/-/ready",
    "/-/healthy",
    "/graph",
])
def test_prometheus_http_endpoints(host, path):
    cmd = host.run(f"curl -fsS -u admin:87enedib http://127.0.0.1:9090{path}")
    assert cmd.rc == 0, f"HTTP GET {path} failed: {cmd.stderr}"

def test_prometheus_version_shows(host):
    cmd = host.run("prometheus --version || /usr/local/bin/prometheus --version")
    # Not all builds expose the exact path; adjust as your role installs
    assert cmd.rc == 0, f"prometheus --version failed: {cmd.stderr}"
    assert "prometheus" in (cmd.stdout + cmd.stderr).lower()
