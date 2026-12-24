# Monitoring architecture — safe lab reference

```mermaid
flowchart LR
    subgraph Host[Monitored Linux host]
      N[Node Exporter metrics]
    end
    subgraph Monitoring[Restricted monitoring network]
      P[Prometheus scraper and time-series storage]
      A[Alertmanager grouping and routing]
      N -->|Pulled metrics| P
      P -->|Firing alerts| A
    end
    A -. Future approved integration .-> R[Notification receiver]
```

The examples are conceptual, not verified live installations. The historical scripts install obsolete version pins, create system users, write systemd services and in one case overwrite Postfix settings. They must not be run as part of CI. No credentials, public endpoint or real notification receiver is included.

## Non-destructive validation

```bash
bash tests/test_shell_syntax.sh
```

The test normalizes CRLF in temporary copies and runs Bash's syntax parser; it never runs any installer. CI performs the same check. Passing syntax checks does not prove installation correctness or runtime compatibility.

## Example configuration review

The [examples](../examples/) folder contains minimal loopback lab YAML for demonstration. With a compatible installed promtool/Alertmanager tool, use configuration validation and rule tests before considering a deployment. These files do not change system configuration or enable notifications.

## Modernization backlog

- Select compatible supported versions, verify downloads and checksums.
- Replace privileged one-shot scripts with idempotent, parameterized installation.
- Restrict access, enable TLS where required and configure the actual notification receiver through an approved secret-management process.
- Test scrape targets, alert delivery, upgrades, rollback and data retention in an isolated environment.
