# minimal-vimrc

A small Vim setup for people who are still getting used to modal editing. It turns on line numbers, four-space indentation, search highlighting, and a few safety defaults without adding plugins.

Run the installer from the repository root:

```sh
./install.sh
```

The installer backs up an existing `~/.vimrc` before copying the new one. To preview the change first, run `./install.sh --dry-run`.

Tests use only Bash and Python's standard library:

```sh
./tests/check.sh
```
