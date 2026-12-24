# Prometheus Monitoring & Alerting Scripts

Historical Linux administration scripts for exploring Prometheus-based host monitoring, service management and alert delivery. These scripts illustrate the components of an observability stack; they are retained as a learning reference rather than a supported installer.

## Monitoring flow

```mermaid
flowchart LR
    N[Linux host / Node Exporter] -->|Metrics scraped| P[Prometheus]
    P -->|Alert notifications| A[Alertmanager]
    A --> M[Mail relay]
    A --> S[Slack configuration]
```

## Components

| Script | Role | Version in source |
| --- | --- | --- |
| [prometheus.sh](prometheus.sh) | Installs Prometheus binaries and a systemd service | 2.2.1 |
| [Node-exporter.sh](Node-exporter.sh) | Exposes Linux host metrics and creates a systemd service | 0.16.0 |
| [alertmanager.sh](alertmanager.sh) | Sets up Alertmanager and provides configuration examples | 0.15.0 |
| [mailserver.sh](mailserver.sh) | Installs and configures a local Postfix mail relay | Not pinned |

## Safe review workflow

1. Read the scripts and review every download, service definition and configuration write.
2. Use a disposable Linux VM; do not run the scripts on production infrastructure.
3. Replace the legacy version pins only after checking compatibility, trusted release assets and checksums.
4. Validate configuration and service status, then test scraping and notification delivery in the lab.

The scripts assume privileged execution and modify system users, directories and services. The mail script overwrites a Postfix configuration. Alert routing and authentication must be configured separately; do not expose monitoring or mail services to untrusted networks.

## Offline validation and architecture

```bash
bash tests/test_shell_syntax.sh
```

The [CI workflow](.github/workflows/ci.yml) runs the non-destructive syntax check. [Architecture and validation notes](docs/architecture.md) and [loopback-only configuration examples](examples/) provide a safe review path; none is an installer or a working deployment.

## Modernization opportunities

- Parameterized, idempotent installation and verified downloads.
- Explicit systemd reloads, configuration validation, error handling and rollback.
- TLS, restricted network access, secret management and upgrade documentation.
- Runtime configuration validation, deployment integration tests and validated alert delivery.

**Status:** Historical learning scripts. Modern compatibility and end-to-end operation have not been validated.
