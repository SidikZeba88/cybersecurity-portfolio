# 03 – Secure Network Design & Windows Server Hardening

A defense-in-depth network for a fictional 30-person marketing and e-commerce company, plus hands-on hardening labs.

## Network design
- Perimeter firewall, **DMZ** for the public web server, internal LAN, **IDS/IPS**, **VPN with MFA**
- Segmented wireless with **WPA3** and a separate VLAN for Wi-Fi
- Built with the CIA triad and a smaller attack surface in mind

## Hands-on labs (see `screenshots/`)
- **Windows Server 2022 (VirtualBox):** password complexity, minimum length, maximum age and account lockout threshold (steps 01–04)
- **NTFS permissions:** least-privilege access on `HR_Docs` and `IT_Docs` folders (steps 05–09)
- **Windows Defender Firewall** inbound rules review (step 10) and **Windows Update** patching (step 11)
- **Cisco Packet Tracer:** VLANs for Admin, HR, IT and Guest on a multilayer switch, with **extended ACLs** that block HR and Guest from sensitive subnets. Ping tests confirm which paths are allowed and which are blocked (steps 12–15)

## Files
- `Secure_Network_Design_Assignment.pdf` and `Secure_Network_Design_Report.pdf`: write-ups
- `network_diagram.png`: network architecture
- `screenshots/`: lab evidence, steps 01–15
