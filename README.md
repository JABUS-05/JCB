# JABUS Command Bridge (JCB)

JABUS Command Bridge (JCB) is a modular Bash-based network troubleshooting toolkit that helps network engineers diagnose, verify, and troubleshoot network infrastructure directly from the Linux terminal.

## Purpose

JCB is designed to simplify common network troubleshooting tasks by providing a structured command-line toolkit for checking connectivity, interfaces, routing, VLANs, DHCP, ACLs, NAT, and overall network health.

The project is also a practical learning project for developing Linux, Bash scripting, networking, automation, and software development skills.

## Features

- Connectivity diagnostics
- Interface diagnostics
- OSPF verification
- VLAN verification
- DHCP diagnostics
- ACL verification
- NAT verification
- Network health reporting
- Diagnostic logging
- Modular Bash architecture

## Project Structure

```text
JCB/
├── assets
│   ├── diagrams
│   ├── logo.png
│   └── screenshots
├── configs
│   ├── cisco
│   ├── mikrotik
│   └── templates
├── docs
├── jcb.sh
├── lib
│   ├── colors.sh
│   ├── functions.sh
│   ├── menu.sh
│   └── ui.sh
├── logs
├── modules
│   ├── acl.sh
│   ├── connectivity.sh
│   ├── dhcp.sh
│   ├── interface.sh
│   ├── nat.sh
│   ├── ospf.sh
│   └── vlan.sh
├── README.md
├── scripts
└── tests
```

## Installation

Clone the repository:

```bash
git clone git@github.com:JABUS-05/JCB.git
```

Enter the project directory:

```bash
cd JCB
```

Make the main script executable:

```bash
chmod +x jcb.sh
```

Run JCB:

```bash
./jcb.sh
```

> JCB is currently under active development. Some modules and features may not yet be fully implemented.

## Usage

Start JCB from the project directory:

```bash
./jcb.sh
```

JCB is designed around modular diagnostic functions. As development continues, individual troubleshooting modules will provide specialized checks for different areas of network infrastructure.

## Network Diagnostics

JCB is being developed to help engineers investigate areas such as:

- Host and gateway connectivity
- Network interfaces
- Routing and OSPF
- VLAN configuration
- DHCP operation
- ACL configuration
- NAT operation
- General network health

The goal is to reduce repetitive manual troubleshooting steps and provide useful diagnostic information directly from the terminal.

## Logging

JCB includes a logging system for storing diagnostic information and troubleshooting results.

Logs are stored in:

```text
logs/
```

This allows troubleshooting sessions and diagnostic results to be reviewed later.

## Configuration Templates

Vendor-specific configuration resources are organized under:

```text
configs/
├── cisco/
├── mikrotik/
└── templates/
```

The project structure is designed to allow support for multiple network vendors and configuration styles as JCB develops.

## Future Support

Planned areas of expansion include:

- Cisco IOS
- MikroTik RouterOS
- Additional vendor configuration templates
- Remote device diagnostics
- SSH-based troubleshooting
- Automated network health reports
- More advanced interface analysis
- Expanded testing and validation

## Development Philosophy

JCB is being developed incrementally.

The goal is not simply to create a collection of Bash commands, but to build a practical network engineering tool while developing skills in:

- Linux
- Bash scripting
- Computer networking
- Network troubleshooting
- Automation
- Git and GitHub
- Software project organization

## Status

🚧 **Under Development**

JCB is currently in active development. Features, modules, documentation, and testing will continue to evolve as the project grows.

## Roadmap

### v0.1 — Foundation

- ✅ Connectivity diagnostics
- ✅ Interface diagnostics
- ✅ Modular project structure
- ✅ Logging framework
- ✅ CLI interface foundation

### v0.2 — Network Health

- 🚧 Network Health Report
- DHCP diagnostics
- VLAN verification
- Improved diagnostic summaries

### v0.3 — Routing & Security

- OSPF verification
- ACL verification
- NAT verification
- Improved network validation

### v0.4 — Device Integration

- SSH-based device diagnostics
- Cisco integration
- MikroTik integration
- Configuration templates

### v1.0 — Stable Release

- Stable CLI experience
- Complete documentation
- Automated testing
- Screenshots and demonstrations
- Example configurations
- Improved error handling
- Release-ready project structure

## Screenshots

Screenshots and demonstrations will be added as JCB's interface and diagnostic reports mature.

They will be stored in:

```text
assets/screenshots/
```

## Documentation

Project documentation will be maintained in:

```text
docs/
```

This section will eventually contain detailed information about JCB's architecture, modules, diagnostics, and development process.

## Testing

Testing resources are organized under:

```text
tests/
```

As the project develops, automated and manual tests will be added to verify individual modules and diagnostic functions.

## Contributing

JCB is currently primarily a personal development project.

As the project matures, contribution guidelines will be added for developers and network engineers who want to improve the toolkit.

## License

A project license will be added before the first stable release.

## Author

**Chukwuemeka Valentine**

JABUS Command Bridge is being developed as a practical network engineering and automation project.# JABUS Command Bridge (JCB)

A modular Bash-based network troubleshooting toolkit designed to help network engineers diagnose, verify, and troubleshoot network infrastructure quickly from the terminal.

## Features

- Connectivity diagnostics
- Interface diagnostics
- OSPF verification
- VLAN verification
- DHCP diagnostics
- ACL verification
- NAT verification
- Health reporting
- Logging

## Project Structure

````
JCB/
├── assets
│   ├── diagrams
│   ├── logo.png
│   └── screenshots
├── configs
│   ├── cisco
│   ├── mikrotik
│   └── templates
├── docs
├── jcb.sh
├── lib
│   ├── colors.sh
│   ├── functions.sh
│   ├── menu.sh
│   └── ui.sh
├── logs
├── modules
│   ├── acl.sh
│   ├── connectivity.sh
│   ├── dhcp.sh
│   ├── interface.sh
│   ├── nat.sh
│   ├── ospf.sh
│   └── vlan.sh
├── README.md
├── scripts
└── tests
```

## Status

🚧 Under Development

## Goals

- Build a modular CLI troubleshooting toolkit
- Automate repetitive network verification tasks
- Learn Bash scripting through a real-world project
- Create a practical tool for network engineers

## Roadmap

### v0.1
- ✅ Connectivity diagnostics
- ✅ Interface diagnostics
- ✅ Modular project structure
- ✅ Logging framework

### v0.2
- 🚧 Network Health Report
- DHCP diagnostics
- VLAN verification

### v0.3
- OSPF verification
- ACL verification
- NAT verification

### v1.0
- Stable release
- Complete documentation
- Screenshots
- Example configuration templates

## Author

**Chukwuemeka Valentine**
