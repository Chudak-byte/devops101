def test_apache_is_running_and_enabled(host):
    apache = host.service("apache2")
    assert apache.is_running
    assert apache.is_enabled


def test_http_port_80_is_listening(host):
    assert host.socket("tcp://0.0.0.0:80").is_listening


def test_mariadb_is_loopback_only(host):
    assert host.socket("tcp://127.0.0.1:3306").is_listening
    listeners = host.run("ss -lntH 'sport = :3306'")
    assert listeners.rc == 0
    assert "127.0.0.1:3306" in listeners.stdout
    assert "0.0.0.0:3306" not in listeners.stdout


def test_wp_config_is_private(host):
    config = host.run(
        "sudo stat -c '%a' /var/www/html/wordpress/wp-config.php"
    )
    assert config.rc == 0, config.stderr
    mode = int(config.stdout.strip(), 8)
    assert mode == 0o640
    assert mode & 0o004 == 0


def test_wordpress_login_page_returns_200(host):
    response = host.run(
        "curl -sS -o /dev/null -w '%{http_code}' --max-time 10 "
        "http://127.0.0.1/wp-login.php"
    )
    assert response.rc == 0, response.stderr
    assert response.stdout.strip() == "200"
