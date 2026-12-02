# Halo

An Omarchy theme of light caught in glass and liquid chrome.

Halo is soft, modern and quiet: deep ink for the background, cool white text,
and a light that runs from peach through coral and lilac to ice. The focused
window wears a ring of that light that slowly circles it, and the four
original 4K backgrounds each have their own intro and a seamless loop.

![Halo on the desktop](preview.png)

![Halo](backgrounds/1-halo.jpg)

| Flux | Corona | Veil |
| --- | --- | --- |
| ![Flux](backgrounds/2-flux.jpg) | ![Corona](backgrounds/3-corona.jpg) | ![Veil](backgrounds/4-veil.jpg) |

## What you get

- **Palette**: deep ink (`#0c0e16`), cool white text (`#ecebf4`), a coral
  peach accent (`#ff9b8c`) and a bright, modern terminal palette: rose, mint,
  apricot, sky, lilac and aqua. Every colour reads at 4:1 or better on the
  background.
- **Ring of light**: the focused window's border runs peach, coral, lilac,
  ice and back to peach, and circles the window once every ten seconds. A soft
  glow of the same light turns with it, and a thin sheen sits inside, like the
  edge of a pane of glass.
- **Glass motion**: windows float up into place with the faintest give, close
  with a short fade, and workspaces slide with a soft fade.
- **Shell**: menus, the launcher and the lock screen are ink cards ringed in
  the same light.
- **Backgrounds**: four, all 3840x2160, each with a 4K intro and a seamless
  12-second loop:
  1. **Halo**: a glass ring floating in the dark. The intro draws the ring
     around and lights it; the loop sends a highlight around the glass while
     its colours slowly turn.
  2. **Flux**: liquid chrome. The intro pulls scattered drops together into
     one body; the loop lets the drops drift, merge and split again.
  3. **Corona**: a total eclipse. The intro lights the rim from one side and
     opens the corona; the loop slowly turns its rays.
  4. **Veil**: frosted silk ribbons. The intro unfurls them one by one; the
     loop lets them wave and turn over.

## Install

Clone it straight into your themes, drop the `.git` folder, and apply it:

```bash
git clone --depth 1 https://github.com/itscallssh/omarchy-halo-theme ~/.config/omarchy/themes/halo
rm -rf ~/.config/omarchy/themes/halo/.git
omarchy theme set halo
```

The circling border, glow, sheen and window motion live in `hyprland.lua`.
Omarchy drops a theme's Lua when the theme is installed with
`omarchy theme install <git url>`, so install it as above. Installed from git,
Halo still has its palette, borders, shell, backgrounds, intros and loops, but
the border stands still.

## Notes

- An intro plays at login, when you switch to Halo, and when you pick one of
  its backgrounds. Appearance > Animations turns intros, loops and the
  circling border off; `omarchy theme bg intro toggle` turns intros off on
  their own.
- Omarchy pauses the background loops on battery by itself.
- Needs Hyprland 0.57 or newer for the inner sheen (`decoration.glow`) and the
  turning glow.

## License

MIT. See [LICENSE](LICENSE).
