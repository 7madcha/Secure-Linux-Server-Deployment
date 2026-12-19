# Validation and limitations

Infrastructure identifiers have been anonymized for privacy. The review examined supplied files; it did not connect to the VM.

| Control/result | Current grade |
| --- | --- |
| VMware Ubuntu deployment | Verified by supplied screenshots |
| Applied address and connectivity | Verified captured state |
| Static persistence and DHCP non-overlap | Documented, capture missing |
| Public-key SSH login | Verified accepted-publickey event |
| Disabled root/password/keyboard-interactive access | Documented, effective/negative-test captures missing |
| Initial UFW active default policy | Verified; final 443 rules uncaptured |
| Docker health and bindings | Documented, captures missing |
| Proxy editor contents and 301 | Verified; final application response uncaptured |
| CA validation, TLS 1.3 and browser trust | Documented, success captures missing |
| Effective Django cookies/proxy trust | Documented, capture missing |
| Local backups and test-database restore | Documented, capture missing |
| Saved final cron schedule | Owner-confirmed; independent output missing |
| Fail2ban ban | Verified state; trigger/recovery needs correlation |
| Five-port scan | Verified selected ports and source vantage |
| Lynis 66 and TLS remediation | Documented; final score unknown |
| Auditd event | Documented, capture missing |
| Authenticated functionality | Unknown |
| External backup, retention and full recovery | Studied, missing or untested |

This is not a penetration test, complete vulnerability assessment, compliance certification or proof that all other ports are blocked. No CVEs or performance guarantees are inferred. Software versions from narrative need direct evidence before use as current facts.

The selected portfolio scope retains missing captures explicitly labeled. No missing result has been invented or promoted to verified status. New evidence requires fresh privacy checks.
