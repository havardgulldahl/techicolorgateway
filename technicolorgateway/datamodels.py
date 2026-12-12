import ipaddress
import logging
import re
from dataclasses import Field, dataclass, field
from datetime import datetime, timedelta

import macaddress

logger = logging.getLogger(__name__)


@dataclass
class NetworkDevice:
    host_name: str
    dhcp_vendor_class: str | None
    dhcp_lease_ip: ipaddress.IPv4Address
    l3_interface: str
    connected_time: datetime
    state: str
    dhcp_tag: str
    device_type: str | None
    bytes_sent: int
    ipv6: ipaddress.IPv6Address | None
    port: str | None
    interface_type: str
    speed: str | None
    priority: int
    ssid: str | None
    dhcp_lease_time: int
    bytes_received: int | None
    delete: str
    radio: str | None
    friendly_name: str
    ip_address: ipaddress.IPv4Address
    pkts_sent: int
    firewall_zone: str
    pkts_received: int
    mac_address: macaddress.MAC
    l2_interface: str
    lease_type: str
    product_class: str | None
    paramindex: str
    host_type: str | None
    ipv4: ipaddress.IPv4Address
    lease_time_remaining: int
    interface_tag: str  # New field for the interface tag
    is_ethernet: bool = False
    is_guest: bool = False
    is_5ghz: bool = False
    is_24ghz: bool = False
    is_satellite: bool = False
    is_6ghz: bool = False
    backhaul_type: str | None = None
    device_connected_to_gw_eth: bool | None = None
    signal_strength: int | None = None

    @classmethod
    def from_dict(cls, data: dict, interface_tag: str) -> "NetworkDevice":
        # Convert ConnectedTime from Unix timestamp to datetime
        connected_time = datetime.fromtimestamp(int(data["ConnectedTime"]))

        logger.debug(f"Creating NetworkDevice from data: {data}")

        # Sometimes both the ipv4 and the IPaddress field contain two ip addresses
        # This seems like a bug in the router's API
        # On those occasions, the DhcpLeaseIP field is observed with one IP address
        try:
            ipv4 = ipaddress.IPv4Address(data["IPv4"]) if data["IPv4"] else None
        except ipaddress.AddressValueError:
            ipv4 = (
                ipaddress.IPv4Address(data["DhcpLeaseIP"])
                if data["DhcpLeaseIP"]
                else None
            )

        # Convert numeric strings to appropriate types
        return cls(
            host_name=data["HostName"],
            dhcp_vendor_class=data["DhcpVendorClass"] or None,
            dhcp_lease_ip=(
                ipaddress.IPv4Address(data["DhcpLeaseIP"])
                if data["DhcpLeaseIP"]
                else None
            ),
            l3_interface=data["L3Interface"],
            connected_time=connected_time,
            state=data["State"],
            dhcp_tag=data["DhcpTag"],
            device_type=data["DeviceType"] or None,
            bytes_sent=int(data["BytesSent"]),
            ipv4=ipv4,
            ipv6=ipaddress.IPv6Address(data["IPv6"]) if data["IPv6"] else None,
            port=data["Port"] or None,
            interface_type=data["InterfaceType"],
            speed=data["Speed"] or None,
            priority=int(data["Priority"]),
            ssid=data["SSID"] or None,
            dhcp_lease_time=int(data["DhcpLeaseTime"] or 0),
            bytes_received=int(data["BytesReceived"] or 0),
            delete=data["Delete"],
            radio=data["Radio"] or None,
            friendly_name=data["FriendlyName"],
            ip_address=ipv4,
            pkts_sent=int(data["PktsSent"]),
            firewall_zone=data["FirewallZone"],
            pkts_received=int(data["PktsReceived"]),
            mac_address=macaddress.MAC(data["MACAddress"]),
            l2_interface=data["L2Interface"],
            lease_type=data["LeaseType"],
            product_class=data.get("ProductClass") or None,
            paramindex=data["paramindex"],
            host_type=data["HostType"] or None,
            lease_time_remaining=int(data["LeaseTimeRemaining"]),
            interface_tag=interface_tag,  # Add the interface tag,
            is_ethernet="ethernet" in interface_tag,
            is_guest="guest" in interface_tag,
            is_5ghz="wifi5" in interface_tag,
            is_24ghz="wifi2" in interface_tag,
            is_satellite="cpewan-id" in data["DhcpTag"],
            is_6ghz="wifi6" in interface_tag,
            backhaul_type=data.get("BackhaulType") or None,
            device_connected_to_gw_eth=_flag(data.get("DeviceConnectedToGWEth")),
            signal_strength=(
                int(data["signalStrength"])
                if data.get("signalStrength", "").lstrip("-").isdigit()
                else None
            ),
        )


