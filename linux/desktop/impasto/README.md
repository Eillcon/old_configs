# Impasto migration

Original snapshot copied without QML changes. Run `linux/desktop/impasto/deploy.sh --plan` then `--apply` to deploy the baseline with backups. Requires the original Hyprland and Quickshell dependencies; see snapshot/packages. Existing Noctalia installer is unchanged. Mango is not a drop-in replacement: shell.qml uses Hyprland global shortcuts and dispatch, and HyprlandService and compositor scripts require a port. Runtime not tested. Machine state is intentionally not copied.
