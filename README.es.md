# attack-mapping-homelab

[English](README.md) | Español

[![License: AGPL-3.0](https://img.shields.io/badge/License-AGPL--3.0-blue.svg)](LICENSE)
[![MITRE ATT&CK](https://img.shields.io/badge/MITRE%20ATT%26CK-Enterprise%20v20.1-C8102E.svg)](https://attack.mitre.org/resources/versions/)
[![IDs verified](https://github.com/MihaiGabrielLaudoiu/attack-mapping-homelab/actions/workflows/verify.yml/badge.svg)](https://github.com/MihaiGabrielLaudoiu/attack-mapping-homelab/actions/workflows/verify.yml)

## Qué es

Un mapeo de técnicas de **MITRE ATT&CK Enterprise v20.1** sobre un homelab: para cada técnica, el activo afectado, el control
documentado, la detección que la cubriría hoy y lo que está en la hoja de ruta. Termina con una matriz por táctica y una
lista corta de cinco prioridades.

- Versión de ATT&CK: **Enterprise v20.1** (modificada el 2026-11-05). Referencia: <https://attack.mitre.org/resources/versions/>
- Datos de técnicas: <https://github.com/mitre-attack/attack-stix-data> (publicación oficial STIX 2.1)
- Alcance: los servicios documentados en cinco repositorios públicos: [nextcloud-secure-homelab](https://github.com/MihaiGabrielLaudoiu/nextcloud-secure-homelab),
  [homelab-dns-network](https://github.com/MihaiGabrielLaudoiu/homelab-dns-network),
  [homelab-docker-hardening](https://github.com/MihaiGabrielLaudoiu/homelab-docker-hardening),
  [homelab-ops-monitoring](https://github.com/MihaiGabrielLaudoiu/homelab-ops-monitoring),
  [homelab-agents-stack](https://github.com/MihaiGabrielLaudoiu/homelab-agents-stack)

## Por qué

Un defensor tiene que poder responder "¿qué vería si esto pasara?" para los ataques que encajan con su entorno. Escribirlo por
técnica convierte un "está securizado" difuso en tres listas: lo cubierto, lo que se previene pero aún no se detecta y lo que
está en la hoja de ruta. También sirve de entrada para un SIEM o un backlog de detecciones.

ATT&CK v20 reorganizó algunas tácticas: **Defense Evasion** se divide ahora en **Stealth** y **Defense Impairment**, y varios
IDs cambiaron (por ejemplo, borrar logs es `T1685.006`, no `T1070.002`). Todos los IDs de aquí se comprobaron contra v20.1.

## Cómo leerlo y usarlo

1. Abre [`docs/mapping.es.md`](docs/mapping.es.md) ([English](docs/mapping.md)). Cada fila tiene una columna **Base**:
   **Documentado** (el control consta en uno de los cinco repositorios) o **Hipótesis** (un camino plausible; no se afirma
   ningún control). Nada se lista como control si no está documentado.
2. Elige un punto de la hoja de ruta y conviértelo en una detección: una fuente de logs, una regla, una alerta.
3. Reverifica los IDs tras una nueva versión de ATT&CK: `./verify_ids.sh 20.1` (necesita `curl` y `jq`; cambia la versión).

```mermaid
flowchart LR
  A["Homelab documentado<br/>5 repos públicos"] --> M["Mapeo de técnicas<br/>34 técnicas"]
  M --> X["Matriz por táctica"]
  M --> G["Prioridades de la hoja de ruta"]
  G --> D["Backlog de detección<br/>logs, reglas, alertas"]
  V["verify_ids.sh<br/>datos STIX oficiales"] -.-> M
```

## Matriz por táctica

`C` = hay un control documentado, `D` = algo lo notaría hoy (una alerta o un log), `-` = nada documentado.

| Táctica (ID) | Técnicas | C | D |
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

Lectura: la prevención está documentada en la entrada y el aislamiento de contenedores, mientras que la cobertura de detección
es el área principal por construir, sobre todo en persistencia, defense impairment y exfiltración.

## Prioridades de la hoja de ruta

| # | Dirección | Técnicas | Idea |
|---|---|---|---|
| 1 | Pendiente: rastro de auditoría del host y envío de logs a otro host | T1685.006, T1685.004, T1098, T1543.002, T1053.003, T1505.003, T1021.004 | Reglas de auditd, monitorización de integridad y recogida central de logs, validando antes las detecciones en un laboratorio Wazuh |
| 2 | Pendiente: alertas de contenedores nuevos y de comandos en contenedores | T1610, T1609, T1611 | Consumir el flujo de eventos del motor de contenedores por el proxy de solo lectura existente y avisar de lo que no esté en una lista conocida |
| 3 | Pendiente: garantías de backup | T1485, T1486, T1490 | Copia externa que un host comprometido no pueda borrar, pruebas de restauración programadas, alertas de fallo |
| 4 | Pendiente: respuesta automática al abuso de autenticación | T1110.001, T1078, T1021.004 | Bloquear o frenar fallos repetidos, alertar del primer acceso desde un origen nuevo |
| 5 | Pendiente: higiene de parches e imágenes | T1068, T1195.002, T1190 | Informe de cumplimiento de parches, fijación de imágenes y escaneo de vulnerabilidades programado |

Menor prioridad: lista blanca de salida y alertas de anomalías DNS (T1567, T1572, T1071.004), TLS en las interfaces de
administración (T1557), privilegios de contenedor más ajustados por imagen (T1611).

## Qué no incluye

- **Ninguna cobertura sin documentar.** Las filas *Hipótesis* describen un camino plausible, no un control.
- **Ningún dato del servidor ni resultado de auditoría.** Sin direcciones, nombres de host, puertos, rutas, usuarios ni
  cifras de un host real. La hoja de ruta se expresa como dirección, no como hallazgos.
- **No se copia contenido de ATT&CK** más allá de IDs y nombres de técnicas, usados según los [términos de uso de ATT&CK](https://attack.mitre.org/resources/terms-of-use/). ATT&CK es marca registrada de The MITRE Corporation.

## Ficheros

| Fichero | Para qué sirve |
|---|---|
| `docs/mapping.md`, `docs/mapping.es.md` | La tabla de técnicas (EN, ES) |
| `verify_ids.sh` | Comprueba cada ID y nombre contra la publicación STIX oficial |
| `.github/workflows/verify.yml` | Ejecuta `verify_ids.sh` y ShellCheck en cada push |
| `SECURITY.md` | Cómo reportar un problema |

## Licencia

Documentación y script: [AGPL-3.0](LICENSE).
