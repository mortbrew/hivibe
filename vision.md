# Vision
## Purpose
A keyboard-first Rust/ratatui Plex music client, with Plexamp as the target for functionality and looks.
## In scope
Scaffolding on vibekit; Plex PIN sign-in plus token paste; libmpv playback; Plexamp-style home shelves; Track/Artist/Library Radio, Sonically Similar, and Mixes; full album art with a retro half-block fallback like boxvibe; a Plex server play queue synced locally; metadata/art/offline-download cache; MPRIS and acting as a Plex remote-controllable player; remappable vim, arrow and F-keys plus a `Ctrl+K` palette; v1 scrobbling and timeline, ratings, search, lyrics, playlist editing, and an equalizer. Later install paths: `cargo install`, AUR, Homebrew, Linux binaries, vibekit self-update, Flatpak, and AppImage.
## Out of scope
Features not in the recorded v1 set; sign-in or audio backends other than the ones already decided; work that treats the app as already scaffolded (crate work is still Next).
## Design principles and non-negotiables
Share vibekit theming and style. Capital `Q` is the only quit key; lowercase `q` never quits. Shared keys are `Q`, Esc and `?`. Plexamp remains the functionality and look target. The repo is public and auditable. Git is `dev`-only, one `dev`→`main` PR at a time, and no push or merge to `main` without Toby's OK.
## Bots may decide alone
Scaffolding the crate on vibekit and implementing decisions already recorded in STATUS.md, with relevant tests and docs.
## Captain decision hold (needs Toby)
Behavior changes, new dependencies, and anything security- or data-related, including Plex tokens and auth. Changing libmpv, the PIN/token sign-in model, or the v1 feature set, and any push or merge to `main`.
