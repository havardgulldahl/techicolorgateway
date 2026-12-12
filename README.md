## Technicolor Gateway Scraper library 
## Feature fork

This is a fork of https://github.com/shaiu/techicolorgateway with the intention to expose everything from the web gui that makes sense to add. 

Device tested: 

- Telia F1 (Technicolor/Vantiva EWA1330, hardware GCNT-X), firmware 23.1.b (`23.1.b.0448-7241020-20260528092244`)

Version 2.0 is an alpha (`2.0.0a0+hg`). It no longer depends on `robobrowser`; HTTP is done with `requests`.

### How to use it


    import technicolorgateway
    import os

    # Get the router's details from environment variables
    router_ip = os.getenv("ROUTER_IP", "192.168.1.1")
    router_port = os.getenv("ROUTER_PORT", "80")
    router_user = os.getenv("ROUTER_USER", "User")
    router_password = os.getenv("ROUTER_PASSWORD", "admin")


    router = technicolorgateway.TechnicolorGateway(
        router_ip, router_port, router_user, router_password
    )
    router.authenticate()

    # print all information about the router

    print(router.get_broadband_modal())
    print(router.get_device_modal())
    print(router.get_system_info_modal())
    print(router.get_diagnostics_connection_modal())
    print(router.get_diagnostics_network_modal())  # per-port statistics

    # settings (read-only for now), returned as dataclasses
    print(router.get_internet_modal())
    print(router.get_ethernet_modal())   # LAN IP and DHCP server
    print(router.get_firewall_modal())
    print(router.get_wireless_modal())   # home Wi-Fi, includes the password
    print(router.get_wireless_modal(guest=True))  # guest Wi-Fi

    # Wi-Fi join QR code (needs `pip install segno`)
    qr = router.get_wifi_qrcode(guest=True)  # qr.payload is the "WIFI:T:WPA;S:...;P:...;;" string
    qr.to_png("guest.png")   # or qr.to_svg("guest.svg"), or print(qr.terminal())
    print(router.get_wanservices_modal())  # UPnP / NAT-PMP
    print(router.get_dmz_modal())
    print(router.get_parental_modal())
    print(router.get_relay_modal())
    print(router.get_l2tp_ipsec_server_modal())

    # any other /modals/<name>.lp page, as {"settings": {label: value}, "fields": {input: value}}
    print(router.get_modal("tod-modal"))
 
    router.logout()


### Interactive mode

    python -m technicolorgateway --host 192.168.1.1 --user admin

Prompts for the password (or reads `ROUTER_PASSWORD`) and shows a menu of everything collected. Use `--session-id <sessionID cookie>` to reuse an already logged-in session. Output includes secrets such as the Wi-Fi password.

### Tests

    pip install -r requirements.txt
    pytest

Fixtures in `tests/resources/live/` are anonymized captures from the firmware above.

## TODO

[ ] Write settings (only reading is implemented)
[ ] Parse the Time of Day (`tod-modal.lp`) table

[ ] Integrate https://github.com/Ansuel/tch-nginx-gui
[ ] Integrate http://192.168.1.1/modals/logviewer-modal.lp?process=miniupnpd
[ ] Investigate the Smart Control app, and its requests to control.telia.zone   (e.g. https://control.telia.zone/api/v1/events/?transport=polling&b64=1&EIO=4)