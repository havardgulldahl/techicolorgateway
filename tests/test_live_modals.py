"""Tests against anonymized captures from a Telia F1 (firmware 23.1.b)."""

import ipaddress
from datetime import datetime, timedelta

import macaddress
import pytest

from technicolorgateway.datamodels import (
    DiagnosticsConnection,
    DmzSettings,
    FirewallSettings,
    InternetStatus,
    L2tpIpsecServerSettings,
    LanSettings,
    NetworkDevice,
    ParentalSettings,
    RelaySettings,
    SystemInfo,
    WanServices,
    WirelessSettings,
)
from technicolorgateway.modal import (
    get_broadband_modal,
    get_diagnostics_connection_modal,
    get_diagnostics_network_modal,
    get_modal_settings,
    get_wifi_qrcode_modal,
    get_network_devices,
    get_system_info_modal,
)


def read(name):
    with open(f"tests/resources/live/{name}", encoding="utf-8") as file:
        return file.read()


def fields(name):
    return get_modal_settings(read(name))["fields"]


def test_get_modal_settings_labels_and_fields():
    parsed = get_modal_settings(read("firewall-modal.lp"))
    assert parsed["settings"]["Level"] == "normal"
    assert parsed["fields"]["fw_incoming_policy"] == "DROP"


def test_broadband_ethernet_wan():
    data = get_broadband_modal(read("broadband-modal.lp"))
    assert data["status"] == "Ethernet connected"
    assert data["speed"] == "2500 Mbps"
    assert data["us"] is None


def test_system_info():
    info = get_system_info_modal(read("system-info-modal.lp"))
    assert isinstance(info, SystemInfo)
    assert info.product_name == "Telia F1"
    assert info.serial_number == "TESTSERIAL001"
    assert info.uptime == timedelta(days=11, seconds=77629)
    assert info.mac_address == macaddress.MAC("02:00:00:00:00:01")
    assert info.memory_usage == 0.82
    assert info.cpu_usage == 0.07
    assert info.power_saving is False


def test_diagnostics_connection_ipv6_and_new_labels():
    diag = get_diagnostics_connection_modal(read("diagnostics-connection-modal.lp"))
    assert isinstance(diag, DiagnosticsConnection)
    assert diag.wan_enable == "Up"
    assert diag.wan_available == "True"
    assert diag.ip_version_4_address == ipaddress.IPv4Address("203.0.113.150")
    assert diag.ip_version_6_address == ipaddress.IPv6Address("2001:db8:0:1::1")
    assert diag.next_hop_ping is False
    assert diag.first_dns_server_ping is None  # "Ongoing"
    assert diag.next_hop_ping_ipv6 is None


def test_diagnostics_connection_no_addresses():
    diag = DiagnosticsConnection.from_dict(
        {
            "IP Version 4 Address": "No Address Assigned",
            "IP Version 6 Address": "No Address Assigned",
        }
    )
    assert diag.ip_version_4_address is None
    assert diag.ip_version_6_address is None


def test_internet_status():
    status = InternetStatus.from_dict(get_modal_settings(read("internet-modal.lp"))["settings"])
    assert status.status == "Connected"
    assert status.ipv4_address == ipaddress.IPv4Address("203.0.113.150")
    assert status.gateway == ipaddress.IPv4Address("203.0.113.149")
    assert status.dns_servers == [
        ipaddress.IPv4Address("198.51.100.184"),
        ipaddress.IPv4Address("198.51.100.185"),
    ]
    assert len(status.ipv6_dns) == 2
    assert status.lease_expires - status.lease_obtained == timedelta(minutes=20)
    assert isinstance(status.lease_obtained, datetime)
    assert status.statistics["Errors"] == (0, 0)
    assert status.statistics["Bytes"] == (22378732894, 271342014515)
    assert len(status.statistics) == 7


def test_lan_settings():
    parsed = get_modal_settings(read("ethernet-modal.lp"))
    lan = LanSettings.from_fields(parsed["fields"], parsed["settings"])
    assert lan.ipv4_address == ipaddress.IPv4Address("192.168.1.1")
    assert lan.subnet_mask == "255.255.255.0"
    assert lan.dhcp_state == "server"
    assert lan.dhcp_start == ipaddress.IPv4Address("192.168.1.64")
    assert lan.dhcp_end == ipaddress.IPv4Address("192.168.1.243")
    assert lan.lease_time == "1h"
    assert lan.network_address == ipaddress.IPv4Address("192.168.1.0")
    assert lan.ipv6_prefix == "2001:db8:0:1::2/64"


def test_firewall_settings():
    fw = FirewallSettings.from_fields(fields("firewall-modal.lp"))
    assert fw == FirewallSettings("normal", False, False, "ACCEPT", "DROP")


def test_wireless_settings():
    wifi = WirelessSettings.from_fields(fields("wireless-ap-modal-newEM.lp"))
    assert wifi.split_ssid is False
    assert wifi.enabled is True
    assert wifi.ssid == "TestSSID1"
    assert wifi.broadcast_ssid is True
    assert wifi.security_mode == "wpa2-psk"
    assert wifi.password == "testpassword123"
    assert wifi.acl_mode == "disabled"