@dataclass
class SystemInfo:
    product_vendor: str | None
    product_name: str | None
    serial_number: str | None
    software_version: str | None
    uptime_since_last_reboot: str | None
    uptime: timedelta | None
    firmware_version: str | None
    hardware_version: str | None
    mac_address: macaddress.MAC
    memory_usage: float | None
    cpu_usage: float | None
    reboot_cause: str | None
    power_saving: bool | None = None

    @staticmethod
    def parse_time_string(time_string: str | None) -> timedelta | None:
        """Parse uptime time string into a timedelta object."""
        if not time_string:
            return None

        # Dictionary to map units to their singular form
        unit_mapping = {
            "days": "day",
            "hours": "hour",
            "minutes": "minute",
            "seconds": "second",
        }

        # Initialize time components
        components = {unit: 0 for unit in unit_mapping.keys()}

        # Regular expression to match number and unit pairs
        pattern = r"(\d+)\s+(day|hour|minute|second)s?"
        matches = re.findall(pattern, time_string, re.IGNORECASE)

        for value, unit in matches:
            # Convert unit to plural form for our dictionary
            unit_plural = next(
                plural
                for plural, singular in unit_mapping.items()
                if singular.startswith(unit.lower())
            )
            components[unit_plural] = int(value)

        return timedelta(
            days=components["days"],
            hours=components["hours"],
            minutes=components["minutes"],
            seconds=components["seconds"],
        )

    @staticmethod
    def parse_percent(percent_string: str | None) -> float | None:
        """Parse a percentage string into a float."""
        if not percent_string:
            return None
        match = re.match(r"(\d+(?:\.\d+)?)\s*%", percent_string)
        return float(match.group(1)) / 100 if match else None

    @classmethod
    def from_dict(cls, data: dict) -> "SystemInfo":
        """Create a SystemInfo instance from a dictionary."""
        uptime_str = data.get("Uptime since last reboot")
        return cls(
            product_vendor=data.get("Product Vendor"),
            product_name=data.get("Product Name"),
            serial_number=data.get("Serial Number"),
            software_version=data.get("Software Version"),
            uptime_since_last_reboot=uptime_str,
            uptime=cls.parse_time_string(uptime_str),
            firmware_version=data.get("Firmware Version"),
            hardware_version=data.get("Hardware Version"),
            mac_address=(
                macaddress.MAC(data["MAC Address"]) if data.get("MAC Address") else None
            ),
            memory_usage=cls.parse_percent(data.get("Memory Usage")),
            cpu_usage=cls.parse_percent(data.get("CPU Usage")),
            reboot_cause=data.get("Reboot Cause"),
            power_saving=_flag(data.get("PowerSaving Mode")),
        )


