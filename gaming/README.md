# Gaming Mode

Gaming Mode is a planned, separate session intended for controller-first use.

## First prototype

1. Confirm which Steam components are available for ARM64 at the time of testing.
2. Confirm that the Mali-G57 graphics stack exposes the APIs required by the chosen UI.
3. Evaluate Gamescope only after its ARM64 build and runtime requirements are verified.
4. If Gamescope is not viable, prototype a direct fullscreen Steam Big Picture session under the supported compositor.
5. Keep Desktop Mode and a terminal recovery session available.

## Compatibility boundaries

- SteamOS for x86-64 is not a drop-in ARM64 distribution.
- Steam client availability on ARM64 does not imply Windows game compatibility.
- Proton and x86 translation layers are separate feasibility questions.
- Vulkan support in a browser or desktop app does not prove Vulkan gaming support.
- Performance must be measured on the actual CM1406.

No game compatibility claims should be published without a reproducible test on the target hardware.
