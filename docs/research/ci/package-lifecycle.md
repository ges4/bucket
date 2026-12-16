# Package lifecycle checks

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

- [ ] **Install** (`install.yml`): test selected changed packages in disposable clean Windows environments, check exit status, installed files, shims and shortcuts. Start with a safe allowlist; isolate untrusted installers, use no repository secrets and minimal permissions, and define exclusions for drivers, reboot-dependent packages, interactive installers and large downloads. Expand coverage gradually.
- [ ] **Uninstall**: test removal, shortcuts, shims, registry entries, services, tasks and documented user-data retention in the same disposable environments; expose an independent result if useful.
- [ ] **Update**: test old-to-new version transitions, persistence, shortcuts and expected configuration migration; do not conflate an Excavator manifest update with an actual install/update test.
