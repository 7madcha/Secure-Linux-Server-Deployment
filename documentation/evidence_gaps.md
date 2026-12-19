# Evidence gaps and next validation steps

This portfolio distinguishes supplied screenshots from documentary accounts. The lab was unavailable for live collection during the final review, so the missing captures below remain marked as missing. No screenshot, command output, score or successful test has been invented.

| Priority | Evidence to add | What it would establish |
| --- | --- | --- |
| High | Docker Compose status and targeted published-port inspection | Current container health, web loopback binding and lack of database publication |
| High | Effective SSH configuration and a separate password-only rejection test | Root/password/keyboard-interactive restrictions beyond the observed public-key login |
| High | Successful CA/IP-verified TLS connection and final HTTPS response | Trusted chain, correct server identity, negotiated TLS and application response |
| High | Protected backup artifacts, successful restore exit and aggregate checks in a separate test database | Backup readability and recoverability beyond the narrative account |
| Medium | Current UFW policy/rules, saved cron job and completed scheduled run | Final firewall state and independent schedule/execution evidence |
| Medium | Effective Django deployment checks and cookie attributes, with all values suppressed | Applied cookie/proxy protections; authenticated functionality remains a separate unknown |
| Medium | Lynis summary, active Auditd rules and a corresponding controlled event | Audit findings and event collection; the historical final Lynis score remains unknown |
| Later | Boot-correlated service/network checks and isolated full recovery | Persistence and complete recovery beyond the available partial tests |

The existing five-port Nmap, HTTP redirect, SSH log and Fail2ban ban-state evidence remains usable within its stated scope. New captures establish the state at their capture time and cannot reconstruct missing historical results.

Every new image needs permanent local pixel redaction, metadata removal and review before inclusion. Keep raw captures, private keys, environment files, database dumps and client data outside the repository. Use synthetic accounts/data for authenticated tests. A private capture guide accompanies the local review materials; it is not part of this repository.
