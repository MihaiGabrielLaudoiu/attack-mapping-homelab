# Technique mapping

English | [Español](mapping.es.md)

Source: MITRE ATT&CK **Enterprise v20.1** (modified 2026-11-05), <https://attack.mitre.org/>. Every ID and name below was checked
against the official STIX 2.1 release (<https://github.com/mitre-attack/attack-stix-data>) with [`verify_ids.sh`](../verify_ids.sh).

Columns:

- **Asset**: what the technique would hit.
- **Documented control**: only what the published repositories describe. Nothing is claimed beyond that.
- **Detection today**: what would notice it, at a conceptual level.
- **Roadmap**: what is pending, written as a direction and not as a finding.
- **Basis**: **Documented** (the control is described in a published repo) or **Hypothesis** (a plausible attack path; no
  control is claimed).

Sources: [nextcloud-secure-homelab](https://github.com/MihaiGabrielLaudoiu/nextcloud-secure-homelab) (NC),
[homelab-dns-network](https://github.com/MihaiGabrielLaudoiu/homelab-dns-network) (DNS),
[homelab-docker-hardening](https://github.com/MihaiGabrielLaudoiu/homelab-docker-hardening) (DH),
[homelab-ops-monitoring](https://github.com/MihaiGabrielLaudoiu/homelab-ops-monitoring) (OPS),
[homelab-agents-stack](https://github.com/MihaiGabrielLaudoiu/homelab-agents-stack) (AG).

## Initial access

| ID | Technique | Asset | Documented control | Detection today | Roadmap | Basis |
|---|---|---|---|---|---|---|
| [T1190](https://attack.mitre.org/techniques/T1190/) | Exploit Public-Facing Application | Web applications published through the tunnel | Outbound-only tunnel, no forwarded ports, HTTPS at the edge, trusted-proxy list (NC, DNS); stateful services updated under supervision (OPS) | Availability monitoring (OPS) | Pending: application-level detection and a regular patch cadence | Documented |
| [T1133](https://attack.mitre.org/techniques/T1133/) | External Remote Services | Remote administration path | Mesh VPN, no inbound ports, host firewall with default deny (DNS) | None documented | Pending: central collection of remote-access events | Documented |
| [T1078](https://attack.mitre.org/techniques/T1078/) | Valid Accounts | Application, admin and SSH accounts | Two-factor authentication for administrators (NC); admin lockout after failures (DNS) | Application brute-force protection (NC) | Pending: alerts on new devices and unusual sources | Documented |
| [T1199](https://attack.mitre.org/techniques/T1199/) | Trusted Relationship | Third-party providers in the access path | None documented | None | Pending: monitoring of provider account events | Hypothesis |
| [T1195.002](https://attack.mitre.org/techniques/T1195/002/) | Compromise Software Supply Chain | Container images and update tooling | Update daemon in report-only mode, opt-in by label; manual updates for stateful services (OPS) | Report of new images (OPS) | Pending: image pinning and vulnerability scanning | Documented |

## Execution and persistence

| ID | Technique | Asset | Documented control | Detection today | Roadmap | Basis |
|---|---|---|---|---|---|---|
| [T1610](https://attack.mitre.org/techniques/T1610/) | Deploy Container | Container engine | API access for tools only through a filtered, read-only proxy (DH, DNS) | Alerts for unhealthy or exited containers (OPS) | Pending: alert on new or unexpected containers from the engine event stream | Documented |
| [T1609](https://attack.mitre.org/techniques/T1609/) | Container Administration Command | Running containers | Proxy denies exec and start for its consumers (DH) | None | Pending: audit trail for container commands | Documented |
| [T1204.003](https://attack.mitre.org/techniques/T1204/003/) | Malicious Image | Images pulled by an operator or agent | None documented | None | Pending: registry and image allow-list | Hypothesis |
| [T1505.003](https://attack.mitre.org/techniques/T1505/003/) | Web Shell | Server-side web applications | None documented | None | Pending: file-integrity monitoring on web roots | Hypothesis |
| [T1543.002](https://attack.mitre.org/techniques/T1543/002/) | Systemd Service | Host | None documented | None | Pending: detection of new or changed service units | Hypothesis |
| [T1053.003](https://attack.mitre.org/techniques/T1053/003/) | Cron | Host | None documented | None | Pending: detection of new scheduled jobs | Hypothesis |
| [T1525](https://attack.mitre.org/techniques/T1525/) | Implant Internal Image | Locally built images | Images built locally from sources kept in the repository (AG) | None | Pending: image provenance and signing | Hypothesis |

## Privilege escalation

| ID | Technique | Asset | Documented control | Detection today | Roadmap | Basis |
|---|---|---|---|---|---|---|
| [T1611](https://attack.mitre.org/techniques/T1611/) | Escape to Host | Containers | Unprivileged containers, non-root users (AG), `no-new-privileges` (DH); capability dropping and read-only filesystems are a documented work item (DH) | None at runtime | Pending: runtime detection of container breakout behaviour | Documented |
| [T1068](https://attack.mitre.org/techniques/T1068/) | Exploitation for Privilege Escalation | Host kernel and packages | None documented | None | Pending: patch-compliance reporting and kernel-exploit detection | Hypothesis |
| [T1098](https://attack.mitre.org/techniques/T1098/) | Account Manipulation | OS accounts and privileges | None documented | None | Pending: audit rules on account, sudo and SSH key changes | Hypothesis |

## Defense impairment, stealth and credentials

| ID | Technique | Asset | Documented control | Detection today | Roadmap | Basis |
|---|---|---|---|---|---|---|
| [T1685.006](https://attack.mitre.org/techniques/T1685/006/) | Clear Linux or Mac System Logs | Local logs | None documented | None | Pending: log shipping to a separate host | Hypothesis |
| [T1685.004](https://attack.mitre.org/techniques/T1685/004/) | Disable or Modify Linux Audit System Log | Audit trail | None documented | None | Pending: host audit trail with tamper alerts | Hypothesis |
| [T1686](https://attack.mitre.org/techniques/T1686/) | Disable or Modify System Firewall | Host firewall rules | Rules rebuilt at boot (OPS); read-only status export to a local dashboard (DH) | Dashboard view | Pending: alert on firewall rule changes | Documented |
| [T1110.001](https://attack.mitre.org/techniques/T1110/001/) | Password Guessing | Application and admin logins, SSH | Application brute-force protection with the real client address (NC); admin lockout (DNS) | Application-level throttling | Pending: automatic response and alerts on failure bursts | Documented |
| [T1021.004](https://attack.mitre.org/techniques/T1021/004/) | SSH | Remote shell access | Mesh-VPN SSH, firewall allow lists per subnet (DNS) | Local authentication log | Pending: central collection and alerts on new sources | Documented |
| [T1552.001](https://attack.mitre.org/techniques/T1552/001/) | Credentials In Files | Environment and compose files | Secrets kept out of git and out of images; example files hold placeholders only (AG, OPS) | None | Pending: secrets management and permission audits | Documented |
| [T1552.007](https://attack.mitre.org/techniques/T1552/007/) | Container API | Read-only container API behind the proxy | Allow-list of inspection endpoints (DH) | None | Pending: review of what inspection exposes to each consumer | Hypothesis |

## Discovery, lateral movement and command and control

| ID | Technique | Asset | Documented control | Detection today | Roadmap | Basis |
|---|---|---|---|---|---|---|
| [T1046](https://attack.mitre.org/techniques/T1046/) | Network Service Discovery | Internal network seen from a compromised container | Egress rules block agent networks from reaching the LAN and VPN ranges (DNS, AG) | None | Pending: extend segmentation and add scan detection | Documented |
| [T1613](https://attack.mitre.org/techniques/T1613/) | Container and Resource Discovery | Container inventory | Read-only proxy exposes inspection endpoints only (DH) | None | Pending: per-consumer scoping | Documented |
| [T1557](https://attack.mitre.org/techniques/T1557/) | Adversary-in-the-Middle | LAN traffic to admin interfaces and DNS | DNSSEC validation and encrypted upstream DNS (DNS) | None | Pending: TLS for admin interfaces | Documented |
| [T1071.004](https://attack.mitre.org/techniques/T1071/004/) | DNS | C2 or exfiltration over DNS | Filtering resolver with a retained query log (DNS) | Query log | Pending: anomaly alerts on DNS behaviour | Documented |
| [T1572](https://attack.mitre.org/techniques/T1572/) | Protocol Tunneling | Legitimate tunnels and VPN clients on the host | None documented | None | Pending: baseline of tunnel destinations | Hypothesis |

## Exfiltration and impact

| ID | Technique | Asset | Documented control | Detection today | Roadmap | Basis |
|---|---|---|---|---|---|---|
| [T1567](https://attack.mitre.org/techniques/T1567/) | Exfiltration Over Web Service | Stored data and backups | Egress filtering toward the LAN for agent networks (AG) | None | Pending: outbound allow-list and traffic metering | Hypothesis |
| [T1485](https://attack.mitre.org/techniques/T1485/) | Data Destruction | Service data | Versioned backup jobs per service, read-only sources (OPS) | Backup job status view (OPS) | Pending: backup failure alerts | Documented |
| [T1486](https://attack.mitre.org/techniques/T1486/) | Data Encrypted for Impact | Service data | Versioned backups (OPS) | None | Pending: off-site copy and scheduled restore tests | Documented |
| [T1490](https://attack.mitre.org/techniques/T1490/) | Inhibit System Recovery | Backup store | Read-only backup sources (OPS) | None | Pending: backup copy out of reach of host compromise | Documented |
| [T1489](https://attack.mitre.org/techniques/T1489/) | Service Stop | Services | Health checks; alerts to chat on unhealthy or exited containers (OPS) | Push alerts and availability monitoring (OPS) | Pending: wider health-check coverage | Documented |
| [T1499](https://attack.mitre.org/techniques/T1499/) | Endpoint Denial of Service | Host resources | Tunnel hides the origin address (DNS) | Availability monitoring (OPS) | Pending: resource limits per service | Documented |
| [T1496](https://attack.mitre.org/techniques/T1496/) | Resource Hijacking | Host CPU and memory | None documented | None | Pending: resource limits and alerts on sustained load | Hypothesis |
