# Desktop tools

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Desktop tools

- [ ] **luducat-innoextract**: [luducat/luducat-innoextract](https://github.com/luducat/luducat-innoextract), Zlib fork supporting Inno Setup through 7.1. As of 13 Dec 2026 no published release assets; revisit when official Windows builds are available. The crazy-max fork already provides a separate Windows CLI package.

- [ ] **AutoHotkey**: scripting for hotkeys and automation (GPL-2.0). To check: v2 and v1 (legacy scripts) as two packages?
- [ ] **Open-Shell**: classic Start menu ([Open-Shell/Open-Shell-Menu](https://github.com/Open-Shell/Open-Shell-Menu), MIT), 4.4.198. To check: the setup's MSIs, Explorer shell extension registration (global, restart Explorer), uninstall cleanly; Nonportable has one?
- [ ] **OneDrive**: (Microsoft, proprietary) per-user `OneDriveSetup.exe`. To check: whether a package that runs Microsoft's installer makes sense (it is preinstalled on Windows 11 and updates itself), or only a removal/restore helper.
- [ ] **Power Automate Desktop**: (Microsoft, proprietary); Microsoft also ships an MSI installer. To check: that MSI, machine-wide.
- [ ] **windows_exporter**: Prometheus exporter for Windows metrics: CPU, memory, disks, network, services, IIS and more ([prometheus-community/windows_exporter](https://github.com/prometheus-community/windows_exporter), MIT); scraped on port 9182. Releases ship signed MSIs that set it up as a Windows service. To check: the latest version and architectures (amd64, arm64?), whether the release also has a plain exe for a Scoop-managed service (global install, `sc.exe create` / `New-Service` with the chosen collectors, as other service packages do) rather than running the MSI; config file `config.yaml` in persist; firewall rule for 9182; conflict check for an MSI install (service `windows_exporter`); stop the service in `pre_uninstall` (Test-AppBusy).
- [ ] **Prometheus**: monitoring server and time-series database ([prometheus/prometheus](https://github.com/prometheus/prometheus), Apache-2.0), scrapes windows_exporter and others; web UI on port 9090. Official zips for Windows amd64, arm64 and 386 (`prometheus.exe`, `promtool.exe`), no installer. To check: global install with a Windows service registered by the package (no service wrapper upstream: `New-Service` works for Go binaries? or NSSM/WinSW), `prometheus.yml` and the data folder in persist, firewall rule, LTS line (2.53.x) as `Prometheus-2` next to `Prometheus-3` with alias `Prometheus`.
- [ ] **Alertmanager**: alert routing for Prometheus ([prometheus/alertmanager](https://github.com/prometheus/alertmanager), Apache-2.0), official Windows zips; same service and persist questions as Prometheus. Other official exporters with Windows builds (blackbox_exporter and more on prometheus.io/download): only on request.
- [ ] **Grafana**: dashboards for Prometheus and other sources ([grafana/grafana](https://github.com/grafana/grafana)); web UI on port 3000. Official Windows MSI and standalone zips (amd64, arm64) from dl.grafana.com. To check: the OSS edition (AGPL-3.0) rather than the default Enterprise download (Grafana Labs License); `conf\custom.ini` and `data` in persist (never edit `defaults.ini`); service: upstream recommends NSSM, or the MSI's own service (conflict check for an MSI install); checkver from the GitHub releases or grafana.com's API.
