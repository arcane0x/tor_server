# 🧅 tor_server

A collection of shell scripts to automate the setup and configuration of a Tor server on Linux. Designed to get a Tor node (relay or hidden service) up and running with minimal manual effort.

---

## 📁 Repository Structure

```
tor_server/
├── setup_code/       # Shell scripts for Tor installation & configuration
└── README.md
```

---

## ⚙️ Prerequisites

- A Debian/Ubuntu-based Linux system (or compatible distro)
- `sudo` / root privileges
- Internet access

---

## 🚀 Quick Start

Clone the repository and run the setup script:

```bash
git clone https://github.com/arcane0x/tor_server.git
cd tor_server/setup_code
chmod +x *.sh
sudo ./setup.sh
```

> **Note:** Always review shell scripts before running them with root privileges.

---

## 🔧 What the Scripts Do

- Install Tor and required dependencies via the system package manager
- Configure `/etc/tor/torrc` with sane defaults
- Set up a Tor relay or hidden service as needed
- Enable and start the Tor service via `systemd`

---

## ⚠️ Legal Notice

Running a Tor **exit relay** may expose you to legal scrutiny depending on your jurisdiction and ISP. It is your responsibility to understand and comply with local laws before operating a Tor exit node. Running a **middle relay** or **hidden service** is generally considered lower-risk.

---

## 🛡️ Security Tips

- Keep your system and Tor installation up to date
- Restrict SSH access to the server
- Monitor your node with [`nyx`](https://nyx.torproject.org/) (a terminal-based Tor status monitor)
- Do not run other sensitive services on the same machine as a Tor exit relay

---

## 📚 Resources

- [Tor Project Official Site](https://www.torproject.org/)
- [Tor Relay Guide](https://community.torproject.org/relay/)
- [torrc Configuration Reference](https://2019.www.torproject.org/docs/tor-manual.html.en)
- [Nyx — Tor Monitor](https://nyx.torproject.org/)

---

## 📄 License

This project is open source. Feel free to fork, modify, and contribute.

---

> **Disclaimer:** This project is intended for educational and research purposes. The author is not responsible for any misuse.
