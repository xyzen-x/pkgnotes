# pkgnotes

Attach a one-line note to any installed package, so you can answer "why did I install this?" later.

```
$ pkgnotes add yay "AUR helper, from Dec"
$ pkgnotes search aur
yay  AUR helper, from Dec
$ pkgnotes missing | head -3
```

## Install

Linux / macOS (needs python3; the repo must be public for the one-liner to work, otherwise copy the `pkgnotes` file onto your PATH):

```
curl -fsSL https://raw.githubusercontent.com/xyzen-x/pkgnotes/main/install.sh | bash
```

Windows is not supported (`install.ps1` just says so). Use WSL.

## Usage

```
pkgnotes add <pkg> <note...>   attach (or replace) a note; pkg must be installed
pkgnotes show <pkg>            print its note
pkgnotes rm <pkg>              delete a note
pkgnotes list                  all notes
pkgnotes search <text>         match package names and notes
pkgnotes missing               installed packages with no note
pkgnotes prune                 drop notes for packages that are gone
```

## How it works

Notes live in `~/.local/share/pkgnotes/notes.json` (override with `PKGNOTES_FILE`).
Installed packages come from the first of pacman, dpkg, rpm or brew found.

## License

MIT