@dataclass
class DiagnosticsConnection:
    wan_enable: str | None
    wan_available: str | None
    ip_version_4_address: ipaddress.IPv4Address | None
    ip_version_6_address: ipaddress.IPv6Address | None
    next_hop_ping: bool | None
    first_dns_server_ping: bool | None
    second_dns_server_ping: bool | None
    next_hop_ping_ipv6: bool | None = None
    first_dns_server_ping_ipv6: bool | None = None
    second_dns_server_ping_ipv6: bool | None = None

    @staticmethod
    def parse_ping(ping_string: str | None) -> bool | None:
        """Parse a ping result string into a boolean"""
        if ping_string is None:
            return None
        elif ping_string == "Ongoing":
            return None
        return ping_string == "Success"

    @classmethod
    def from_dict(cls, data: dict) -> "DiagnosticsConnection":
        """Create a DiagnosticsConnection instance from a dictionary."""
        _ipv4 = data.get("IP Version 4 Address")
        _ipv6 = data.get("IP Version 6 Address")
        return cls(
            wan_enable=data.get("WAN Enable", data.get("WAN Operational State")),
            wan_available=data.get("WAN Available", data.get("WAN Config Available")),
            ip_version_4_address=(
                ipaddress.IPv4Address(_ipv4)
                if _ipv4 and _ipv4 != "No Address Assigned"
                else None
            ),
            ip_version_6_address=(
                ipaddress.IPv6Address(_ipv6)
                if _ipv6 and _ipv6 != "No Address Assigned"
                else None
            ),
            next_hop_ping=cls.parse_ping(data.get("Next Hop Ping")),
            first_dns_server_ping=cls.parse_ping(data.get("First DNS Server Ping")),
            second_dns_server_ping=cls.parse_ping(data.get("Second DNS Server Ping")),
            next_hop_ping_ipv6=cls.parse_ping(data.get("Next Hop Ping IPV6")),
            first_dns_server_ping_ipv6=cls.parse_ping(
                data.get("First DNS Server IPV6 Ping")
            ),
            second_dns_server_ping_ipv6=cls.parse_ping(
                data.get("Second DNS Server IPV6 Ping")
            ),
        )


def _flag(value: str | None) -> bool | None:
    """Router flags are "0"/"1" strings."""
    if value is None or value == "":
        return None
    return value in ("1", "true", "True")


def _ip(cls, value: str | None):
    return cls(value) if value else None


@dataclass
class InternetStatus:
    status: str | None
    ipv4_address: ipaddress.IPv4Address | None
    gateway: ipaddress.IPv4Address | None
    dns_servers: list[ipaddress.IPv4Address]
    ipv6_address: ipaddress.IPv6Address | None
    ipv6_prefix: str | None
    ipv6_dns: list[ipaddress.IPv6Address]
    lease_obtained: datetime | None
    lease_expires: datetime | None
    # "DHCP statistics" (advanced view): label -> (uploaded, downloaded)
    statistics: dict[str, tuple[int, int]] = field(default_factory=dict)

    STATISTICS = (
        "Discard Packets",
        "Broadcast Packets",
        "Multicast Packets",
        "Unicast Packets",
        "Packets",
        "Errors",
        "Bytes",
    )

    @staticmethod
    def _dt(value: str | None) -> datetime | None:
        try:
            return datetime.strptime(value, "%Y-%m-%d %H:%M:%S") if value else None
        except ValueError:
            return None

    @classmethod
    def from_dict(cls, data: dict) -> "InternetStatus":
        """Create from the ``settings`` part of a parsed modal."""

        def addrs(addr_cls, value):
            return [addr_cls(a) for a in (value or "").split(",") if a.strip()]

        return cls(
            status=data.get("Status"),
            ipv4_address=_ip(ipaddress.IPv4Address, data.get("IPv4 address")),
            gateway=_ip(ipaddress.IPv4Address, data.get("Gateway")),
            dns_servers=addrs(ipaddress.IPv4Address, data.get("DNS Servers")),
            ipv6_address=_ip(ipaddress.IPv6Address, data.get("IPv6 address")),
            ipv6_prefix=data.get("IPv6 Prefix"),
            ipv6_dns=addrs(ipaddress.IPv6Address, data.get("IPv6 DNS")),
            lease_obtained=cls._dt(data.get("Lease obtained")),
            lease_expires=cls._dt(data.get("Lease expires")),
            statistics={
                label: (int(m[0]), int(m[1]))
                for label in cls.STATISTICS
                if (m := re.findall(r"\d+", data.get(label, ""))) and len(m) >= 2
            },
        )


