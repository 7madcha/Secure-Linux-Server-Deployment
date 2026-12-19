# Sanitized screenshot evidence

These 18 images are copies of actual supplied evidence. Infrastructure identifiers have been anonymized for privacy with irreversible opaque pixel masks. No command output was generated or reconstructed. Every unmasked source pixel matches its original. The banner is outside the original source area, and all nonessential PNG metadata was removed.

| Capture | What it demonstrates |
| --- | --- |
| [CP01_01_VM_Resources.png](CP01_01_VM_Resources.png) | VMware: 2 GB RAM, 2 vCPUs, 40 GB disk, NAT |
| [CP01_02_Storage_Layout.png](CP01_02_Storage_Layout.png) | Disk, filesystem and LVM layout |
| [CP03_01_SSH_Socket_Activation.png](CP03_01_SSH_Socket_Activation.png) | Early inactive service triggered by socket |
| [CP03_02_SSH_Listener.png](CP03_02_SSH_Listener.png) | Systemd-owned port 22 listener |
| [CP01_03_OS_And_Resources.png](CP01_03_OS_And_Resources.png) | OS, virtualization and resource inspection |
| [CP02_02_Netplan_Accepted.png](CP02_02_Netplan_Accepted.png) | Netplan try accepted; address and successful ping |
| [CP03_03_SSH_Running.png](CP03_03_SSH_Running.png) | Later active SSH service |
| [CP03_04_Remote_Login.png](CP03_04_Remote_Login.png) | Successful initial password-based login |
| [CP05_01_UFW_Default_Policy.png](CP05_01_UFW_Default_Policy.png) | UFW active; deny incoming, allow outgoing, SSH rule |
| [CP06_01_Nginx_Service.png](CP06_01_Nginx_Service.png) | Baseline Nginx running |
| [CP07_01_Wrong_TLS_Port.png](CP07_01_Wrong_TLS_Port.png) | Editor shows incorrect listen 433 ssl; incorrect 433 listener, not final configuration |
| [CP07_02_Schannel_Error.png](CP07_02_Schannel_Error.png) | curl revocation-status failure; failure evidence, not successful TLS verification |
| [CP07_03_TLS_Proxy_Config.png](CP07_03_TLS_Proxy_Config.png) | Editor shows corrected port 443 and HTTP redirect; editor contents do not prove activation |
| [CP07_04_HTTP_Redirect.png](CP07_04_HTTP_Redirect.png) | Actual HTTP 301 and HTTPS Location |
| [CP09_02_SSH_And_UFW_Logs.png](CP09_02_SSH_And_UFW_Logs.png) | Accepted public key and UFW block events |
| [CP09_04_SSH_Timeout.png](CP09_04_SSH_Timeout.png) | Reset followed by SSH timeout; correlate with ban status before attributing cause |
| [CP09_05_Fail2ban_Ban_State.png](CP09_05_Fail2ban_Ban_State.png) | sshd jail: 3 failed; 1 current/total ban |
| [CP10_01_Targeted_Nmap_Scan.png](CP10_01_Targeted_Nmap_Scan.png) | 22/80/443 open; 5432/8000 filtered |

Missing Docker, successful TLS/cookie, backup/restore, Lynis and Auditd captures remain explicitly graded as documentary work. The default Nginx welcome image and other redundant/low-value sources were omitted. Original source paths, private keys, passwords, client data and unredacted images are not included.
