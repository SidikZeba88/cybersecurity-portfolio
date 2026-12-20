# 01 – Network Design: TechLink Solutions (Cisco Packet Tracer)

Design and build of a segmented, scalable network for a fictional mid-sized company.

## What I did
- Split `192.168.0.0/24` into subnets with **VLSM** to cut IP address waste:

  | Purpose | Network | Mask |
  |---|---|---|
  | PCs | 192.168.0.0 | /26 |
  | Printers | 192.168.0.64 | /28 |
  | Servers | 192.168.0.80 | /28 |
  | Router-to-router link | separate point-to-point subnet | |

- Configured **DHCP** for clients and static addressing for routers and servers
- Enabled **RIPv2** dynamic routing on both routers over a serial link
- Verified with `ping`, `show ip route` and `show ip protocols`, and troubleshot DHCP requests across subnets

A smaller two-router lab (`Two_Router_Lab.pkt`) practices inter-subnet routing and ping testing.

## Files
- `TechLink_Network_Design_Report.pdf`: full write-up
- `TechLink_Network_Project.pkt` and `Two_Router_Lab.pkt`: Packet Tracer files (open with Cisco Packet Tracer)
- `screenshots/`: topologies and connectivity tests
