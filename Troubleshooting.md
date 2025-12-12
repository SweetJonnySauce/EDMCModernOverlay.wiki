# Troubleshooting Modern Overlay

Use these steps to gather diagnostics when the overlay misbehaves. EDMC’s own DEBUG log level drives the EDMC Modern Overlay logger (plugin, client, controller, payload mirror) so a single toggle unlocks full verbosity. Dev mode remains the gate for UI development helpers. Dev mode forces the same DEBUG logging behaviour even if EDMC stays at INFO/WARN.

## Set EDMC log level to DEBUG
- In EDMC, set the application log level to DEBUG (UI option if available in your build), then restart EDMC. This sets `loglevel=DEBUG` in EDMC’s config.
- DEBUG automatically raises the plugin, overlay client, and overlay controller loggers to DEBUG and creates `debug.json` on first run so payload mirroring/capture toggles are available even in release builds.
- When `capture_client_stderrout` is true, DEBUG mode (or the dev override) pipes overlay stdout/stderr back to EDMC so controller launch failures and PyQt stack traces appear in a single log.

## Where to find logs
- EDMC log (core):  
  - Windows: `%LOCALAPPDATA%\\EDMarketConnector\\EDMarketConnector.log`   
  - Linux: `~/.local/share/EDMarketConnector/EDMarketConnector.log`
  - Flatpak: `~/.var/app/io.edcd.EDMarketConnector/data/EDMarketConnector/EDMarketConnector.log`
- Overlay logs (client): `logs/EDMCModernOverlay/overlay_client.log` under the `EDMCModernOverlay` plugin directory (or `logs/EDMCModernOverlay/overlay-payloads.log` when payload mirroring is on).
- Overlay Controller log: `logs/EDMCModernOverlay/overlay_controller.log` 

## Enable overlay dev mode (optional)
- Run the overlay in DEV mode by updating `version.py` and making sure `__version__` ends with `-dev` (e.g., `0.7.4-dev`), or export `MODERN_OVERLAY_DEV_MODE=1` before launching EDMC. Set `MODERN_OVERLAY_DEV_MODE=0` to force release behaviour.
- Verify startup: the EDMC log will include `Running Modern Overlay dev build (...)`.
- Dev mode now forces every Modern Overlay logger (plugin, overlay client, overlay controller, payload mirror) to DEBUG even if EDMC stays at INFO/WARN, and stdout/stderr capture follows suit whenever `capture_client_stderrout` is true. Use this to debug locally without touching EDMC’s setting.
- Dev mode still unlocks `debug.json` visual helpers (tracing, payload mirroring, repaint logging, group outlines, title-bar tweaks, etc.), so keep it disabled for normal gameplay builds.



## Configure diagnostics from the preferences panel
- Open EDMC’s settings and select the Modern Overlay tab. When DEBUG logging (or dev mode) is active a new **Diagnostics** group appears.
- Use the **Capture overlay stdout/stderr** checkbox to mirror the client/controller output back into the EDMC log without editing `debug.json`.
- Enable the **Override overlay log retention** switch to clamp the rotating client logs (1–20 files), or clear it to fall back to the normal preference.
- Enter a comma-separated list of plugin IDs in the exclusion field to keep noisy payload sources out of `overlay-payloads.log`.
- Gridlines, grid spacing, and payload ID cycling are now regular user controls instead of dev-only toggles, so release builds can use them while troubleshooting layout problems.



## Manual config reference

Most users never need to edit JSON by hand because the Diagnostics section writes these values for you, but support workflows sometimes require double-checking what is on disk. `debug.json` is the troubleshooting store; only edit it when you want to seed capture/log-retention defaults before EDMC launches:

```json
{
  "capture_client_stderrout": true,
  "overlay_logs_to_keep": 5,
  "payload_logging": {
    "overlay_payload_log_enabled": true,
    "exclude_plugins": []
  }
}
```

`dev_settings.json` is only honoured in dev mode and holds purely developer-facing toggles:

```json
{
  "tracing": {
    "enabled": false,
    "payload_ids": []
  },
  "overlay_outline": true,
  "group_bounds_outline": true,
  "payload_vertex_markers": false,
  "repaint_debounce_enabled": true,
  "log_repaint_debounce": false
}
```

If you do edit these files manually, restart EDMC afterwards so the plugin reloads them, and make sure EDMC log level is still set to DEBUG so diagnostics remain active.
