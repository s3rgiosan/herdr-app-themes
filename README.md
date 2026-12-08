# herdr-app-themes

Themes for the [Herdr](https://herdr.dev) desktop app. Each theme is one JSON
file in `themes/` that colors terminals, sidebar, bars, panels, and accents.

| Theme | File | Mode |
|---|---|---|
| [Catppuccin Latte](#catppuccin-latte) | `themes/catppuccin-latte.json` | Light |
| [Catppuccin Macchiato](#catppuccin-macchiato) | `themes/catppuccin-macchiato.json` | Dark |
| [Catppuccin Mocha](#catppuccin-mocha) | `themes/catppuccin-mocha.json` | Dark |
| [Fairyfloss](#fairyfloss) | `themes/fairyfloss.json` | Dark |
| [Rosé Pine Dawn (inspired by)](#rosé-pine-dawn-inspired-by) | `themes/rose-pine-dawn.json` | Light |

To make your own theme, use the [theme maker](https://s3rgiosan.github.io/herdr-app-themes/)
in your browser. See [Theme maker](#theme-maker).

## Install

Requires the Herdr desktop app (tested on 0.1.16). Download a theme, then set it
by name:

```sh
curl -fsSL -o ~/.config/herdr-app/themes/catppuccin-mocha.json \
  https://raw.githubusercontent.com/s3rgiosan/herdr-app-themes/main/themes/catppuccin-mocha.json
herdr-app do app.theme '{"name":"catppuccin-mocha"}'
```

For another theme, replace `catppuccin-mocha` with its file name in both commands,
for example `catppuccin-latte`.

Herdr reads themes from `~/.config/herdr-app/themes/`, or from `themes/` under
`HERDR_APP_HOME` when that is set. Themes also show in Settings → Look.

## Uninstall

Delete the theme file, then pick another theme in Settings → Look:

```sh
rm ~/.config/herdr-app/themes/catppuccin-mocha.json
```

For another theme, replace `catppuccin-mocha` with its file name.

## Scope

These themes are for the Herdr desktop app only. The herdr terminal UI has its
own built-in themes, set with `theme.name` in its `config.toml`.

## Theme maker

A browser tool to make a new theme: a mock Herdr window, live contrast checks,
and JSON export. You set a few basic colors and the 16 ANSI colors. Every other
app color is worked out the way Herdr does it and stays out of the JSON until you
change it under "Fine-tune". Hover a color to outline where it shows in the
preview. App colors can be see-through (`#rrggbbaa`). It starts from any theme in
`themes/`, a Herdr theme file, or a Ghostty theme, and has a pick-from-screen
eyedropper in Chromium browsers.

The page is published to <https://s3rgiosan.github.io/herdr-app-themes/> by a
GitHub Actions workflow, with every file in `themes/` as a starting point, so a
new theme shows up there after it is merged. To run it locally, use
`python3 maker/build.py` and open `_site/index.html`.

Save the exported JSON in the themes folder described under Install, or run
`maker/apply.sh theme.json [screenshot.png]` to install it, switch to it and save
a screenshot of the real window.

The theme maker was built by Karine ([@kdo](https://github.com/kdo)) in
[#2](https://github.com/s3rgiosan/herdr-app-themes/pull/2).

## Catppuccin Latte

Applies the **Catppuccin Latte** palette. Catppuccin is made by the
[Catppuccin](https://github.com/catppuccin/catppuccin) community. This theme
adapts its Latte palette for the Herdr app and is not affiliated with Catppuccin
or Herdr.

### Appearance

Latte is a light theme, so Herdr sets it as the light-mode theme of the current
layout and keeps your dark-mode theme. Each layout keeps its own light and dark
theme. It shows when Settings → Look → Appearance is Light, or System with macOS
in light mode.

### Colors

Terminal colors and selection match `catppuccin-latte.conf` from the official
[Catppuccin Ghostty port](https://github.com/catppuccin/ghostty). Every Herdr
color is set explicitly, including `ring` and the status colors.

| Herdr color | Catppuccin | Hex |
|---|---|---|
| `background` | Base | `#eff1f5` |
| `foreground` | Text | `#4c4f69` |
| `cursor` | Rosewater | `#dc8a78` |
| `selection` | Blend (catppuccin/ghostty) | `#d8dae1` |
| `accent` | Mauve | `#8839ef` |
| `ring` | Mauve | `#8839ef` |
| `chrome` | Crust | `#dce0e8` |
| `canvas` | Crust | `#dce0e8` |
| `surface` | Surface 0 | `#ccd0da` |
| `selected` | Surface 1 | `#bcc0cc` |
| `border` | Surface 1 | `#bcc0cc` |
| `muted` | Subtext 1 | `#5c5f77` |
| `dim` | Overlay 2 | `#7c7f93` |

`chrome` and `canvas` are both Crust (Mocha uses Mantle and Crust), so the sidebar
and tab strip stand out from the pane. `muted` and `dim` use the darker Subtext 1
and Overlay 2 steps (Mocha uses Subtext 0 and Overlay 1) for contrast on a light
background. `working`, `blocked` and `done` are Blue, Peach and Green mixed with Text (20%,
60% and 60%), `idle` is Subtext 1 and `unknown` mixes Subtext 0 and Subtext 1, so
the status dots reach 3:1 on `chrome` and on a selected row. Reaching 4.5:1 for
`blocked` text on its tinted badge would turn it grey, so there it is about 3.6:1.

## Catppuccin Macchiato

Applies the **Catppuccin Macchiato** palette. Catppuccin is made by the
[Catppuccin](https://github.com/catppuccin/catppuccin) community. This theme
adapts its Macchiato palette for the Herdr app and is not affiliated with Catppuccin
or Herdr.

### Appearance

Macchiato is a dark theme, so Herdr sets it as the dark-mode theme of the current
layout and keeps your light-mode theme. Each layout keeps its own light and dark
theme. It shows when Settings → Look → Appearance is Dark, or System with macOS
in dark mode.

### Colors

Terminal colors and selection match `catppuccin-macchiato.conf` from the official
[Catppuccin Ghostty port](https://github.com/catppuccin/ghostty). Every Herdr
color is set explicitly, including `ring` and the status colors.

| Herdr color | Catppuccin | Hex |
|---|---|---|
| `background` | Base | `#24273a` |
| `foreground` | Text | `#cad3f5` |
| `cursor` | Rosewater | `#f4dbd6` |
| `selection` | Blend (catppuccin/ghostty) | `#3a3e53` |
| `accent` | Mauve | `#c6a0f6` |
| `ring` | Mauve | `#c6a0f6` |
| `chrome` | Crust | `#181926` |
| `canvas` | Crust | `#181926` |
| `surface` | Surface 0 | `#363a4f` |
| `selected` | Surface 1 | `#494d64` |
| `border` | Surface 1 | `#494d64` |
| `muted` | Subtext 0 | `#a5adcb` |
| `dim` | Overlay 1 | `#8087a2` |

`chrome` and `canvas` are both Crust (Mocha uses Mantle and Crust), so the sidebar
and tab strip stand out from the pane.

## Catppuccin Mocha

Applies the **Catppuccin Mocha** palette. Catppuccin is made by the
[Catppuccin](https://github.com/catppuccin/catppuccin) community. This theme
adapts its Mocha palette for the Herdr app and is not affiliated with Catppuccin
or Herdr.

### Appearance

Mocha is a dark theme, so Herdr sets it as the dark-mode theme of the current
layout and keeps your light-mode theme. Each layout keeps its own light and dark
theme. It shows when Settings → Look → Appearance is Dark, or System with macOS
in dark mode.

### Colors

Terminal colors match Ghostty's bundled `Catppuccin Mocha` theme. Selection uses
Surface 2 so selected text stays readable.

| Herdr color | Catppuccin | Hex |
|---|---|---|
| `background` | Base | `#1e1e2e` |
| `foreground` | Text | `#cdd6f4` |
| `cursor` | Rosewater | `#f5e0dc` |
| `selection` | Surface 2 | `#585b70` |
| `accent` | Mauve | `#cba6f7` |
| `chrome` | Mantle | `#181825` |
| `canvas` | Crust | `#11111b` |
| `surface` | Surface 0 | `#313244` |
| `selected` | Surface 1 | `#45475a` |
| `border` | Surface 1 | `#45475a` |
| `muted` | Subtext 0 | `#a6adc8` |
| `dim` | Overlay 1 | `#7f849c` |

Herdr derives the other panel colors from these.

The herdr terminal UI has built-in Catppuccin themes of its own.

## Fairyfloss

Applies the **Fairyfloss** palette by [sailorhg](https://github.com/sailorhg/fairyfloss).
This theme adapts it for the Herdr app and is not affiliated with Fairyfloss or
Herdr.

### Appearance

Fairyfloss is a dark theme, so Herdr sets it as the dark-mode theme of the
current layout and keeps your light-mode theme. Each layout keeps its own light
and dark theme. It shows when Settings → Look → Appearance is Dark, or System
with macOS in dark mode.

### Colors

Background, foreground, cursor and most terminal colors match Ghostty's bundled
`Fairyfloss` theme. Three ANSI colors (1, 8 and 9) are lighter so they reach 3:1
or better on the purple background, and the two blues (4 and 12) are real blues
instead of the mint the original reuses:

| ANSI | Ghostty `Fairyfloss` | This theme |
|---|---|---|
| 1 red | `#f92672` | `#ff85ab` |
| 4 blue | `#c2ffdf` | `#a8c8ff` |
| 8 bright black | `#6090cb` | `#b0abc6` |
| 9 bright red | `#ff857f` | `#ffb0ad` |
| 12 bright blue | `#c2ffdf` | `#c8dcff` |

Selection is a dark purple (`#2e2a3d`) instead of `#8077a8`, so selected text
stays readable without a selection foreground.

App colors are built from the palette: mint (`#c2ffdf`) for `accent`, `ring` and
`working`, yellow for `blocked`, lavender for `done`, and darker and lighter
steps of the background purple for `canvas`, `chrome`, `surface` and the rest.
`foreground` is set to the terminal foreground (`#f8f8f2`) and `selected` is a
dark purple (`#36314a`), so the selected sidebar row and its status dots stay
readable. `muted` is a light lavender grey (`#eceaf1`) that reaches 4.5:1 on
`chrome` and `surface`.

## Rosé Pine Dawn (inspired by)

Inspired by **Rosé Pine Dawn** from [Rosé Pine](https://github.com/rose-pine).
It starts from the Dawn palette but changes enough of it that it is not a port.
It is not affiliated with Rosé Pine or Herdr.

### Appearance

Dawn is a light theme, so Herdr sets it as the light-mode theme of the current
layout and keeps your dark-mode theme. Each layout keeps its own light and dark
theme. It shows when Settings → Look → Appearance is Light, or System with macOS
in light mode.

### Colors

Background (Base `#faf4ed`), foreground and cursor (Text `#575279`), Love
(`#b4637a`), Pine (`#286983`) and Iris (`#907aa9`) are Rosé Pine's own. The rest
moves away from the official palette and Ghostty's bundled `Rose Pine Dawn`:

- Gold, Foam and Rose are darker (`#b87a1e`, `#3f7f8b`, `#bc6a66`) so they reach
  3:1 or better on Base. The originals are 2.1:1, 3.1:1 and 2.6:1.
- Bright ANSI colors are darker shades of the normal ones instead of repeating
  them, and bright black is `#66626c` instead of Muted.
- Black (0) is Text instead of Overlay, so black text is readable on Base. White
  (7) is Subtle (`#797593`) instead of Text, so it is lighter than black, and
  bright white (15) is Text, as in Ghostty.
- Selection is `#d4cfcf`, between Highlight Med and Highlight High.
- `accent` and `ring` are a darkened Foam (`#3a7884`), not a Rosé Pine color.
- Panel colors (`canvas`, `chrome`, `surface`, `raised`, `hover`, `selected`,
  `border`) are warm greys picked for this theme.
- `muted` (`#625e7c`) is a darker Subtle so it reaches 4.5:1 on `chrome` and
  `surface`.
- The status colors reach 3:1 on `chrome` and on a selected row: `working` is a
  dark Iris (`#7a6494`), `done` is Pine, `blocked` is a dark Gold (`#946112`),
  and `idle` and `unknown` are dark greys (`#76718a`, `#78738c`).

## License

MIT. See [LICENSE](LICENSE). The Catppuccin palette is © 2021 Catppuccin, MIT.
Fairyfloss is by sailorhg, MIT. Rosé Pine is by the Rosé Pine community, MIT.
