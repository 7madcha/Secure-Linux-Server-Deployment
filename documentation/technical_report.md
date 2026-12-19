# Technical project report

This report condenses the supplied documentation into a private student lab portfolio. Infrastructure identifiers have been anonymized for privacy. No VM commands were executed during review. Results refer to supplied files, not a live audit.

## Environment and administration: CP01-CP05

VMware settings show 2 vCPUs, 2 GB RAM, a 40 GB virtual disk and NAT networking. OS/resource output identifies Ubuntu Server 24.04 LTS and VMware virtualization. The early root LV is about 19 GB with remaining volume-group capacity; disk and filesystem sizes are different measurements.

Network images show initial DHCP, acceptance of a Netplan trial, a later assigned address and working DNS/ICMP connectivity. Persistent static settings and DHCP-range non-overlap are documented without a configuration capture.

Early SSH evidence shows socket activation: inactive ssh.service accompanies a systemd port-22 listener. Later images show the service running and an actual remote login. A recent journal records accepted public-key authentication. Disabled root/password/keyboard-interactive login and MaxAuthTries 3 are reported, with effective-setting and negative-test captures missing.

UFW evidence shows active filtering, default-deny incoming, allow outgoing, and initial SSH/HTTP rules. Later scan/log evidence is consistent with limited backend-port access from the tested client. The final UFW rules still need a capture.

## Deployment and recovery incident: CP06

The narrative describes Docker Engine/Compose and two services: Django/Gunicorn web and PostgreSQL. It reports a clean application archive transferred through SCP and protected environment configuration. An exposure/rotation incident is documented; secret values and proprietary details are excluded.

The reported Compose model publishes web on host loopback port 8000 and leaves database 5432 unpublished. Named volumes retain database, media and application backup data. Persistence and health checks do not establish recoverable backups or end-to-end service availability.

The document reports a successful build, healthy containers and local HTTP 200. Referenced build/health screenshots and pasted output were absent. Exact Docker/Compose versions, build timings and performance assertions are omitted from verified achievements.

The bridge incident describes a healthy application unreachable from the host. The narrative traces a missing bridge address/route, an incorrect route through the VM gateway, temporary address restoration and recovery after Docker restart. What originally removed the address remains unknown. A networkd exclusion was proposed and a later reboot success reported; preventive configuration and reboot outcomes need captures.

Host Nginx proxies to the web service. A supplied editor image shows corrected TLS/proxy directives and another shows an actual HTTP 301. No supplied image establishes the final Django HTTPS 200 response. The welcome-page image proves baseline Nginx only.

## Private CA and HTTPS: CP07

The primary and supplementary documents describe a server key/CSR on Ubuntu and an encrypted CA signing key kept on Windows. They report a 3072-bit CA key, 2048-bit server key, IP SAN, certificate-file validation and Nginx TLS termination. No cryptographic source contents were opened; filenames/existence are not treated as validation proof.

Photographed troubleshooting includes a 433 listener typo and a Schannel revocation error. Later images show corrected 443 directives, a redirect and a scan identifying ssl/http. Successful chain/IP checks, negotiated TLS 1.3, browser trust and secure-cookie observations remain documentary results.

The final narrative reports Secure session/CSRF cookies, controlled proxy trust, Nginx redirects and HSTS disabled for the IP lab. Confirm effective Django settings rather than assuming environment flags are consumed. IP-literal hosts are not stored as HSTS hosts under [RFC 6797](https://datatracker.ietf.org/doc/html/rfc6797#section-8.1.1). Best-effort Schannel revocation remains a lab exception; see [curl options](https://curl.se/docs/manpage.html#--ssl-revoke-best-effort).

## Backup and restore: CP08

Documentation specifies pg_dump custom-format database backups and application, Nginx/TLS and media archives. The script applies restrictive permissions, stops on failure, checks readability and renames a partial directory after success. Archives may contain keys, credentials and private data; none are included.

Manual/scheduled success is reported. The owner confirmed saving `0 2 */3 * *`, pending a crontab capture. It runs at 02:00 on matching day-of-month values, not a rolling 72-hour interval. VM downtime can cause missed cron runs.

Recovery is reported into a separate test database, retaining the original and verifying 41 tables and 47 migration records. These are documentary historical counts. Catalog listing checks readability; an actual restore tests more recoverability. Neither establishes complete cross-component recovery. See [pg_dump](https://www.postgresql.org/docs/17/app-pgdump.html) and [pg_restore](https://www.postgresql.org/docs/17/app-pgrestore.html).

External encrypted copying was studied but not performed. Retention is absent, database/media snapshots are separate, and full recovery onto a new VM remains untested. Local backups share the original VM failure domain. RPO/RTO were not measured.

## Defensive assessment: CP09

The SSH/UFW capture records accepted key authentication and blocked backend-port packets. These are lab events, not proof of a real attack.

Fail2ban evidence shows the sshd jail, three total matching failures, one current ban and one total ban. Another capture shows reset/timeout behavior. The documented policy is three failures within 600 seconds and a 300-second ban. Loaded action configuration and correlated automatic trigger/unban/reconnect need evidence.

The Nmap image supports exactly this Windows-client test:

| TCP port | Observed state | Evidence limit |
| --- | --- | --- |
| 22 | Open, SSH identified | Does not prove authentication policy |
| 80 | Open, HTTP identified | Separate image establishes redirect |
| 443 | Open, ssl/http identified | Does not prove trusted chain/identity |
| 5432 | Filtered | Open/closed behind filtering undetermined |
| 8000 | Filtered | Does not prove exact host binding |

The source reports Lynis initial index 66 and removal of legacy global TLS entries. No final score was supplied. Suggestions are not confirmed vulnerabilities and the score is not a percentage of security. Additional SSH forwarding/X11 restrictions were studied but not applied.

Auditd is documented with write/attribute watches for SSH, Nginx and application configuration and a controlled event distinguishing the original audit identity from effective root. Captures are absent. These watches provide observability, not prevention.

## Validation and portfolio preparation: CP10

Visual evidence supports core administration and defensive skills, but not completion of every checkpoint. The private evidence matrix and capture guide identify gaps. Authenticated login and the final Lynis score remain unknown. This portfolio retains the explicitly documented evidence limits. Eighteen selected images have completed permanent redaction and saved-copy verification.

## Provenance

Primary: final_check.docx. Supplement: CP07_HTTPS_TLS_Configuration.docx. Earlier versions and screenshots were compared locally. Identifying paths/values are excluded. Technical examples are labeled reconstructions and have not been deployed or tested on a live server.
