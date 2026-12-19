# Configuration examples and provenance

Every file here is an **anonymized reconstruction from documentation**, not a recovered live configuration. No original Nginx/SSH/Compose/Fail2ban/Auditd configuration file was supplied. Editor screenshots support some Nginx contents, but do not prove the shown file was saved/enabled. Infrastructure identifiers have been anonymized for privacy.

| File | Purpose and documentary basis | Limit |
| --- | --- | --- |
| nginx.conf.example | TLS termination, HTTP redirect, proxy to local web; primary CP07.6 and corrected editor view | SERVER_IP/LOOPBACK_IP need substitution; global/default-server TLS policy requires separate verification |
| ssh-hardening.conf.example | Key authentication and basic restrictions; primary CP04 and CP06.8.3 | Effective configuration/negative-test captures missing; studied forwarding restrictions not included |
| compose.yaml.example | Two-service web/database topology, volumes and local publication; primary CP06 | Reconstructed skeleton; authorized web image and private environment required; no recovered source or web healthcheck |
| fail2ban-sshd.local.example | systemd SSH jail, 3 failures/600 seconds/300-second ban; primary CP09.2 | Loaded action backend not recovered |
| lab.rules.example | Write/attribute watches; primary CP09.6 | Application path fictional; legacy watch syntax retained from documentation |
| backup.cron.example | Final root schedule from CP08 and owner confirmation | Fictional installed script/path; independent execution evidence absent |

[Backup script](../scripts/backup.reconstructed.sh) reproduces the documented archive/partial-directory logic with added root/path preflight, explicit PATH and a parameterized deployment path. It has not been run on the VM. The [TLS procedure](../documentation/tls_procedure.md) is reconstructed, not a command transcript.

The examples are incomplete deployment material until adapted and validated in a disposable lab. Syntax checks are not live tests. No secrets, actual .env, app source, dump, certificate or key files are included. Do not silently describe examples as recovered originals.
