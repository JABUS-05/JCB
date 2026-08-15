# JABUS Command Bridge (JCB)

A modular Bash-based network troubleshooting toolkit designed to help network engineers diagnose, verify, and troubleshoot network infrastructure quickly from the terminal.

JCB is being developed as both a practical network engineering tool and a learning project for understanding Bash scripting, Linux, networking, troubleshooting, and modular software development.

## Features

### Currently Available

- Connectivity diagnostics
- Interface diagnostics
- Network health reporting
- DNS diagnostics
- Gateway reachability testing
- IPv4 Internet connectivity testing
- Logging
- Modular diagnostic architecture

### Planned Diagnostics

- OSPF verification
- VLAN verification
- DHCP diagnostics
- ACL verification
- NAT verification
- IPv6 diagnostics
## Project Structure

```text
JCB/
├── assets/
│   ├── diagrams/
│   ├── logo.png
│   └── screenshots/
├── configs/
│   ├── cisco/
│   ├── mikrotik/
│   └── templates/
├── docs/
├── jcb.sh
├── lib/
│   ├── colors.sh
│   ├── functions.sh
│   ├── menu.sh
│   └── ui.sh
├── logs/
├── modules/
│   ├── acl.sh
│   ├── connectivity.sh
│   ├── dhcp.sh
│   ├── health.sh
│   ├── interface.sh
│   ├── nat.sh
│   ├── ospf.sh
│   └── vlan.sh
├── README.md
├── scripts/
└── tests/
```

## Current Diagnostics

### Connectivity Diagnostics

Checks basic network connectivity including:

- Active network interface
- Default gateway
- Gateway reachability
- DNS resolution

### Interface Diagnostics

Provides information about the active network interface including:

- Interface name
- Interface type
- Operational status
- Connection status
- MAC address
- IPv4 address
- Default gateway
- MTU

### Network Health Report

The Health Report combines multiple network checks into a single diagnostic view.

Current checks include:

- Network interface
- IPv4 address
- Default gateway
- Gateway reachability
- IPv4 Internet connectivity
- DNS resolution

Example:

```text
Network Health Report

Interface
✓ Interface            : wlp0s20f3
✓ IPv4 Address         : 10.250.206.140/24
✓ Default Gateway      : 10.250.206.218

Gateway Connectivity
✓ Gateway Reachability : PASS

Internet Connectivity
✓ IPv4 Internet        : PASS

DNS
✓ DNS Resolution       : PASS
```

## Diagnostic Philosophy

JCB follows a layered troubleshooting approach.

```text
Local Interface
      ↓
IPv4 Configuration
      ↓
Default Gateway
      ↓
Gateway Reachability
      ↓
Internet Connectivity
      ↓
DNS Resolution
      ↓
Performance Analysis
      ↓
Overall Network Health
```

This approach helps identify where a network problem occurs instead of simply reporting that the Internet is unavailable.

## Supported Infrastructure

JCB is designed to work as a general network troubleshooting toolkit.

Configuration and template support currently includes:

- Cisco
- MikroTik
- Generic network configuration templates

Additional platforms may be supported as the project develops.

## Status

🚧 Under Development

### Currently Working

- ✅ Modular project structure
- ✅ Connectivity diagnostics
- ✅ Interface diagnostics
- ✅ Network Health Report
- ✅ Gateway reachability testing
- ✅ IPv4 Internet connectivity testing
- ✅ DNS resolution testing
- ✅ Logging framework

### In Development

- 🚧 Health Report performance analysis
- 🚧 IPv6 diagnostics
- 🚧 DHCP diagnostics
- 🚧 VLAN verification
- 🚧 OSPF verification
- 🚧 ACL verification
- 🚧 NAT verification
- 🚧 Teaching/learning system

## Roadmap

### v0.1 — Core Diagnostics

- ✅ Project structure
- ✅ CLI interface
- ✅ Connectivity diagnostics
- ✅ Interface diagnostics
- ✅ Logging framework

### v0.2 — Network Health

- ✅ Network Health Report
- ✅ Gateway testing
- ✅ IPv4 Internet testing
- ✅ DNS testing
- 🚧 Latency analysis
- 🚧 Packet-loss analysis
- 🚧 IPv6 diagnostics
- 🚧 Overall health scoring

### v0.3 — Network Protocol Diagnostics

- 🚧 DHCP diagnostics
- 🚧 VLAN verification
- 🚧 OSPF verification
- 🚧 ACL verification
- 🚧 NAT verification

### v0.4 — Teaching System

- 🚧 JCB Teacher Mode
- 🚧 Networking explanations
- 🚧 Bash explanations
- 🚧 Troubleshooting lessons
- 🚧 Explain diagnostic results

### v1.0 — Stable Release

- Stable diagnostic modules
- Complete documentation
- Screenshots
- Example configurations
- Cisco configuration templates
- MikroTik configuration templates
- Testing framework

## Goals

- Build a modular CLI troubleshooting toolkit
- Automate repetitive network verification tasks
- Learn Bash scripting through a real-world project
- Learn Linux networking through practical diagnostics
- Develop software engineering skills through modular design
- Create a practical tool for network engineers
- Help engineers understand why a network problem occurs, not just detect that it exists

## Learning Focus

JCB is also a hands-on learning project covering:

- Bash scripting
- Linux networking
- IPv4 and IPv6
- DNS
- Routing
- VLANs
- DHCP
- OSPF
- ACLs
- NAT
- Network troubleshooting
- Git and version control
- Modular software design
- CLI application development

## Author

**Chukwuemeka Valentine**
