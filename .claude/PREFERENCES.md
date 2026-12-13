# System Preferences (cross-platform)

Personal desktop/editor/terminal preferences for Nicklas. Apply these by default when
setting up a new machine or touching font/theme/terminal-color settings, unless the user
says otherwise for that specific context. Source of truth for the Arch desktop's actual
values: `~/.dotfiles`' `.config/omarchy/themes/singularity-void/` (Forest: `singularity-forest/`) (tracked at
github.com/Zasam/dotfiles).

## Font

Primary: **Cascadia Mono / Cascadia Code**, Nerd Font-patched build ("CaskaydiaMono Nerd
Font Mono" on Linux). Chosen via a live A/B comparison against 5 other installed
monospace fonts (Aug 2026) — clear winner at 9/10. Held up in a second round on
2026-10-28 against 8 newly installed Nerd Fonts (Geist, Commit, Zed, 5× Monaspace) — none
beat it; Geist Mono came closest.

Ranked results (worst to best):
| Font | Rating |
|---|---|
| MonaspiceKr Nerd Font Mono (Monaspace Krypton) | 1/10 |
| MonaspiceRn Nerd Font Mono (Monaspace Radon) | 2/10 |
| Nimbus Mono PS | 4/10 |
| MonaspiceXe Nerd Font Mono (Monaspace Xenon) | 5/10 |
| CommitMono Nerd Font Mono | 6/10 |
| ZedMono Nerd Font Mono | 6/10 |
| Liberation Mono | 6.5/10 |
| JetBrainsMonoNL Nerd Font Mono | 7/10 |
| Adwaita Mono | 7/10 |
| MonaspiceNe Nerd Font Mono (Monaspace Neon) | 7/10 |
| MonaspiceAr Nerd Font Mono (Monaspace Argon) | 7/10 |
| iA Writer Mono S | 8/10 |
| GeistMono Nerd Font Mono | 8/10 — runner-up with Nerd glyphs |
| **CaskaydiaMono Nerd Font Mono** | **9/10 — preferred** |

JetBrainsMono Nerd Font Mono (the prior default) wasn't directly re-rated in this pass but
was the previous daily driver, so it's a safe fallback if Cascadia truly isn't installable
somewhere.

**Install per platform:**
- **Linux (Arch/Omarchy)**: `omarchy font set "CaskaydiaMono Nerd Font Mono"` — already
  applied. Underlying package is a Nerd Fonts "CascadiaMono" release.
- **Windows**: Windows Terminal ships plain "Cascadia Code"/"Cascadia Mono" by default,
  but that build has **no** icon glyphs. For the icon-patched Nerd Font version used here:
  `winget install DEVCOM.CascadiaCodeNerdFont`, or download the "CascadiaMono" zip from
  github.com/ryanoasis/nerd-fonts/releases and install the .ttf files manually. Then set
  it as the font in Windows Terminal, VS Code, and any other terminal/editor profile.
- **macOS**: `brew install --cask font-caskaydia-mono-nerd-font`.

## Color theme — dark navy + violet ("Singularity Void")

Since 2026-12-13 the preference is a dark navy/blue-grey palette (not pure black) with a
single violet accent — the "Singularity Void" Omarchy theme, tuned live in kitty for long
terminal sessions. Reuse these values when setting a terminal color scheme, editor theme,
or any themeable app's accents (closest built-ins: Tokyo Night / Nightfox families):

| Role | Hex |
|---|---|
| Background | `#0D1118` |
| Surface / lighter background | `#131A24` |
| Foreground (neutral off-white body text) | `#C5CDD8` |
| Dim text / muted | `#8A94A3` / `#636E80` |
| Accent (steel blue) | `#5B8DB8` |
| Standout accent + cursor | `#A78BFA` (violet) |
| Selection background (fg unchanged) | `#2A3A55` |
| ANSI black | `#161B24` |
| ANSI red | `#EF4A6B` |
| ANSI green | `#9ECE6A` |
| ANSI yellow | `#E6C384` |
| ANSI blue | `#6FA3E0` |
| ANSI magenta | `#A78BFA` |
| ANSI cyan | `#5CC6BA` |
| ANSI white | `#A3ADBA` |
| Bright black | `#636E80` |
| Bright red | `#FF6B85` |
| Bright green | `#B8E68A` |
| Bright yellow | `#F2D08F` |
| Bright blue | `#8FBCF5` |
| Bright magenta | `#C4B5FD` |
| Bright cyan | `#80DCD0` |
| Bright white | `#E6EDF5` |

Notes on intent:
- Body text is a neutral off-white, not tinted blue — a blue-tinted foreground read as
  tiring and monotone. Every ANSI color keeps its usual meaning (red = error, green =
  added) and reaches readable contrast on the background; bright black stays legible.
- Violet is the one standout color (cursor, focused/selected states, border gradient
  blue→violet); everything else stays cool and quiet.
- Small rounded corners (Hyprland rounding 6) and the Bibata-Modern-Ice mouse cursor go
  with this theme.
- Prompts/TUIs (Starship) use ANSI color names rather than hex so they follow the
  terminal palette.

**Alternative: dark forest green ("Singularity Forest")** — the previous default, still
installed: background `#0B1710`, foreground/accent `#4FD98C`, secondary `#34A65F`, warm
orange cursor `#FF7F41`, reds kept red. Full per-app values in the dotfiles'
`singularity-forest/` theme.

## Applying this on a new machine

1. Font first (see install steps above), then color theme.
2. For an app with real theme support (Windows Terminal, VS Code, a Nerd-Font-aware
   terminal), build/select a color scheme from the hex table above rather than leaving the
   app's purple/blue default.
3. Confirm with the user before doing a large, hard-to-reverse setup step (e.g. installing
   many fonts/extensions) — this file states *preferences*, not blanket permission to
   modify a machine unattended.
