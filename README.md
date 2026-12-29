<div align="center" id="madewithlua">
    <img src="https://github.com/mantle2048/my_assets/raw/master/dotfiles.png" width="400", height="250">
</div>
<h1 align="center"> Dotfiles
</h1>

My linux configuration dotfiles (including `neovim`/`astronvim`, `tmux`, `bash`, `jupyter`, etc), which are managed by `dotbot`.

## User setup on Linux x86_64

Run from a regular account with Bash, curl, and Python 3.12 or another Python 3
with `tarfile.data_filter`. Keep the checkout in place for the symlinks.

```bash
cd ~/.dotfiles
./bootstrap --dry-run
./bootstrap
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
./install --except clean shell
exec bash -l
```

The last installation step is separate. Review any existing dotfiles before
linking them. The flags skip cleanup and post-install shell commands.

- Bootstrap creates `~/code`, `~/ckpts`, and `~/software`. It skips commands
  found on PATH, uses upstream stable releases for missing tools, and links
  executables into `~/.local/bin`. Rustup uses its standard home directories.
  Missing Git, tmux or unzip use isolated conda-forge environments via micromamba.
- New shells load copies of `bashrc_local_before` and `bashrc_local_after`
  through this repo's Bash configuration. Existing local copies are preserved.
  Customize them directly on each host.
- The script reports failures and exits nonzero if any step fails. Fix the
  reported cause and rerun it. It never invokes Dotbot or edits system packages.

### Mason on hosts without python3-venv

Run `./bootstrap --mason-only` to check uv, unzip and Python environment creation
again, including after deleting Mason's data directory. The script creates a
temporary venv and runs pip inside it. If that fails, it uses `uv python install
--no-bin 3.12` and links `bootstrap-mason-python` into Mason's bin directory.
The helper redirects only Python venv creation under Mason. Other calls pass
through to the interpreter on PATH, including active project environments.
Restart Neovim and retry failed packages with e.g. `:MasonInstall ty`.
