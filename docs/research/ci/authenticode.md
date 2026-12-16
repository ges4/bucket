# Authenticode checks

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Security and supply-chain checks

- [ ] **Authenticode** (`authenticode.yml`): inspect signatures of downloaded EXE, DLL and MSI files and, where practical, binaries inside archives. Record signature status, signer, certificate chain and timestamp; compare with an approved publisher baseline. Report changed publishers, invalid signatures and unexpectedly unsigned releases separately; legitimately unsigned packages need explicit exceptions, not a blanket failure. Do not execute downloads. Decide how to handle catalogue signatures, revocation, expired certificates and certificate rotation.