@dataclass
class LanSettings:
    ipv4_address: ipaddress.IPv4Address | None
    subnet_mask: str | None
    ipv6_state: str | None
    dhcp_state: str | None
    dhcp_start: ipaddress.IPv4Address | None
    dhcp_end: ipaddress.IPv4Address | None
    lease_time: str | None
    network_address: ipaddress.IPv4Address | None = None
    ipv6_prefix: str | None = None
    ipv6_received_prefix: str | None = None

    @classmethod
    def from_fields(cls, f: dict, settings: dict | None = None) -> "LanSettings":
        """Create from the ``fields`` part of a parsed modal. ``settings`` (the
        label-keyed part) adds the read-only network and prefix values."""
        settings = settings or {}
        return cls(
            ipv4_address=_ip(ipaddress.IPv4Address, f.get("localdevIP")),
            subnet_mask=f.get("localdevmask"),
            ipv6_state=f.get("dhcpv6State"),
            dhcp_state=f.get("dhcpv4State"),
            dhcp_start=_ip(ipaddress.IPv4Address, f.get("dhcpStartAddresslan")),
            dhcp_end=_ip(ipaddress.IPv4Address, f.get("dhcpEndAddresslan")),
            lease_time=f.get("leaseTimelan"),
            network_address=_ip(ipaddress.IPv4Address, settings.get("Network address")),
            ipv6_prefix=settings.get("IPv6 Prefix"),
            ipv6_received_prefix=settings.get("IPv6 Network Received Prefix"),
        )


@dataclass
class FirewallSettings:
    level: str | None
    answer_ipv4_ping: bool | None
    answer_ipv6_ping: bool | None
    outgoing_policy: str | None
    incoming_policy: str | None

    @classmethod
    def from_fields(cls, f: dict) -> "FirewallSettings":
        return cls(
            level=f.get("fw_level"),
            answer_ipv4_ping=_flag(f.get("fwv4_ping")),
            answer_ipv6_ping=_flag(f.get("fwv6_ping")),
            outgoing_policy=f.get("fw_outgoing_policy"),
            incoming_policy=f.get("fw_incoming_policy"),
        )


@dataclass
class WirelessSettings:
    split_ssid: bool | None
    enabled: bool | None
    ssid: str | None
    broadcast_ssid: bool | None
    security_mode: str | None
    password: str | None
    acl_mode: str | None
    guest: bool = False

    @classmethod
    def from_fields(cls, f: dict, ap: str = "cred0") -> "WirelessSettings":
        """Create from the ``fields`` of a parsed modal.

        ``ap`` is the field suffix: ``cred0`` for the home network (2.4 GHz,
        merged with 5 GHz unless split) and ``cred3`` for the guest network.
        """
        return cls(
            split_ssid=_flag(f.get("split_ssid")),
            enabled=_flag(f.get(f"ap_enabled{ap}")),
            ssid=f.get(f"ssid{ap}"),
            broadcast_ssid=_flag(f.get(f"ap_broadcast_ssid{ap}")),
            security_mode=f.get(f"security{ap}"),
            password=f.get(f"wpa_psk{ap}"),
            acl_mode=f.get(f"acl_mode{ap}"),
            guest=ap == "cred3",
        )


@dataclass
class WanServices:
    upnp_enabled: bool | None
    natpmp_enabled: bool | None
    secure_mode: bool | None
    igd_version: str | None

    @classmethod
    def from_fields(cls, f: dict) -> "WanServices":
        return cls(
            upnp_enabled=_flag(f.get("upnp_status")),
            natpmp_enabled=_flag(f.get("upnp_natpmp")),
            secure_mode=_flag(f.get("upnp_secure_mode")),
            igd_version=f.get("upnp_igd_version"),
        )


