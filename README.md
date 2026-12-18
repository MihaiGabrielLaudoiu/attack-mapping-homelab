# attack-mapping-homelab

English | [Español](README.es.md)

[![License: AGPL-3.0](https://img.shields.io/badge/License-AGPL--3.0-blue.svg)](LICENSE)
[![MITRE ATT&CK](https://img.shields.io/badge/MITRE%20ATT%26CK-Enterprise%20v20.1-C8102E.svg)](https://attack.mitre.org/resources/versions/)
[![IDs verified](https://github.com/MihaiGabrielLaudoiu/attack-mapping-homelab/actions/workflows/verify.yml/badge.svg)](https://github.com/MihaiGabrielLaudoiu/attack-mapping-homelab/actions/workflows/verify.yml)

## What is this?

A mapping of **MITRE ATT&CK Enterprise v20.1** techniques to a homelab: for each technique, the asset it would hit, the
control that is documented, the detection that would cover it today, and what is on the roadmap. It ends with a matrix by
tactic and a short list of five roadmap priorities.

- ATT&CK version: **Enterprise v20.1** (modified 2026-11-05). Reference: <https://attack.mitre.org/resources/versions/>
- Technique data: <https://github.com/mitre-attack/attack-stix-data> (official STIX 2.1 release)
- Scope: the services documented in five public repositories: [nextcloud-secure-homelab](https://github.com/MihaiGabrielLaudoiu/nextcloud-secure-homelab),
  [homelab-dns-network](https://github.com/MihaiGabrielLaudoiu/homelab-dns-network),
  [homelab-docker-hardening](https://github.com/MihaiGabrielLaudoiu/homelab-docker-hardening),
  [homelab-ops-monitoring](https://github.com/MihaiGabrielLaudoiu/homelab-ops-monitoring),
  [homelab-agents-stack](https://github.com/MihaiGabrielLaudoiu/homelab-agents-stack)

## Why

A defender needs to answer "what would I see if this happened?" for the attacks that fit the environment. Writing that down
per technique turns a vague "it is hardened" into three lists: covered, prevented but not yet detected, and on the roadmap.
It is also the input for a SIEM or detection backlog.

ATT&CK v20 reorganised some tactics: **Defense Evasion** is now split into **Stealth** and **Defense Impairment**, and
technique IDs moved (for example log clearing is `T1685.006`, not `T1070.002`). Every ID here was checked against v20.1.

## How to read and use it

1. Open [`docs/mapping.md`](docs/mapping.md) ([español](docs/mapping.es.md)). Each row has a **Basis** column:
   **Documented** (the control is described in one of the five repositories) or **Hypothesis** (a plausible path; no control
   is claimed). Nothing is listed as a control unless it is documented.
2. Pick a roadmap item and turn it into a detection: a log source, a rule, an alert.
3. Re-verify the IDs after a new ATT&CK release: `./verify_ids.sh 20.1` (needs `curl` and `jq`; change the version as needed).

```mermaid
flowchart LR
  A["Documented homelab<br/>5 public repos"] --> M["Technique mapping<br/>34 techniques"]
  M --> X["Matrix by tactic"]
  M --> G["Roadmap priorities"]
  G --> D["Detection backlog<br/>logs, rules, alerts"]
  V["verify_ids.sh<br/>official STIX data"] -.-> M
```

## Matrix by tactic

`C` = a control is documented, `D` = something would notice it today (an alert or a log), `-` = nothing documented.

| Tactic (ID) | Techniques | C | D |
|---|---|---|---|
| Initial Access (TA0001) | T1190 · T1133 · T1078 · T1199 · T1195.002 | T1190, T1133, T1078, T1195.002 | T1190, T1078, T1195.002 |
| Execution (TA0002) | T1610 · T1609 · T1204.003 | T1610, T1609 | T1610 |
| Persistence (TA0003) | T1505.003 · T1543.002 · T1053.003 · T1525 | T1525 | - |
| Privilege Escalation (TA0004) | T1611 · T1068 · T1098 | T1611 | - |
| Defense Impairment (TA0112) | T1685.006 · T1685.004 · T1686 | T1686 | T1686 |
| Credential Access (TA0006) | T1110.001 · T1552.001 · T1552.007 · T1557 | T1110.001, T1552.001, T1552.007, T1557 | T1110.001 |
| Discovery (TA0007) | T1046 · T1613 | T1046, T1613 | - |
| Lateral Movement (TA0008) | T1021.004 | T1021.004 | T1021.004 |
| Command and Control (TA0011) | T1071.004 · T1572 | T1071.004 | T1071.004 |
| Exfiltration (TA0010) | T1567 | T1567 | - |
| Impact (TA0040) | T1485 · T1486 · T1490 · T1489 · T1499 · T1496 | T1485, T1486, T1490, T1489, T1499 | T1485, T1489, T1499 |

Reading it: prevention is documented for entry and container isolation, while detection coverage is the main area still to
build, especially for persistence, defense impairment and exfiltration.

## Roadmap priorities

| # | Direction | Techniques | Idea |
|---|---|---|---|
| 1 | Pending: host audit trail and log shipping to a separate host | T1685.006, T1685.004, T1098, T1543.002, T1053.003, T1505.003, T1021.004 | auditd rules, file-integrity monitoring and central log collection, using a Wazuh lab to validate the detections first |
| 2 | Pending: alerting on new containers and container commands | T1610, T1609, T1611 | Consume the container engine event stream through the existing read-only proxy and notify on anything outside a known list |
| 3 | Pending: backup assurance | T1485, T1486, T1490 | Off-site copy that a compromised host cannot delete, scheduled restore tests, failure alerts |
| 4 | Pending: automatic response to authentication abuse | T1110.001, T1078, T1021.004 | Ban or throttle repeated failures, alert on first login from a new source |
| 5 | Pending: patch and image hygiene | T1068, T1195.002, T1190 | Patch-compliance reporting, image pinning and a scheduled vulnerability scan |

Lower priority: outbound allow-list and DNS anomaly alerts (T1567, T1572, T1071.004), TLS for admin interfaces (T1557),
tighter container privileges per image (T1611).

## What is not here

- **No claim of coverage that is not documented.** Rows marked *Hypothesis* describe a plausible path, not a control.
- **No server details or audit results.** No addresses, host names, ports, paths, user names or counts from a live host. The
  roadmap is stated as direction, not as findings.
- **No ATT&CK content is copied** beyond technique IDs and names, used under the [ATT&CK terms of use](https://attack.mitre.org/resources/terms-of-use/). ATT&CK is a registered trademark of The MITRE Corporation.

## Files

| File | Purpose |
|---|---|
| `docs/mapping.md`, `docs/mapping.es.md` | The technique table (EN, ES) |
| `verify_ids.sh` | Checks every ID and name against the official STIX release |
| `.github/workflows/verify.yml` | Runs `verify_ids.sh` and ShellCheck on push |
| `SECURITY.md` | How to report a problem |

## License

Documentation and script: [AGPL-3.0](LICENSE).
