import argparse
import getpass
import logging
import os
import pprint

from technicolorgateway import TechnicolorGateway
from technicolorgateway.datamodels import WifiQrCode


SECTIONS = {
    "system": ("System info", "get_system_info_modal"),
    "broadband": ("Broadband", "get_broadband_modal"),
    "internet": ("Internet / WAN", "get_internet_modal"),
    "connection": ("Connection diagnostics", "get_diagnostics_connection_modal"),
    "ports": ("Ethernet port statistics", "get_diagnostics_network_modal"),
    "devices": ("Network devices", "get_network_device_details"),
    "lan": ("LAN / DHCP", "get_ethernet_modal"),
    "wifi": ("Wireless", "get_wireless_modal"),
    "guest": ("Guest wireless", "get_guest_wireless_modal"),
    "qr": ("Wi-Fi QR code", "get_wifi_qrcode"),
    "guestqr": ("Guest Wi-Fi QR code", "get_guest_wifi_qrcode"),
    "firewall": ("Firewall", "get_firewall_modal"),
    "upnp": ("UPnP / NAT-PMP", "get_wanservices_modal"),
    "dmz": ("DMZ", "get_dmz_modal"),
    "parental": ("Parental control", "get_parental_modal"),
    "relay": ("DHCP relay", "get_relay_modal"),
    "vpn": ("L2TP/IPsec server", "get_l2tp_ipsec_server_modal"),
}


def _show(router: TechnicolorGateway, key: str) -> None:
    title, method = SECTIONS[key]
    print(f"\n=== {title} ===")
    try:
        result = getattr(router, method)()
        pprint.pprint(result, width=100)
        if isinstance(result, WifiQrCode):
            try:
                print(result.terminal())
            except ImportError as exc:
                print(exc)
    except Exception as exc:  # keep the session going if one page fails
        print(f"Failed: {exc!r}")


def main(argv=None) -> None:
    """Interactive browser for the data collected from the router."""
    parser = argparse.ArgumentParser(
        prog="technicolorgateway", description=main.__doc__
    )
    parser.add_argument("--host", default=os.getenv("ROUTER_IP", "192.168.1.1"))
    parser.add_argument("--port", default=os.getenv("ROUTER_PORT", "80"))
    parser.add_argument("--user", default=os.getenv("ROUTER_USER", "admin"))
    parser.add_argument(
        "--session-id",
        help="reuse an existing logged-in sessionID cookie instead of logging in",
    )
    parser.add_argument("--debug", action="store_true")
    args = parser.parse_args(argv)
    logging.basicConfig(level=logging.DEBUG if args.debug else logging.WARNING)

    router = TechnicolorGateway(args.host, args.port, args.user, None)
    if args.session_id:
        router._session.cookies.set("sessionID", args.session_id)
    else:
        router._password = os.getenv("ROUTER_PASSWORD") or getpass.getpass(
            f"Password for {args.user}@{args.host}: "
        )
        router.authenticate()
    print(f"Connected to {args.host}:{args.port}")

    keys = list(SECTIONS)
    try:
        while True:
            print("\nWhat do you want to see?")
            for i, key in enumerate(keys, 1):
                print(f"  {i:2}) {SECTIONS[key][0]}")
            print("   a) Everything\n   q) Quit")
            choice = input("> ").strip().lower()
            if choice in ("q", "quit", "exit", ""):
                break
            if choice == "a":
                for key in keys:
                    _show(router, key)
            elif choice.isdigit() and 1 <= int(choice) <= len(keys):
                _show(router, keys[int(choice) - 1])
            elif choice in SECTIONS:
                _show(router, choice)
            else:
                print("Unknown choice")
    except (KeyboardInterrupt, EOFError):
        print()
    finally:
        if not args.session_id:
            router.logout()


if __name__ == "__main__":
    main()