@dataclass
class DmzSettings:
    enabled: bool | None
    destination: str | None

    @classmethod
    def from_fields(cls, f: dict) -> "DmzSettings":
        return cls(enabled=_flag(f.get("DMZ_enabled")), destination=f.get("DMZ_flag"))


@dataclass
class ParentalSettings:
    enabled: bool | None

    @classmethod
    def from_fields(cls, f: dict) -> "ParentalSettings":
        return cls(enabled=_flag(f.get("sitesEnabled")))


@dataclass
class RelaySettings:
    enabled: bool | None
    server_ip: str | None
    local_ip: str | None
    interface: str | None

    @classmethod
    def from_fields(cls, f: dict) -> "RelaySettings":
        return cls(
            enabled=_flag(f.get("uciRelayStatus")),
            server_ip=f.get("uciRelayServerIp") or None,
            local_ip=f.get("uciRelayLocalIp") or None,
            interface=f.get("uciRelayInterface"),
        )


@dataclass
class L2tpIpsecServerSettings:
    enabled: bool | None
    pre_shared_key: str | None
    local_ip: str | None
    remote_ip_start: str | None
    remote_ip_end: str | None
    proxy_arp: bool | None

    @classmethod
    def from_fields(cls, f: dict) -> "L2tpIpsecServerSettings":
        return cls(
            enabled=_flag(f.get("vpnserver_enable")),
            pre_shared_key=f.get("ipsec_psk"),
            local_ip=f.get("local_ip"),
            remote_ip_start=f.get("remote_ip_start"),
            remote_ip_end=f.get("remote_ip_end"),
            proxy_arp=_flag(f.get("proxyarp")),
        )


@dataclass
class NetworkPort:
    name: str
    connected: bool
    speed: str | None
    rx_bytes: str
    tx_bytes: str
    rx_packets: int
    tx_packets: int
    rx_errors: int
    tx_errors: int

    @classmethod
    def from_cells(cls, cells: dict) -> "NetworkPort":
        """Create from a ``{column title: text}`` mapping of one table row."""
        status = cells.get("Connected Status", "")
        speed = re.search(r"\d+(?:\.\d+)?\s*[GMK]bps", status)
        return cls(
            name=cells["Interface"],
            connected=status.strip().lower().startswith("connected"),
            speed=speed.group(0) if speed else None,
            rx_bytes=cells.get("Rx Bytes", ""),
            tx_bytes=cells.get("Tx Bytes", ""),
            rx_packets=int(cells.get("Rx Packets") or 0),
            tx_packets=int(cells.get("Tx Packets") or 0),
            rx_errors=int(cells.get("Rx Errors") or 0),
            tx_errors=int(cells.get("Tx Errors") or 0),
        )


@dataclass
class WifiQrCode:
    """Wi-Fi join QR code. The router builds it in the browser from
    ``payload``; the image is rendered here (needs the optional ``segno``)."""

    payload: str
    ssid: str | None
    password: str | None
    frequency: str | None
    guest: bool

    @staticmethod
    def _qr(payload: str):
        try:
            import segno
        except ImportError as exc:
            raise ImportError(
                "Rendering QR codes needs segno: pip install segno"
            ) from exc
        return segno.make(payload, error="m")

    def to_png(self, path: str, scale: int = 8) -> None:
        self._qr(self.payload).save(path, kind="png", scale=scale, border=4)

    def to_svg(self, path: str, scale: int = 8) -> None:
        self._qr(self.payload).save(path, kind="svg", scale=scale, border=4)

    def terminal(self) -> str:
        """The QR code as text that can be scanned from a terminal."""
        import io

        out = io.StringIO()
        self._qr(self.payload).terminal(out=out, compact=True)
        return out.getvalue()
