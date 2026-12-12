import binascii
import json
import logging
import traceback
from urllib.parse import urlencode

import requests
from bs4 import BeautifulSoup

from technicolorgateway import mysrp as srp
from technicolorgateway.datamodels import (
    DmzSettings,
    FirewallSettings,
    InternetStatus,
    L2tpIpsecServerSettings,
    LanSettings,
    ParentalSettings,
    RelaySettings,
    WanServices,
    WifiQrCode,
    WirelessSettings,
)
from technicolorgateway.modal import (
    get_device_modal,
    get_broadband_modal,
    get_system_info_modal,
    get_diagnostics_connection_modal,
    get_network_devices,
    get_modal_settings,
    get_wifi_qrcode_modal,
    get_diagnostics_network_modal,
)

_LOGGER = logging.getLogger(__name__)

__version__ = "2.0.0a0+hg"

USER_AGENT = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (XHTML, like Gecko) Version/17.6 Safari/605.1.15"


class TechnicolorGateway:
    def __init__(self, host, port, user, password) -> None:
        self._host = host
        self._port = port
        self._uri = f'http://{host}:{port}'
        self._user = user
        self._password = password
        self._csrf_token = None
        self._session = self._new_session()

    def _new_session(self) -> requests.Session:
        session = requests.Session()
        session.headers.update(
            {
                "User-Agent": USER_AGENT,
                "Referer": self._uri,
                "X-Requested-With": "XMLHttpRequest",
            }
        )
        return session

    def _get(self, path: str, params: dict | None = None) -> str:
        """GET a path (or absolute URL) and return the decoded body."""
        url = path if path.startswith("http") else f"{self._uri}{path}"
        return self._session.get(url, params=params).content.decode()

    def srp6authenticate(self):

        response = self._session.get(self._uri)
        _LOGGER.debug(f"Conn status: {response.status_code}")
        if response.status_code == 503:
            _LOGGER.error("Router returned HTTP status 503")
            # TODO: handle or raise?
            raise Exception("Router is not accepting connections")
        token_tag = BeautifulSoup(response.text, "html.parser").find(
            "meta", attrs={"name": "CSRFtoken"}
        )
        try:
            token = token_tag["content"]
            _LOGGER.debug("Got CSRF token: %s", token)
            self._csrf_token = token
        except TypeError as e:
            _LOGGER.error("Could not find CSRF token in response")
            raise Exception("Could not find CSRF token in response") from e

        usr = srp.User(
            self._user, self._password, hash_alg=srp.SHA256, ng_type=srp.NG_2048
        )
        uname, A = usr.start_authentication()
        _LOGGER.debug('A value %s', binascii.hexlify(A))

        response = self._session.post(
            f"{self._uri}/authenticate",
            data=urlencode({"CSRFtoken": token, "I": uname, "A": binascii.hexlify(A)}),
        )
        _LOGGER.debug("response %s", response)
        j = response.json()
        _LOGGER.debug("Challenge received: %s", j)

        M = usr.process_challenge(binascii.unhexlify(j['s']), binascii.unhexlify(j['B']))
        _LOGGER.debug("M value %s", binascii.hexlify(M))
        response = self._session.post(
            f"{self._uri}/authenticate",
            data=urlencode({"CSRFtoken": token, "M": binascii.hexlify(M)}),
        )
        _LOGGER.debug("response %s", response)
        j = response.json()
        _LOGGER.debug("Got response %s", j)

        if 'error' in j:
            raise Exception("Unable to authenticate (check password?), message:", j)

        usr.verify_session(binascii.unhexlify(j['M']))
        if not usr.authenticated():
            raise Exception("Unable to authenticate")

    def authenticate(self):
        try:
            _LOGGER.info("trying srp6authenticate")
            self.srp6authenticate()
            _LOGGER.info("srp6authenticate success")
            return True

        except Exception as exception:
            _LOGGER.error("Authentication failed. Exception: %s", exception)
            _LOGGER.info("trying to simple authenticate")
            response = self._session.post(
                self._uri, data={"username": self._user, "password": self._password}
            )
            _LOGGER.debug("simple: response %s", response)
            if response.status_code == 200:
                _LOGGER.info("simple authenticate success")
                return True
            traceback.print_exc()
            raise

    def get_device_modal(self):
        _LOGGER.debug("trying to device-modal")
        data = self.get_device_modals(f"{self._uri}/modals/device-modal.lp")
        if len(data) == 0:
            _LOGGER.debug("trying to ipv6devices-modal")
            data = self.get_device_modals(f"{self._uri}/modals/ipv6devices-modal.lp")
        return data

    def get_device_modals(self, device_modal):
        _LOGGER.debug("get_device_modals")
        content = self._get(device_modal)
        _LOGGER.debug("first and last rows of content")
        _LOGGER.debug(f"{content[:30]}")
        _LOGGER.debug(f"{content[:-30]}")
        return get_device_modal(content)

    def get_network_device_details(self):
        content = self._get("/modals/device-modal.lp")
        return get_network_devices(content)

    def get_broadband_modal(self):
        content = self._get("/modals/broadband-modal.lp")
        return get_broadband_modal(content)

    def get_system_info_modal(self):
        """Open System info modal and return the properties as a dict. Depending
        on your hardware model, this may include the following keys:
            "Product Vendor",
            "Product Name",
            "Serial Number",
            "Software Version",
            "Uptime since last reboot",
            "Firmware Version",
            "Hardware Version",
            "MAC Address",
            "Memory Usage",
            "CPU Usage",
            "Reboot Cause",
        """
        content = self._get("/modals/system-info-modal.lp")
        return get_system_info_modal(content)

    def get_diagnostics_connection_modal(self):
        """Open Diagnostics Connection modal and return connection check as a
        dict. Depending on your hardware model, this may include the following
        keys:
            'WAN Enable', 'WAN Available', 'IP Version 4 Address', 'IP Version 6
            Address', 'Next Hop Ping', 'First DNS Server Ping', 'Second DNS
            Server Ping'
        """

        content = self._get("/modals/diagnostics-connection-modal.lp")
        return get_diagnostics_connection_modal(content)

    def get_modal(self, name: str, params: dict | None = None) -> dict:
        """Fetch any ``/modals/<name>.lp`` page and return its settings as
        ``{"settings": {label: value}, "fields": {input_name: value}}``."""
        content = self._get(f"/modals/{name}.lp", params)
        return get_modal_settings(content)

    def get_internet_modal(self) -> InternetStatus:
        return InternetStatus.from_dict(self.get_modal("internet-modal")["settings"])

    def get_ethernet_modal(self) -> LanSettings:
        """Local network (LAN IP, DHCP server) settings."""
        modal = self.get_modal("ethernet-modal")
        return LanSettings.from_fields(modal["fields"], modal["settings"])

    def get_firewall_modal(self) -> FirewallSettings:
        return FirewallSettings.from_fields(self.get_modal("firewall-modal")["fields"])

    def get_wireless_modal(self, guest: bool = False) -> WirelessSettings:
        """Wi-Fi settings for the home network, or the guest network."""
        modal = self.get_modal(
            "wireless-ap-modal-newEM", {"type": "guest" if guest else "home"}
        )
        return WirelessSettings.from_fields(
            modal["fields"], "cred3" if guest else "cred0"
        )

    def get_wifi_qrcode(self, guest: bool = False) -> WifiQrCode:
        """The Wi-Fi join QR code for the home or guest network. Use
        ``.to_png(path)``, ``.to_svg(path)`` or ``.terminal()`` to render it."""
        iface = "cred3" if guest else "cred0"
        content = self._get(
            "/modals/wireless-qrcode-modal.lp",
            {
                "iface": iface,
                "broadcastiface": iface,
                "ispremium": "false",
                "splitState": "0",
                "isCompatibility": "nil",
                "band6gOnly": "1",
            },
        )
        return get_wifi_qrcode_modal(content)

    def get_guest_wifi_qrcode(self) -> WifiQrCode:
        return self.get_wifi_qrcode(guest=True)

    def get_guest_wireless_modal(self) -> WirelessSettings:
        return self.get_wireless_modal(guest=True)

    def get_wanservices_modal(self) -> WanServices:
        """UPnP / NAT-PMP settings."""
        return WanServices.from_fields(self.get_modal("wanservices-modal")["fields"])

    def get_dmz_modal(self) -> DmzSettings:
        return DmzSettings.from_fields(self.get_modal("dmz-modal")["fields"])

    def get_parental_modal(self) -> ParentalSettings:
        return ParentalSettings.from_fields(self.get_modal("parental-modal")["fields"])

    def get_relay_modal(self) -> RelaySettings:
        return RelaySettings.from_fields(self.get_modal("relay-modal")["fields"])

    def get_l2tp_ipsec_server_modal(self) -> L2tpIpsecServerSettings:
        return L2tpIpsecServerSettings.from_fields(
            self.get_modal("l2tp-ipsec-server-modal")["fields"]
        )

    def get_diagnostics_network_modal(self):
        """Per-port ethernet statistics as a list of NetworkPort."""
        content = self._get("/modals/diagnostics-network-modal.lp")
        return get_diagnostics_network_modal(content)

    def logout(self):
        self._session.post(
            f"{self._uri}/", data={"CSRFtoken": self._csrf_token, "do_signout": 1}
        )
        self._session = self._new_session()
