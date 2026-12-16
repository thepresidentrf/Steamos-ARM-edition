# ASUS CM1406 hardware profile

## Reference platform

The upstream project `codebutnotnerd/boot-arch-linux-on-CM1406-asus-without-using-ssh` identifies the device as board `google,tarkin`, MediaTek MT8189 and Mali-G57.

Its README (v1.70) reports successful tests for USB boot in Developer Mode, built-in display, keyboard, touchpad, MT7925 Wi-Fi, Hyprland on Mali-G57, speakers and Bluetooth audio. It also reports limitations and unconfirmed items; consult the upstream README and reference notes before relying on any feature.

## Integration rules

- Keep the upstream boot/kernel/device-specific path intact until a replacement is proven.
- Treat GPU acceleration as a specific integration, not generic Mesa support.
- Keep a terminal/software-rendering recovery path.
- Record exact package versions, kernel release, firmware files and test date for every hardware test.
- Distinguish upstream-reported results from tests independently repeated for SteamOS ARM Edition.

## Test checklist

| Area | Current evidence | Our status |
|---|---|---|
| USB boot | Reported by upstream | Not independently re-tested |
| Display / keyboard / touchpad | Reported by upstream | Not independently re-tested |
| MT7925 Wi-Fi | Reported by upstream | Not independently re-tested |
| Mali-G57 desktop rendering | Hyprland reported by upstream | Not independently re-tested |
| Audio / Bluetooth | Reported by upstream | Not independently re-tested |
| Hardware video decode | Upstream says unavailable | Known limitation |
| Suspend | Upstream says disabled | Known limitation |
| Touchscreen / microphone | Not confirmed upstream | Unknown |
