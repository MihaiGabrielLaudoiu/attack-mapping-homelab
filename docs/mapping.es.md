# Mapeo de técnicas

[English](mapping.md) | Español

Fuente: MITRE ATT&CK **Enterprise v20.1** (modificado el 2026-11-05), <https://attack.mitre.org/>. Cada ID y nombre de técnica de esta página se ha verificado frente a la versión oficial de STIX 2.1 (<https://github.com/mitre-attack/attack-stix-data>) con [`verify_ids.sh`](../verify_ids.sh).

Columnas:

- **Activo**: lo que la técnica afectaría.
- **Control documentado**: solo lo que describen los repositorios publicados. No se afirma nada más allá de eso.
- **Detección actual**: lo que la detectaría, a nivel conceptual.
- **Hoja de ruta**: lo que está pendiente, expresado como una dirección y no como un hallazgo.
- **Base**: **Documentado** (el control está descrito en un repositorio publicado) o **Hipótesis** (una ruta de ataque plausible; no se afirma ningún control).

Fuentes: [nextcloud-secure-homelab](https://github.com/MihaiGabrielLaudoiu/nextcloud-secure-homelab) (NC),
[homelab-dns-network](https://github.com/MihaiGabrielLaudoiu/homelab-dns-network) (DNS),
[homelab-docker-hardening](https://github.com/MihaiGabrielLaudoiu/homelab-docker-hardening) (DH),
[homelab-ops-monitoring](https://github.com/MihaiGabrielLaudoiu/homelab-ops-monitoring) (OPS),
[homelab-agents-stack](https://github.com/MihaiGabrielLaudoiu/homelab-agents-stack) (AG).

## Acceso inicial

| ID | Técnica | Activo | Control documentado | Detección actual | Hoja de ruta | Base |
|---|---|---|---|---|---|---|
| [T1190](https://attack.mitre.org/techniques/T1190/) | Exploit Public-Facing Application | Aplicaciones web publicadas a través del túnel | Túnel solo de salida, sin puertos reenviados, HTTPS en el borde, lista de proxies de confianza (NC, DNS); servicios con estado actualizados bajo supervisión (OPS) | Monitorización de disponibilidad (OPS) | Pendiente: detección a nivel de aplicación y una cadencia regular de parches | Documentado |
| [T1133](https://attack.mitre.org/techniques/T1133/) | External Remote Services | Ruta de administración remota | VPN en malla, sin puertos de entrada, firewall del host con denegación por defecto (DNS) | Ninguna documentada | Pendiente: recogida centralizada de eventos de acceso remoto | Documentado |
| [T1078](https://attack.mitre.org/techniques/T1078/) | Valid Accounts | Cuentas de aplicación, administración y SSH | Autenticación de dos factores para administradores (NC); bloqueo de administración tras fallos (DNS) | Protección frente a fuerza bruta en la aplicación (NC) | Pendiente: alertas sobre dispositivos nuevos y orígenes inusuales | Documentado |
| [T1199](https://attack.mitre.org/techniques/T1199/) | Trusted Relationship | Proveedores externos en la ruta de acceso | Ninguno documentado | Ninguna | Pendiente: monitorización de eventos de las cuentas de proveedor | Hipótesis |
| [T1195.002](https://attack.mitre.org/techniques/T1195/002/) | Compromise Software Supply Chain | Imágenes de contenedor y herramientas de actualización | Demonio de actualización en modo solo informe, activación por etiqueta; actualizaciones manuales para servicios con estado (OPS) | Informe de imágenes nuevas (OPS) | Pendiente: fijado de imágenes y escaneo de vulnerabilidades | Documentado |

## Ejecución y persistencia

| ID | Técnica | Activo | Control documentado | Detección actual | Hoja de ruta | Base |
|---|---|---|---|---|---|---|
| [T1610](https://attack.mitre.org/techniques/T1610/) | Deploy Container | Motor de contenedores | Acceso a la API para herramientas solo a través de un proxy filtrado y de solo lectura (DH, DNS) | Alertas por contenedores no saludables o terminados (OPS) | Pendiente: alertar sobre contenedores nuevos o inesperados a partir del flujo de eventos del motor | Documentado |
| [T1609](https://attack.mitre.org/techniques/T1609/) | Container Administration Command | Contenedores en ejecución | El proxy deniega exec y start a sus consumidores (DH) | Ninguna | Pendiente: registro de auditoría de los comandos de contenedor | Documentado |
| [T1204.003](https://attack.mitre.org/techniques/T1204/003/) | Malicious Image | Imágenes descargadas por un operador o agente | Ninguno documentado | Ninguna | Pendiente: lista de permitidos de registro e imágenes | Hipótesis |
| [T1505.003](https://attack.mitre.org/techniques/T1505/003/) | Web Shell | Aplicaciones web del lado del servidor | Ninguno documentado | Ninguna | Pendiente: monitorización de integridad de archivos en las raíces web | Hipótesis |
| [T1543.002](https://attack.mitre.org/techniques/T1543/002/) | Systemd Service | Host | Ninguno documentado | Ninguna | Pendiente: detección de unidades de servicio nuevas o modificadas | Hipótesis |
| [T1053.003](https://attack.mitre.org/techniques/T1053/003/) | Cron | Host | Ninguno documentado | Ninguna | Pendiente: detección de tareas programadas nuevas | Hipótesis |
| [T1525](https://attack.mitre.org/techniques/T1525/) | Implant Internal Image | Imágenes construidas localmente | Imágenes construidas localmente a partir de fuentes guardadas en el repositorio (AG) | Ninguna | Pendiente: procedencia y firma de imágenes | Hipótesis |

## Escalada de privilegios

| ID | Técnica | Activo | Control documentado | Detección actual | Hoja de ruta | Base |
|---|---|---|---|---|---|---|
| [T1611](https://attack.mitre.org/techniques/T1611/) | Escape to Host | Contenedores | Contenedores sin privilegios, usuarios no root (AG), `no-new-privileges` (DH); la eliminación de capacidades y los sistemas de archivos de solo lectura son un trabajo documentado (DH) | Ninguna en tiempo de ejecución | Pendiente: detección en tiempo de ejecución de comportamientos de escape de contenedor | Documentado |
| [T1068](https://attack.mitre.org/techniques/T1068/) | Exploitation for Privilege Escalation | Kernel y paquetes del host | Ninguno documentado | Ninguna | Pendiente: informes de cumplimiento de parches y detección de exploits de kernel | Hipótesis |
| [T1098](https://attack.mitre.org/techniques/T1098/) | Account Manipulation | Cuentas y privilegios del sistema operativo | Ninguno documentado | Ninguna | Pendiente: reglas de auditoría sobre cambios en cuentas, sudo y claves SSH | Hipótesis |

## Deterioro de defensas, sigilo y credenciales

| ID | Técnica | Activo | Control documentado | Detección actual | Hoja de ruta | Base |
|---|---|---|---|---|---|---|
| [T1685.006](https://attack.mitre.org/techniques/T1685/006/) | Clear Linux or Mac System Logs | Registros locales | Ninguno documentado | Ninguna | Pendiente: envío de registros a un host independiente | Hipótesis |
| [T1685.004](https://attack.mitre.org/techniques/T1685/004/) | Disable or Modify Linux Audit System Log | Registro de auditoría | Ninguno documentado | Ninguna | Pendiente: registro de auditoría del host con alertas de manipulación | Hipótesis |
| [T1686](https://attack.mitre.org/techniques/T1686/) | Disable or Modify System Firewall | Reglas del firewall del host | Reglas reconstruidas al arrancar (OPS); exportación del estado en solo lectura a un panel local (DH) | Vista del panel | Pendiente: alertas sobre cambios en las reglas del firewall | Documentado |
| [T1110.001](https://attack.mitre.org/techniques/T1110/001/) | Password Guessing | Inicios de sesión de aplicación y administración, SSH | Protección frente a fuerza bruta en la aplicación con la dirección real del cliente (NC); bloqueo de administración (DNS) | Limitación de tasa a nivel de aplicación | Pendiente: respuesta automática y alertas ante ráfagas de fallos | Documentado |
| [T1021.004](https://attack.mitre.org/techniques/T1021/004/) | SSH | Acceso a shell remota | SSH sobre VPN en malla, listas de permitidos del firewall por subred (DNS) | Registro local de autenticación | Pendiente: recogida centralizada y alertas sobre orígenes nuevos | Documentado |
| [T1552.001](https://attack.mitre.org/techniques/T1552/001/) | Credentials In Files | Archivos de entorno y de compose | Secretos fuera de git y fuera de las imágenes; los archivos de ejemplo solo contienen marcadores de posición (AG, OPS) | Ninguna | Pendiente: gestión de secretos y auditorías de permisos | Documentado |
| [T1552.007](https://attack.mitre.org/techniques/T1552/007/) | Container API | API de contenedores de solo lectura tras el proxy | Lista de permitidos de endpoints de inspección (DH) | Ninguna | Pendiente: revisión de lo que expone la inspección a cada consumidor | Hipótesis |

## Descubrimiento, movimiento lateral y comando y control

| ID | Técnica | Activo | Control documentado | Detección actual | Hoja de ruta | Base |
|---|---|---|---|---|---|---|
| [T1046](https://attack.mitre.org/techniques/T1046/) | Network Service Discovery | Red interna vista desde un contenedor comprometido | Reglas de salida que bloquean el acceso de las redes de agentes a los rangos de la LAN y de la VPN (DNS, AG) | Ninguna | Pendiente: ampliar la segmentación y añadir detección de escaneos | Documentado |
| [T1613](https://attack.mitre.org/techniques/T1613/) | Container and Resource Discovery | Inventario de contenedores | El proxy de solo lectura expone solo endpoints de inspección (DH) | Ninguna | Pendiente: acotación por consumidor | Documentado |
| [T1557](https://attack.mitre.org/techniques/T1557/) | Adversary-in-the-Middle | Tráfico LAN hacia interfaces de administración y DNS | Validación DNSSEC y DNS upstream cifrado (DNS) | Ninguna | Pendiente: TLS para las interfaces de administración | Documentado |
| [T1071.004](https://attack.mitre.org/techniques/T1071/004/) | DNS | C2 o exfiltración por DNS | Resolutor con filtrado y registro de consultas conservado (DNS) | Registro de consultas | Pendiente: alertas de anomalías en el comportamiento DNS | Documentado |
| [T1572](https://attack.mitre.org/techniques/T1572/) | Protocol Tunneling | Túneles legítimos y clientes VPN en el host | Ninguno documentado | Ninguna | Pendiente: línea base de destinos de túnel | Hipótesis |

## Exfiltración e impacto

| ID | Técnica | Activo | Control documentado | Detección actual | Hoja de ruta | Base |
|---|---|---|---|---|---|---|
| [T1567](https://attack.mitre.org/techniques/T1567/) | Exfiltration Over Web Service | Datos almacenados y copias de seguridad | Filtrado de salida hacia la LAN para las redes de agentes (AG) | Ninguna | Pendiente: lista de permitidos de salida y medición de tráfico | Hipótesis |
| [T1485](https://attack.mitre.org/techniques/T1485/) | Data Destruction | Datos de servicios | Trabajos de copia de seguridad versionados por servicio, con fuentes de solo lectura (OPS) | Vista del estado de los trabajos de copia (OPS) | Pendiente: alertas de fallo en las copias de seguridad | Documentado |
| [T1486](https://attack.mitre.org/techniques/T1486/) | Data Encrypted for Impact | Datos de servicios | Copias de seguridad versionadas (OPS) | Ninguna | Pendiente: copia fuera de las instalaciones y pruebas de restauración programadas | Documentado |
| [T1490](https://attack.mitre.org/techniques/T1490/) | Inhibit System Recovery | Almacén de copias de seguridad | Fuentes de copia de solo lectura (OPS) | Ninguna | Pendiente: copia de seguridad fuera del alcance de un compromiso del host | Documentado |
| [T1489](https://attack.mitre.org/techniques/T1489/) | Service Stop | Servicios | Comprobaciones de estado; alertas al chat por contenedores no saludables o terminados (OPS) | Alertas push y monitorización de disponibilidad (OPS) | Pendiente: mayor cobertura de comprobaciones de estado | Documentado |
| [T1499](https://attack.mitre.org/techniques/T1499/) | Endpoint Denial of Service | Recursos del host | El túnel oculta la dirección de origen (DNS) | Monitorización de disponibilidad (OPS) | Pendiente: límites de recursos por servicio | Documentado |
| [T1496](https://attack.mitre.org/techniques/T1496/) | Resource Hijacking | CPU y memoria del host | Ninguno documentado | Ninguna | Pendiente: límites de recursos y alertas por carga sostenida | Hipótesis |
