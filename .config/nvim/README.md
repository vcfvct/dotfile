# AstroNvim User Configuration Example

A user configuration template for [AstroNvim](https://github.com/AstroNvim/AstroNvim) (currently tracking **v6**, requires Neovim v0.11+)

## misc

- remapped `f12` to toggle float terminal, ctrl-p for
- use `MasonInstall xxx-lsp` to install language servers.
- neo-tree toggle hidden files -> `H`. Use 'D' to search directory(need to install 'fd' on Windows).
- comment code: `<leader>/` to for current line, otherwise use g -> options.
- for language specific 'failed to load,..., query: invalid structure at position', need to `:TSInstall ThisLanguage`.
- in the `snacks.picker` live grep (ctrl-g), keep typing to narrow the results; use `ctrl+j/k` to move through matches without leaving insert mode.

## Windows

1. backup: `Copy-Item -Path "$env:LOCALAPPDATA\nvim" -Destination "$env:LOCALAPPDATA\nvim-backup" -Recurse -Force`
2. remove existing: `rmdir "$env:LOCALAPPDATA\nvim" -Recurse -Force`. `rmdir` command is another alias for the Remove-Item cmdlet.
3. create SymbolicLink: `New-Item -ItemType SymbolicLink -Target "$env:USERPROFILE\source\repos\dotfile\.config\nvim" -Path "$env:LOCALAPPDATA\nvim"` -->

## Ubuntu

```sh
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux64.tar.gz
sudo tar -C /opt -xzf nvim-linux64.tar.gz
sudo ln -s /opt/nvim-linux64/bin/nvim /usr/bin/nvim
```

### tree-sitter compile

- need a c compiler `c/gcc/clang/zig` :
  - Windows: `choco install zig -y`
  - Ubuntu: `sudo apt-get install build-essential`, which will install `gcc`.

## shortcuts

- use `ctrl+|` to create verticle spilit buffer and `ctrl+\` for horizontal ones. And use `ctrl+up/down/left/right` to adjust width/height.
- `]/[+b` and `]/[+t` to navigate between buffers and tabs.
- inside `snacks.picker`, when in `normal` mode(esc), use `j/k` to go up and down, or in `insert` mode, use `ctrl+j/k`. Use `?` to show all mappings.
- `]\[+d` to navigate diagnostic. use `<leader>lD` to see all diagnostic.
- `<leader>lr` to rename Symbol. `<leader>lf` to format buffer. `<leader>la` to get code actions.

## Python

- Install `ty` with `uv tool install ty`. This installs it in an isolated user-level uv environment and exposes the `ty` executable on `PATH`; Neovim then starts it through nvim-lspconfig.
- Do not add `ty` to Mason's `ensure_installed` on the Microsoft package proxy. Mason requests the exact version pinned by its registry, while the proxy can lag behind. For example, a request for `ty==0.0.115` fails when the proxy only provides releases through `0.0.110`.
- Keep `ty` managed by uv and upgrade it with `uv tool upgrade ty`. Mason does not automatically fall back to the newest version available from the configured package index.

## Debugging

- for python, install `debugpy`; `isort and black` are optional. Then use f9 to toggle breakpoint and f5 to start. more bindings see `space+d`. [sample video by Micah Halter](https://www.youtube.com/watch?v=04z9v0xMDkw)

## neovim lua rpel

- use `:lua` to evaluate commands like `:lua print(jit.os)` to see lua runtime values.

## Troubleshooting

- `:LspInfo`/`:LspStart`/`:LspRestart`/`:LspStop` were removed in Neovim v0.12. Use `:checkhealth vim.lsp` and the built in `:lsp` command instead (`:h lsp-commands`).
- For `query: invalid structure at position 2992 for language lua stack traceback: [C]: in function '_ts_parse_query'`, based on [this github issue reply](https://github.com/LunarVim/LunarVim/issues/3680#issuecomment-1373552082), after running `:echo nvim_get_runtime_file('parser', v:true)`, remove the system `lua.so` under system path( not the one under `nvim-treesitter/parser`).
- For lsp.log in the `state` dir, which grows overtime, on Windows, it is on `~/AppData/Local/nvim-data/`. in linux it is in `~/.local/state/nvim/lsp.log`
- For Mason error `Installation failed for Package(name=stylua) error="Lockfile exists, installation is already running in another process (pid: 80956). Run with :MasonInstall --force to bypass."`, the `force` install may not work, need to clear the corresponding lock files, with `~/.local/share/nvim/mason/staging`(\*nix) or `C:\Users\<YourUsername>\AppData\Local\nvim-data\mason\staging`(Windows)
