# Status

## Done

- Repo created (README, MIT license).
- Research and design decisions recorded below.

## Next

- Scaffold the crate on vibekit.
- Plex PIN auth.
- libmpv playback.

## Decisions

- Audio: libmpv.
- Sign-in: PIN, plus token paste.
- Home: Plexamp-style shelves.
- Radio and mixes: Track Radio, Sonically Similar, Artist Radio, Library Radio, Mixes.
- Art: full album art, with a retro half-block fallback like boxvibe.
- Play queue: Plex server queue, synced locally.
- Cache: metadata, art, and offline downloads.
- Control: MPRIS media keys, and hivibe acts as a Plex remote-controllable player.
- Keys: vim, arrows and F-keys, and a `Ctrl+K` palette. Remappable.
- v1 also includes scrobbling and timeline, ratings, search, lyrics, playlist editing, and an equalizer.
- Plexamp is the target for functionality and looks.

## Install (later)

`cargo install`, AUR, Homebrew, Linux binaries, vibekit self-update, Flatpak, AppImage.