def test_guest_wireless_settings():
    wifi = WirelessSettings.from_fields(
        fields("wireless-ap-modal-newEM-guest.lp"), "cred3"
    )
    assert wifi.guest is True
    assert wifi.enabled is True
    assert wifi.ssid == "TestGuest"
    assert wifi.password == "guestpassword123"
    assert wifi.security_mode == "wpa2-psk"
    assert wifi.split_ssid is None


def test_wan_services():
    assert WanServices.from_fields(fields("wanservices-modal.lp")) == WanServices(
        upnp_enabled=False, natpmp_enabled=True, secure_mode=True, igd_version="igdv1"
    )


def test_simple_toggles():
    assert DmzSettings.from_fields(fields("dmz-modal.lp")).enabled is False
    assert ParentalSettings.from_fields(fields("parental-modal.lp")).enabled is False
    relay = RelaySettings.from_fields(fields("relay-modal.lp"))
    assert relay.enabled is False
    assert relay.server_ip is None


def test_l2tp_ipsec_server():
    vpn = L2tpIpsecServerSettings.from_fields(fields("l2tp-ipsec-server-modal.lp"))
    assert vpn.enabled is False
    assert vpn.pre_shared_key == "TESTPSKTESTPSKTESTPSK"
    assert vpn.local_ip == "192.168.1.245"
    assert vpn.proxy_arp is True


@pytest.fixture(scope="module")
def devices():
    return get_network_devices(read("device-modal.lp"))


def test_network_devices_counts(devices):
    assert len(devices) == 36
    by_tag = {}
    for device in devices:
        assert isinstance(device, NetworkDevice)
        by_tag[device.interface_tag] = by_tag.get(device.interface_tag, 0) + 1
    assert by_tag == {
        "ethernet": 2,
        "wifi2": 1,
        "wifi5": 30,
        "guest_wifi2": 1,
        "guest_wifi5": 2,
    }


def test_network_device_without_product_class(devices):
    device = devices[0]
    assert device.is_ethernet
    assert device.product_class is None
    assert device.speed == "100"
    assert device.ipv6 == ipaddress.IPv6Address("2001:db8:0:1::5")
    assert device.mac_address == macaddress.MAC("02:00:00:00:00:04")
    assert device.device_connected_to_gw_eth is False
    assert device.signal_strength is None


def test_network_devices_flags(devices):
    assert sum(d.is_satellite for d in devices) == 3
    assert all(d.is_guest for d in devices if d.interface_tag.startswith("guest"))
    assert not any(d.is_6ghz for d in devices)


def test_network_device_dual_ip_uses_lease_ip():
    data = {
        "HostName": "x", "DhcpVendorClass": "", "DhcpLeaseIP": "192.168.1.9",
        "L3Interface": "br-lan", "ConnectedTime": "1700000000", "State": "1",
        "DhcpTag": "lan br-lan", "DeviceType": "", "BytesSent": "0",
        "IPv4": "192.168.1.9 192.168.1.10", "IPv6": "", "Port": "",
        "InterfaceType": "wireless", "Speed": "", "Priority": "0", "SSID": "",
        "DhcpLeaseTime": "", "BytesReceived": "", "Delete": "0", "Radio": "",
        "FriendlyName": "x", "PktsSent": "0", "FirewallZone": "LAN",
        "PktsReceived": "0", "MACAddress": "02:00:00:00:00:09",
        "L2Interface": "wl1", "LeaseType": "DHCP", "paramindex": "1",
        "HostType": "", "LeaseTimeRemaining": "0", "signalStrength": "-60",
    }
    device = NetworkDevice.from_dict(data, "wifi6")
    assert device.ipv4 == ipaddress.IPv4Address("192.168.1.9")
    assert device.is_6ghz
    assert device.signal_strength == -60


def test_diagnostics_network_ports():
    ports = get_diagnostics_network_modal(read("diagnostics-network-modal.lp"))
    assert [p.name for p in ports] == [
        "Port 1", "Port 2", "Port 3", "Port 4", "Port 5", "WiFi-2.4GHz", "WiFi-5GHz",
    ]
    assert ports[2].connected and ports[2].speed == "1000 Mbps"
    assert ports[2].rx_bytes == "196.90 MB"
    assert not ports[3].connected and ports[3].speed is None
    assert ports[4].rx_errors == 37
    assert ports[5].speed is None


def test_wifi_qrcode_modal():
    qr = get_wifi_qrcode_modal(read("wireless-qrcode-modal-guest.lp"))
    assert qr.payload == "WIFI:T:WPA;S:TestGuest;P:guestpassword123;H:false;;"
    assert qr.ssid == "TestGuest"
    assert qr.password == "guestpassword123"
    assert qr.frequency == "2.4GHz"
    assert qr.guest is True


def test_wifi_qrcode_missing_data():
    with pytest.raises(ValueError):
        get_wifi_qrcode_modal("<html></html>")


def test_wifi_qrcode_render(tmp_path):
    pytest.importorskip("segno")
    qr = get_wifi_qrcode_modal(read("wireless-qrcode-modal-guest.lp"))
    png = tmp_path / "wifi.png"
    qr.to_png(str(png))
    assert png.read_bytes().startswith(b"\x89PNG")
    assert "\n" in qr.terminal()
