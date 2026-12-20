# Network

The home network is split into VLANs so that a compromised IoT bulb or a guest's phone cannot reach my servers or my laptop.

> All addresses below are **examples** (`10.10.<VLAN>.0/24`). The real addressing plan is not published.

## VLANs

| VLAN | Name | Example subnet | What lives there |
|---:|---|---|---|
| 10 | `MGTG_Gestion` | `10.10.10.0/24` | Router, managed switches, Wi-Fi access points |
| 30 | `LAN_Principal` | `10.10.30.0/24` | Laptops, phones and tablets for daily use |
| 40 | `IOT_Domotica` | `10.10.40.0/24` | Smart bulbs, plugs, speakers, Smart TV, appliances |
| 50 | `NAS_Storage` | `10.10.50.0/24` | Storage, backups, network shares and containers |
| 99 | `Invitados` | `10.10.99.0/24` | Guest Wi-Fi, Internet only |

Every VLAN uses `.1` as its gateway.

## Topology

```mermaid
flowchart TB
    ISP[ISP router] --- R
    R[Wi-Fi 6 router<br/>gateway for all VLANs] ---|trunk 10,30,40,50,99| SW[Managed switch]
    SW ---|trunk| PVE[Proxmox node]
    SW ---|access 30| PC[Laptops / PCs]
    R -.Wi-Fi SSIDs.-> WIFI[Main · IoT · Guests]
```

On Proxmox, making `vmbr0` a **VLAN-aware bridge** lets each container get its VLAN tag in its own network settings, so services can be placed in the right segment without extra NICs.

## Firewall policy (intent)

The goal is *default deny between VLANs*, opening only what is needed.

| From ↓ / To → | MGMT 10 | LAN 30 | IoT 40 | NAS 50 | Guests 99 | Internet |
|---|:-:|:-:|:-:|:-:|:-:|:-:|
| **MGMT 10** | ✅ | ✅ | ✅ | ✅ | ❌ | ✅ |
| **LAN 30** | ⚠️ admin only | ✅ | ✅ | ✅ | ❌ | ✅ |
| **IoT 40** | ❌ | ❌ | ✅ | ⚠️ Home Assistant only | ❌ | ✅ |
| **NAS 50** | ❌ | ❌ | ⚠️ Home Assistant only | ✅ | ❌ | ✅ |
| **Guests 99** | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |

⚠️ = allowed only for specific hosts/ports. Turning this table into real, tested rules is tracked in the issues.

## DNS

AdGuard Home (CT 111) is the DNS server handed out by DHCP. It blocks ads and trackers for every device on the network, including the ones where you cannot install an ad blocker (Smart TV, IoT).
