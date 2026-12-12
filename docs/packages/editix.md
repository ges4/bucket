# EditiX

| | |
|---|---|
| Manifest | [`bucket/EditiX.json`](../../bucket/EditiX.json) |
| Upstream | [editix.com](https://www.editix.com/) ([AlexandreBrillant/Editix-xml-editor](https://github.com/AlexandreBrillant/Editix-xml-editor), GPL-3.0 or later) |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=EditiX) (`unigetui://package?manager=scoop&source=gesu&id=EditiX`) |

XML editor in Java: real-time tree view, XSLT editor and debugger, visual W3C Schema editor, XQuery, XSL-FO, JSON, XML projects and an optional LLM assistant. Since 2026 it is free and open source under the GPL; a commercial license exists only for companies that need other terms. Needs Java 8 or newer with `javaw` on the PATH: the manifest [suggests](https://github.com/ScoopInstaller/Scoop/wiki/App-Manifests#optional-properties) `java/temurin-jre`.

The download is upstream's binary ZIP from editix.com; the GitHub repository has the sources and tags but no built releases. The ZIP's name carries only the year (`editix2027.zip`), and builds within a year replace it under the same name: `checkver` reads *Version 2027 - Build 270826* from the home page, so the package version is `<year>.<build>`, and Excavator's re-hash on every run catches a rebuild. Upstream publishes no hash.

Upstream starts EditiX with `run.bat`, which keeps a console window open. The shortcut runs `EditiX.cmd` instead, written at install time from the `set CLASSPATH` and `java` lines of `run.bat` (so a changed classpath follows) with `java` replaced by `START "" javaw`, from the app folder. `run.bat` stays in the app folder for when Java's error output is needed. EditiX has no application icon of its own (its window icon is a white 32×32 stock glyph), so the shortcut uses the bucket's [`editix-alt.ico`](../../icons/editix-alt.ico).

Settings, recent files and projects live in `%USERPROFILE%\editix`, outside the Scoop folder: nothing to persist, they survive updates and are kept on uninstall. A copy installed without Scoop uses the same folder, so moving over needs no copying. Older releases came with a Windows installer: if one is registered in *Apps*, the install stops; `$env:GESU_ALLOW_EXISTING = '1'` lets both copies exist side by side (it does not take the old copy over). Install, update and uninstall also stop while EditiX runs: it is detected by its main class `com.japisoft.editix` in the command line of `java.exe`/`javaw.exe`, because it runs from the Java folder, which Scoop's own check does not see.

Not in Scoop's Main or Extras buckets.

[All packages](../../README.md#packages)
