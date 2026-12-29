# Panzoid on Windows

Reviewed 2026-12-29. Status is exploratory. No manifest or launcher has been tested.

## Distribution

[Panzoid Gen4](https://panzoid.com/apps/gen4) runs in a browser. The
[compatibility FAQ](https://panzoid.com/pricing) lists Chromium-based browsers
as supported. The reviewed upstream pages did not identify a standalone
Windows installer, portable archive or versioned desktop release.
[WebCatalog](https://webcatalog.io/en/apps/panzoid) offers a separate window
through its own desktop client. That route adds another dependency.

## Proposed package

Evaluate one `Panzoid` launcher with Start menu entries for the
[home page](https://panzoid.com/), classic Clipmaker and Gen4. Include editor
shortcuts only after confirming that the links open the intended editors
from a clean browser profile. A product page may require another click.

Try Edge with `--app=https://panzoid.com/` first, then test other installed
Chromium browsers. Resolve the executable automatically at user launch,
including for global installations. If none is available, show a clear
diagnostic. Leave the default browser and existing user profiles untouched.
Document the network requirement and which browser retains site data.

Separate packages would be useful only if the editors acquire independent
installation or update requirements. Revisit a shared launcher helper when
another service needs the same behavior.

## Remaining tasks

- [ ] Verify editor URLs, sign-in redirects, project import and export, and whether upstream offers an installable PWA or a Windows build.
- [ ] Check original icon sources and permitted use. Decide how to version launcher changes independently of hosted editor updates.
- [ ] Test unattended installation, launch with and without a supported browser, update, reset and uninstall on Windows. Verify that removal deletes only package-owned shortcuts and files.

[Research index](README.md)
