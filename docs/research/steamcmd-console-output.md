# SteamCMD: delayed, missing and out-of-order console output

Research date: 15 December 2026. Trigger: the maintainer experienced mixed SteamCMD output on Windows and noticed a possible analogy with [TinyNvidiaUpdateChecker #304](https://github.com/HawaiiBeach/TinyNvidiaUpdateChecker/issues/304). Historical reports and API documentation are evidence, not a reproduction on the current SteamCMD build. This note supplements SteamCMD packaging and launcher validation; it does not propose a new manifest or a mandatory wrapper.

## Evidence

| Source | Observation | Confidence and limits |
|---|---|---|
| [Stack Overflow, 20 Aug 2014](https://stackoverflow.com/questions/25407924/getting-live-output-from-steamcmd-console-c-sharp) | A C# process reader receives initial messages, then progress and earlier startup messages together at exit, in the wrong order. The sample also has encoding corruption. | User report, closely matches the maintainer's symptom; encoding is a separate issue. |
| [ValveSoftware/Source-1-Games #1684](https://github.com/ValveSoftware/Source-1-Games/issues/1684) | On 28 May 2015, Valve contributor alfred-valve acknowledged that `setvbuf()` initialization depended on whether SteamCMD created its own console. In 2014, stevenh proposed line buffering but explicitly noted that it did not explain the mixed output. | Historical vendor acknowledgement of a buffering initialization defect; not proof of the current implementation or of every symptom. |
| [Same issue, subsequent Windows reports](https://github.com/ValveSoftware/Source-1-Games/issues/1684) | PhonicUK reported output reaching the console screen buffer outside normal stream capture. Other reports discuss missing data in redirected stdout. | Community observation, not verified by inspecting SteamCMD source or tracing API calls. |
| [ValveSoftware/Source-1-Games #352, 30 Apr 2013](https://github.com/ValveSoftware/Source-1-Games/issues/352) | A Windows server manager author reported SteamCMD spawning additional instances, including during self-update, making output capture and exit detection difficult. | User report; parent/child process lifetime and inherited handles need separate tests. |
| [ValveSoftware/steam-for-linux #9683](https://github.com/ValveSoftware/steam-for-linux/issues/9683) | From June 2023, users reported missing `app_info_print` output with `+quit` on Linux and Windows. On 22 Mar 2024, a user reported that adding `+logoff` recovered output but sometimes inserted a stray `OK` into the data dump. | Evidence of output timing/interleaving problems, not proof of the same root cause. Workarounds were reported to stop working later. |
| [WindowsGSM/SteamCMD.ConPTY](https://github.com/WindowsGSM/SteamCMD.ConPTY) | An MIT-licensed C# library uses Windows pseudoconsole support to obtain live SteamCMD output. | Existing integration approach, not tested here; does not guarantee original ordering or lossless structured output. |

## Mechanisms to distinguish

- Producer-side buffering: bytes in a child process's C runtime buffer may be emitted later than unbuffered output. Flushing a parent-side C# stream does not flush the child's CRT. The historical `_IOLBF` suggestion is not portable: on Microsoft CRT it behaves like full buffering. See [Microsoft setvbuf](https://learn.microsoft.com/en-us/cpp/c-runtime-library/reference/setvbuf).
- Multiple destinations: stdout, stderr, log files and console-specific APIs need not share one ordered queue. Direct screen-buffer writes may be absent from redirected pipe capture. This can explain different interactive and captured output without implying intentional obstruction.
- Reader-side effects: independent asynchronous stdout/stderr readers, line-oriented callbacks, partial lines and carriage-return progress updates can obscure ordering. Drain both streams concurrently and wait for EOF and reader completion; do not rely on the first process exit alone. Separate timestamps record receipt, not the original emission order. See [Process.StandardOutput](https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.standardoutput).
- Process replacement: first-run self-update and child processes may invalidate a wrapper's assumption that one PID represents the entire task. Distinguish process exit, pipe closure and actual completion.
- Terminal state: console modes, cursor, screen buffer and VT sequences can change terminal presentation even when the underlying byte stream is correct. Save and compare modes before/after, rather than assuming a buffering defect. See [Console modes](https://learn.microsoft.com/en-us/windows/console/getconsolemode) and [ConPTY](https://learn.microsoft.com/en-us/windows/console/creating-a-pseudoconsole-session).

## Intentional protection hypothesis

The maintainer recalls reading that the behavior might have been an intentional Valve developer measure against third-party output capture. No original source, Valve statement, or code evidence confirming that intention was located. Preserve this as an unverified recollection, not a factual finding. The acknowledged initialization defect and reported alternative output paths are sufficient reasons to investigate ordinary console implementation and integration bugs first. Do not equate unusual output handling with anti-tamper, DRM or a security control.

## Relevance to TinyNvidiaUpdateChecker

[TNUC #304](https://github.com/HawaiiBeach/TinyNvidiaUpdateChecker/issues/304), opened 28 Oct 2026, reports abnormal CLI behavior after exit with an attached image and little textual detail. The maintainer's SteamCMD experience motivated the comparison. The issue's text was retrieved; the attachment and TNUC implementation were not analyzed in this review. A shared cause is not established. Check asynchronous writes and subprocess output completion, terminal mode restoration, progress rendering and escape sequences independently.

## Windows validation plan

1. Record OS, terminal, shell, SteamCMD build and launch command. Use an isolated copy with anonymous login only; no real account credentials, private logs or Steam Guard codes. Test a fresh bootstrap separately from an already updated copy.
2. Compare ordinary interactive execution, redirected stdout/stderr, merged output and ConPTY. Use a harmless query such as `+login anonymous +app_info_print 232330 +quit`; compare with a separate run using `+logoff +quit` and with an interactive quit. The historical workaround is not a guaranteed fix.
3. Capture raw output bytes and timestamped chunks, exit codes, process tree and pipe EOF. Compare missing, delayed, reordered and duplicated records, encoding, carriage returns and VT control sequences. Do not treat a merged stream as proof of original ordering.
4. Check whether a launcher or Scoop shim changes the result versus the real executable. Verify first-run self-update and exit semantics before choosing a launcher design. Avoid automatic changes to console modes or binary patching.
5. For TNUC, reproduce #304 separately in Windows Terminal and conhost, capture console input/output modes before and after the process, and inspect outstanding writes and cleanup paths. Report results upstream only after distinguishing presentation defects from output ordering.

No Windows execution, API trace, binary modification, new package, or upstream comment publication was performed for this note. Two GitHub issue pages were unavailable through the web reader but their issue bodies were retrieved via the GitHub connector. Historical reports must not be interpreted as current regression tests.

[Research index](README.md) · [TODO](../../TODO.md)
