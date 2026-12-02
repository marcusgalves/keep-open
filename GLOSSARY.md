# Keep Open

macOS menu bar utility that keeps chosen applications running by detecting when they quit or are absent and reopening them hidden in the background without stealing focus.

## Language

### Application Monitoring

**Monitored App**:
A configured `.app` bundle entry persisted in `config.json` with its bundle path, optional bundle identifier, optional **Watched Process**, and per-app enabled state.
_Avoid_: Target app, tracked binary, launch entry

**Sweep**:
A monitoring pass over every **Monitored App** that performs **Bundle Identifier Self-Heal**, refreshes running state, and launches any enabled **Monitored App** that is neither running nor already in flight unless **Pause Monitoring** is active.
_Avoid_: Poll tick, health check, scan cycle

**Reopen Delay**:
The 10-second grace period between an enabled **Monitored App** terminating and the follow-up **Sweep**, giving self-updating apps time to relaunch themselves.
_Avoid_: Backoff, cooldown, debounce window

**Watched Process**:
An optional user-owned executable name checked instead of the **Monitored App** bundle itself for apps whose actual work runs inside a helper daemon (for example, `Karabiner-Core-Service`).
_Avoid_: Helper binary, child process, background task

**Pause Monitoring**:
The global switch that suspends automatic reopening across every **Monitored App** while still tracking running status so apps stay closed during updates or debugging.
_Avoid_: Maintenance mode, snooze, mute

### Bundle Identity & Lifecycle

**On-Disk Info.plist Reader**:
The metadata reader that parses `Contents/Info.plist` straight from disk instead of Foundation's process-lifetime `Bundle(url:)` cache, so in-place app updates never return stale bundle identifiers or names.
_Avoid_: Bundle cache, plist scanner, metadata cache

**Bundle Identifier Self-Heal**:
The pre-check step at the start of each **Sweep** that compares each **Monitored App**'s stored bundle identifier against the **On-Disk Info.plist Reader** and persists any non-nil change.
_Avoid_: Auto-migration, ID sync, bundle repair

**Login Agent**:
The per-user `SMAppService` launch agent that starts Keep Open at login and lets `launchd` restart it after a crash (but not after an explicit Quit), taking precedence over duplicate manual launches.
_Avoid_: Startup script, daemon service, login hook
