# Project 01 - Secure Linux Server Deployment

A practical student infrastructure and defensive cybersecurity lab using Ubuntu Server, VMware, Docker, Nginx and host security controls.

**Evidence scope:** prepared from supplied project records; missing captures remain explicitly labeled. Infrastructure identifiers have been anonymized for privacy. Eighteen [permanently redacted source captures](screenshots/README.md) preserve every unmasked source pixel. Original screenshots remain private. Documentary claims are labeled below.

## Overview and objectives

The project models a small private VPS-style deployment: administer Ubuntu remotely, expose a web application through a reverse proxy, protect administrative access, test service exposure, and practise backup and recovery. The environment is a VMware lab rather than a public cloud or production client system.

## Evidence-backed results

| Result | Evidence status |
| --- | --- |
| VMware: 2 vCPUs, 2 GB RAM, 40 GB virtual disk; Ubuntu Server 24.04 LTS | Verified in supplied screenshots |
| Netplan accepted; address and DNS connectivity observed | Verified captured state; persistence needs a capture |
| Remote SSH and an accepted ED25519 public-key login event | Verified in supplied screenshots |
| UFW active with default-deny incoming and allow outgoing | Verified initial stage; final HTTPS rule needs evidence |
| HTTP request redirected to HTTPS with status 301 | Verified in supplied screenshot |
| Fail2ban sshd jail: 3 failed events, 1 active ban | Verified state; full trigger/recovery sequence is documentary |
| Targeted Nmap: 22/80/443 open; 5432/8000 filtered | Verified for five TCP ports from the lab client |
| Dockerized Django/PostgreSQL and healthy containers | Documented; referenced captures absent |
| Private CA, verified TLS and secure-cookie settings | Documented; success captures absent |
| Local scripted backups and separate-database restore | Documented; captures absent |
| Final cron schedule saved | Reported as saved; independent output absent |
| Lynis and Auditd work | Documented; captures absent; final score unknown |

![Actual targeted five-port Nmap result with identifiers permanently redacted](screenshots/CP10_01_Targeted_Nmap_Scan.png)

The scan covers five selected TCP ports from the lab client. It is supplied project evidence with permanent identifier masks.

See [validation](security-assessment/validation.md) and the [technical report](documentation/technical_report.md).

## Infrastructure and technologies

The documented design uses a Windows administration client, VMware NAT, an Ubuntu VM, host-installed Nginx, Dockerized Django/Gunicorn and PostgreSQL. The web service is documented as published on loopback port 8000, with no database host publication. The external scan is consistent with restricted direct access from the Windows client; it does not independently prove bindings.

```mermaid
flowchart LR
    C[Windows lab client] -->|SSH 22| H[Ubuntu VM]
    C -->|HTTP 80 redirects to HTTPS 443| N[Nginx on Ubuntu]
    N -->|Documented local HTTP 8000| W[Django and Gunicorn container]
    W -->|Documented Docker network 5432| D[PostgreSQL container]
    W -. Documented media archive .-> B[Protected local backup directory]
    D -. Documented logical dump .-> B
```

Editable [deployment](architecture/deployment.mmd) and [network](architecture/network.mmd) diagrams distinguish observed and documented components. Python/Django/PostgreSQL version details come from the narrative and need current output before being advertised as verified.

## Network and security controls

The documented static server address is `<SERVER_IP>` and client is `<CLIENT_IP>`. Actual addresses, usernames, hostnames and personal paths are excluded. SSH key authentication, UFW policy, Fail2ban ban state and the targeted exposure test have screenshot support. Disabled root/password SSH access, effective TLS policy and application proxy/cookie settings are documented and await their capture checks.

Docker port publication requires separate inspection because published traffic can bypass ordinary UFW processing. See [Docker firewall integration](https://docs.docker.com/engine/network/packet-filtering-firewalls/).

## Deployment, backup and recovery

The narrative describes a multi-stage web image, a two-service Compose deployment, host Nginx TLS termination and private database communication. Proprietary source and original deployment files are excluded. [Configuration examples](configurations/README.md) are reconstructions from documentation, not recovered live files.

The documented backup script creates a database dump and application/Nginx/media archives, checks readability, and renames a partial directory after success. Backups are local. The final `0 2 */3 * *` cron schedule is reported as saved; scheduled execution needs an independent capture. Historical restoration of 41 tables and 47 migration records into a separate database is reported, with no supporting screenshots. External encrypted backup, retention and full new-server recovery remain unimplemented or untested.

## Monitoring and troubleshooting

Reviewed SSH/UFW logs demonstrate event inspection. Fail2ban ban state is visible; Lynis and Auditd are described but lack captures. [Case studies](troubleshooting/case_studies.md) cover a Docker bridge failure, TLS port typo, revocation error and temporary SSH blocking, with evidence grades attached.

## Skills demonstrated

Linux administration, virtualization, networking, secure remote access, firewall configuration, defensive log interpretation and scoped network validation have direct visual support. Documentary portions add Docker/Compose, reverse proxy integration, PKI implementation, Bash automation, PostgreSQL recovery and auditing practice. This is student lab experience with no production-readiness or compliance claim.

## Limitations and future improvements

Missing evidence remains visible above. Authenticated functionality and the final Lynis score are unknown. No external backup, retention, complete recovery exercise, all-port/UDP test or production load test is demonstrated. The private CA has a documented revocation exception and the lab uses an IP identity.

Priorities: capture missing current-state evidence, verify effective security settings, test isolated complete recovery, and add encrypted external backups with retention. Diagrams and reconstructed examples are explanatory artifacts, not new test results.

## Contents

- `documentation/`: technical report and documented TLS procedure.
- `architecture/`: editable conceptual diagrams.
- `configurations/` and `scripts/`: anonymized reconstructions with provenance.
- `security-assessment/`: results, limitations and privacy notice.
- `troubleshooting/`: incident case studies.
- `screenshots/`: 18 permanently redacted captures and their evidence index.
- [Evidence gaps](documentation/evidence_gaps.md): priorities for additional validation captures.

Only reviewed, sanitized portfolio files belong in this repository. Original sources, raw captures, credentials, keys, private data and working audit tools remain excluded.
