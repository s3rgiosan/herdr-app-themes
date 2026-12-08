# Changelog

All notable changes to herdr-app-themes will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.4.0] - 2026-12-08

### Added

- Fairyfloss (dark) theme, adapted from Ghostty's bundled `Fairyfloss`, with five ANSI colors and the selection changed for readability. Props to [@kdo](https://github.com/kdo) for this release ([#8](https://github.com/s3rgiosan/herdr-app-themes/pull/8)).
- Rosé Pine Dawn (inspired by) light theme: starts from the Dawn palette, with darker Gold, Foam and Rose, its own bright colors, accent and panel colors.

## [1.3.0] - 2026-12-07

### Changed

- Theme maker: the panel shows six basic colors and the ANSI colors up front; the other app colors are folded under "Fine-tune", follow the basics live, and show what they follow (`auto`, `= ansi4`). ↺ puts a color back to Herdr's default. Props to [@kdo](https://github.com/kdo) for this release ([#6](https://github.com/s3rgiosan/herdr-app-themes/pull/6)).
- Theme maker: hovering a color outlines where it shows in the preview, and clicking its name scrolls there.
- Theme maker: the color picker has an opacity slider for app colors (`colors.*`), which Herdr accepts as `#rrggbbaa`.
- Theme maker: larger text in the panel, and a favicon.

### Fixed

- Theme maker: colors a theme leaves out are now worked out with Herdr's own formulas (`resolve()` in herdr-app), so the preview matches the app. Before, `raised`, `done`, `working` and others used guesses.
- Theme maker: the preview uses the same color keys as Herdr for the search box, settings dialog, buttons, toggle, segmented control and agent status.
- Theme maker: exports always include `selection`, which Herdr requires.
- Theme maker: a Ghostty import keeps only the terminal colors instead of writing 20 guessed app colors into the JSON.

## [1.2.0] - 2026-12-04

### Added

- Theme maker (source in `maker/`, published to GitHub Pages by a workflow): a browser tool to build and preview themes, with Ghostty and Herdr JSON import. Props to [@kdo](https://github.com/kdo) for this feature ([#2](https://github.com/s3rgiosan/herdr-app-themes/pull/2)).

## [1.1.0] - 2026-12-04

### Added

- Catppuccin Latte (light) and Catppuccin Macchiato (dark) themes for the Herdr desktop app, with the 16 ANSI colors, background, foreground, cursor and selection of the official Catppuccin Ghostty port (`catppuccin/ghostty`). Props to [@kdo](https://github.com/kdo) for this feature ([#1](https://github.com/s3rgiosan/herdr-app-themes/pull/1)).

## [1.0.0] - 2026-12-04

### Added

- Catppuccin Mocha theme for the Herdr desktop app, with the 16 ANSI colors, background, foreground and cursor of Ghostty's bundled `Catppuccin Mocha` theme.

### Changed

- The repository is renamed from `herdr-app-theme-catppuccin-mocha` to `herdr-app-themes` so it can hold more than one theme. Install URLs use the new name.

[Unreleased]: https://github.com/s3rgiosan/herdr-app-themes/compare/1.4.0...HEAD
[1.4.0]: https://github.com/s3rgiosan/herdr-app-themes/compare/1.3.0...1.4.0
[1.3.0]: https://github.com/s3rgiosan/herdr-app-themes/compare/1.2.0...1.3.0
[1.2.0]: https://github.com/s3rgiosan/herdr-app-themes/compare/1.1.0...1.2.0
[1.1.0]: https://github.com/s3rgiosan/herdr-app-themes/compare/1.0.0...1.1.0
[1.0.0]: https://github.com/s3rgiosan/herdr-app-themes/releases/tag/1.0.0
