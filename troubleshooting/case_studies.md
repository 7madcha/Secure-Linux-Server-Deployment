# Troubleshooting case studies

Infrastructure identifiers have been anonymized for privacy. Evidence grades remain explicit; expected outputs are never substituted for test results.

## Healthy containers with an unreachable application

**Documentary; before/after captures missing.** The report describes healthy web/database containers while host HTTP reset. An in-container request reportedly succeeded. Interface/routing inspection found a missing bridge address and connected route, with traffic misdirected toward the VMware gateway. Address restoration reportedly recovered HTTP; Docker restart restored managed networking without rebuilding the image or replacing the database.

This illustrates layered diagnosis across application, container, listener, bridge and routing state. What removed the original address was not established. Proposed networkd exclusions are not a proven root-cause fix. A later reported reboot success lacks a capture.

## Wrong TLS listener port

**Wrong-port and corrected editor views available.** Initial `listen 433 ssl` accompanied a reported connection failure on 443. A later configuration shows 443. Syntax validity and intended behavior require separate tests. Successful nginx validation and a live trusted TLS capture remain missing for the complete operational chain.

## Windows revocation status unavailable

**Failure capture available; successful workaround documentary.** curl reported Schannel revocation status unknown with the private CA. The document uses `--ssl-revoke-best-effort` for a lab test, retaining CA/identity checks. It does not implement revocation infrastructure. The failed screenshot must remain labeled failure. See [curl's option](https://curl.se/docs/manpage.html#--ssl-revoke-best-effort).

## A ban blocking legitimate access

**Ban-state and timeout captures available; recovery documentary.** Fail2ban shows three failed events and an active ban. A client capture shows reset/timeout. The report describes console recovery and unban. State and symptom are supported; automatic triggering and recovery need timestamp-correlated action logs and a successful reconnect.

## Shell context and spelling

**Mixed evidence.** Narrative incidents include Windows commands used inside Ubuntu, Git Bash conversion of an OpenSSL subject and an empty restore-path variable from misunderstanding `read -rp`. The published captures show a misspelled log filename. A separate source capture shows a misspelled package name; that low-value image was omitted from the repository selection. A failed command demonstrates diagnosis, not successful installation.

For each incident preserve symptom, narrowing test, actual corrective action and genuine validation. Do not create terminal output images to fill evidence gaps.
