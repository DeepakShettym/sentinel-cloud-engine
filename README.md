# Sentinel Engine v3.0: Cloud-Native High-Performance C++ Backend

![C++](https://img.shields.io/badge/C++-17-blue.svg)
![Docker](https://img.shields.io/badge/Docker-Enabled-blue)
![Terraform](https://img.shields.io/badge/Terraform-Infrastructure-purple)
![AWS](https://img.shields.io/badge/AWS-EC2_Deployed-orange)

Sentinel Engine is a high-performance inference server skeleton built in C++. It demonstrates the transition from a local-only Unix Domain Socket architecture to a globally accessible, containerized cloud service.



## 🏗️ Project Architecture

This project spans the entire DevOps lifecycle:
- **Core Engine:** Written in C++ using TCP/IP Sockets (AF_INET) for low-latency communication.
- **Containerization:** Multi-stage Docker builds to minimize runtime image size.
- **Infrastructure as Code (IaC):** Terraform scripts to automate AWS EC2 provisioning and Security Group (firewall) management.
- **Client API:** Python-based client for rapid-fire task submission and testing.

---

## 📂 Project Structure

```text
project-sentinel/
├── src/
│   ├── engine/          # C++ Backend Source
│   │   ├── main.cpp
│   │   └── CMakeLists.txt
│   └── api/             # Python Client Source
│       └── client.py
├── infra/               # Terraform Infrastructure scripts
│   └── main.tf
├── Dockerfile           # Multi-stage Docker build recipe
└── .gitignore           # Safety filter for keys and build artifacts
