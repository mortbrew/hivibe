# hivibe

Keyboard-first, Plexamp-style Plex music player as a terminal UI. Rust and [ratatui](https://github.com/ratatui/ratatui). Shared UI behavior (themes, theme picker, self-update) comes from [vibekit](https://github.com/mortbrew/vibekit).

Check vision.md before deciding a change; escalate anything it doesn't clearly cover (Captain decision hold).

Vibekit keys: `Q` quits, `Esc` closes the top dialog, `?` opens help. Dialogs dim the background.

## Build and test

Planned commands (no crate yet):

```bash
cargo build
cargo test
cargo clippy -- -D warnings
cargo fmt --check
```

Run only the tests relevant to what you touched. Report a short pass/fail summary.

## Layout

Planned:

- `src/main.rs`
- `src/app`
- `src/ui`
- `src/plex` — Plex API client
- `src/player` — libmpv

## Conventions

- Git: work on `dev` only. One `dev`-to-`main` pull request at a time. Do not push to or merge into `main` from an agent.
- When a piece would be useful in more than one vibekit app, suggest moving it back to vibekit instead of copying it here.
