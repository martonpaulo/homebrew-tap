# martonpaulo/tap

Install Marton Paulo's macOS apps, WindowHop and Leve, with one Homebrew command each, and remove each app and its settings with one more.

## WindowHop

Switch between windows, not just apps. A free, native macOS window switcher.
[Website](https://windowhop.martonpaulo.com/) · [Source](https://github.com/martonpaulo/windowhop)

```sh
brew install --cask martonpaulo/tap/windowhop
```

Requires a Mac with macOS 26 or later, on Apple silicon or Intel. After installing, open WindowHop
from Applications and allow Accessibility when it asks.

WindowHop updates itself (Sparkle), so `brew upgrade` is not needed; the cask is marked
`auto_updates`. To remove it and its settings:

```sh
brew uninstall --zap --cask windowhop
```

## Leve

Today's time and today's events at the edge of your attention, in the macOS menu bar.
[Website](https://leve.martonpaulo.com/) · [Source](https://github.com/martonpaulo/leve)

```sh
brew install --cask martonpaulo/tap/leve
```

Requires a Mac with macOS 26 or later, on Apple silicon or Intel. After installing, open Leve from
Applications and allow Calendar access when it asks.

Leve updates itself (Sparkle), so `brew upgrade` is not needed; the cask is marked
`auto_updates`. To remove it and its settings:

```sh
brew uninstall --zap --cask leve
```

## License

GPL-3.0-only, like WindowHop.
