# MeshApp connection profile crash consistency

Research date: 18 December 2026. Scope: stable Windows x64 2.4.1+build.25, [package](../../packages/meshapp.md), [exact upstream tag](https://github.com/smikme/meshapp/tree/v2.4.1%2Bbuild.25). The unstable channel is not audited here.

## Observations

A Windows Scoop installation showed an empty connections.json after previously using saved profiles. Its SHA-256 was the standard empty-file digest (e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855). Java Preferences remained populated and the H2 database remained present; database integrity was not tested. Recreating two serial profiles produced a 534-byte file that retained its hash and timestamp across a normal exit. The incident is intermittent; the exact interruption was not captured. Earlier serial reconnects on Heltec V3/V4 are a possible trigger, not a proven cause.

## Tagged source findings

- [ConnectionManager.java:77–119](https://github.com/smikme/meshapp/blob/v2.4.1%2Bbuild.25/src/main/java/com/meshtastic/client/service/ConnectionManager.java#L77-L119): profiles reside under user.home/.meshapp/connections.json.
- [save():141–150](https://github.com/smikme/meshapp/blob/v2.4.1%2Bbuild.25/src/main/java/com/meshtastic/client/service/ConnectionManager.java#L141-L150): Files.newOutputStream(configPath) truncates the destination before Gson serialization. Exceptions are logged; no atomic replacement or backup is present in this method. Synchronization does not protect against process termination.
- [430–433](https://github.com/smikme/meshapp/blob/v2.4.1%2Bbuild.25/src/main/java/com/meshtastic/client/service/ConnectionManager.java#L430-L433): obtaining a valid owner ID triggers save(), even without a manual profile edit.
- [RootPane.java:99–154](https://github.com/smikme/meshapp/blob/v2.4.1%2Bbuild.25/src/main/java/com/meshtastic/client/system/RootPane.java#L99-L154): the custom title bar intentionally uses traffic-light buttons, including on Windows when effects are enabled. [OsDetect.java:24–47](https://github.com/smikme/meshapp/blob/v2.4.1%2Bbuild.25/src/main/java/com/meshtastic/client/platform/OsDetect.java#L24-L47) reads os.name. The appearance is not evidence of OS misdetection; the timing of the appearance change remains unexplained.
- [SessionCrashLogManager.java:358–364](https://github.com/smikme/meshapp/blob/v2.4.1%2Bbuild.25/src/main/java/com/meshtastic/client/logging/SessionCrashLogManager.java#L358-L364): normal exit removes active diagnostics.
- [SelfUpdateLauncher.java:73–80](https://github.com/smikme/meshapp/blob/v2.4.1%2Bbuild.25/src/main/java/com/meshtastic/client/update/SelfUpdateLauncher.java#L73-L80): the manifest's meshapp.payloadLauncher.disabled property is supported. No direct link to profile truncation or title-bar selection was found.

## Controlled reproduction

Verified on Linux, OpenJDK 21.0.12.1, with a synthetic 534-byte JSON file in a temporary directory. This is a minimal Java API reproduction, not execution of MeshApp or Gson. Compile the following Probe.java:

```java
import java.nio.file.*;
import java.io.*;

class Probe {
    public static void main(String[] args) throws Exception {
        try (var w = new OutputStreamWriter(
                Files.newOutputStream(Path.of(args[0])),
                java.nio.charset.StandardCharsets.UTF_8)) {
            System.out.println("OPEN");
            System.out.flush();
            Thread.sleep(60000);
            w.write("[]");
        }
    }
}
```

In a disposable directory run javac Probe.java, then:

```python
import subprocess, pathlib, hashlib

p = pathlib.Path("connections.json")
for i in range(3):
  p.write_bytes(b"[" + b" " * 532 + b"]")
  q = subprocess.Popen(["java", "Probe", str(p)], stdout=subprocess.PIPE)
  assert q.stdout.readline().strip() == b"OPEN"
  q.kill()
  q.wait()
  print(i + 1, p.stat().st_size, hashlib.sha256(p.read_bytes()).hexdigest())
```

All three attempts produced zero bytes and the empty-file SHA-256 above. The artificial delay and SIGKILL demonstrate the vulnerable interval, not its natural duration, incident frequency or actual cause on Windows.

## Proposed upstream fix

Serialize to a unique temporary file in the same directory, close and validate it, then replace the destination atomically where supported. Handle unsupported atomic moves without silently risking the only valid copy; preserve a validated last-known-good backup. Consider durability requirements separately from atomic visibility. Avoid redundant writes, report save failures to the UI and test recovery from empty or malformed JSON.

## Remaining tasks

- [ ] Compare the exact stable and unstable source and original MSI versus Scoop extraction in separate disposable Windows accounts or VMs. Isolate both filesystem data and HKCU Java Preferences; do not rely on user.home alone.
- [ ] Test at least 20 clean launch/exit cycles and controlled profile writes, recording file size, hash, JSON validity and active diagnostics before exit.
- [ ] Reproduce interruption in the actual application using a controlled write barrier or debugger, then test unmodified release timing separately. Kill only test processes, preserve evidence and never use real profiles.
- [ ] Check reconnect-driven writes, H2 integrity and the visual-effects transition independently.
- [ ] Prepare upstream issue and regression tests; verify a fix before considering package changes. No upstream issue or manifest change has been made.

[Back to mesh radio research](README.md)
