# gt

`gt` ("go to") is a zsh function for macOS that defines, maintains, and opens shortcuts to files, folders, and URLs.

## Install

```sh
brew install poiurewq/tap/gt
```

Then add this line to `~/.zshrc`:

```sh
source "$(brew --prefix)/share/gt/init.zsh"
```

To give the command another name, say to sit alongside Graphite's `gt`, put the name after `init.zsh`:

```sh
source "$(brew --prefix)/share/gt/init.zsh" go
```

## Usage

See `man gt`, or `gt help`.

## Data

- Shortcuts: `${XDG_DATA_HOME:-~/.local/share}/gt`
- Opener overrides: `${XDG_CONFIG_HOME:-~/.config}/gt`
- Undo history: `${XDG_STATE_HOME:-~/.local/state}/gt`

## Uninstall

Run `brew uninstall gt` and remove the `source` line from `~/.zshrc`. Then, if you don't want the data, remove the three folders above:

```sh
rm -rf "${XDG_DATA_HOME:-$HOME/.local/share}/gt" "${XDG_CONFIG_HOME:-$HOME/.config}/gt" "${XDG_STATE_HOME:-$HOME/.local/state}/gt"
```
