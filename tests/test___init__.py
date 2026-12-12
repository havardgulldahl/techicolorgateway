import pytest
import responses

from technicolorgateway import TechnicolorGateway


@responses.activate
def test_srp6authenticate_no_token():
    with open("tests/resources/login_page_no_token.html", encoding='utf-8') as file:
        htm = file.read()
    responses.add(responses.GET, 'http://192.168.1.2:80/', htm, status=200)
    tech_gateway = TechnicolorGateway('192.168.1.2', 80, "admin", "aaaaaa")
    with pytest.raises(Exception, match="Could not find CSRF token"):
        tech_gateway.srp6authenticate()


@responses.activate
def test_srp6authenticate_503():
    responses.add(responses.GET, "http://192.168.1.2:80/", status=503)
    tech_gateway = TechnicolorGateway("192.168.1.2", 80, "admin", "aaaaaa")
    with pytest.raises(Exception, match="not accepting connections"):
        tech_gateway.srp6authenticate()


@responses.activate
def test_get_firewall_modal_uses_session_headers():
    with open("tests/resources/live/firewall-modal.lp", encoding="utf-8") as file:
        responses.add(
            responses.GET, "http://192.168.1.2:80/modals/firewall-modal.lp",
            file.read(), status=200,
        )
    tech_gateway = TechnicolorGateway("192.168.1.2", 80, "admin", "aaaaaa")
    firewall = tech_gateway.get_firewall_modal()
    assert firewall.level == "normal"
    sent = responses.calls[0].request
    assert sent.headers["X-Requested-With"] == "XMLHttpRequest"
    assert sent.headers["Referer"] == "http://192.168.1.2:80"


@responses.activate
def test_get_guest_wireless_modal_requests_guest_type():
    with open("tests/resources/live/wireless-ap-modal-newEM-guest.lp", encoding="utf-8") as file:
        responses.add(
            responses.GET, "http://192.168.1.2:80/modals/wireless-ap-modal-newEM.lp",
            file.read(), status=200,
        )
    tech_gateway = TechnicolorGateway("192.168.1.2", 80, "admin", "aaaaaa")
    wifi = tech_gateway.get_wireless_modal(guest=True)
    assert responses.calls[0].request.url.endswith("?type=guest")
    assert wifi.guest and wifi.ssid == "TestGuest"
