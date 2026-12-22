# Purpose
The purpose of this is to provide a stable, well configured repository for me, and any other people looking to get into neovim. This is a full rewrite of what was here before, with much more effort into clean code and straightforward formatting/structure

# Install
Just `git clone "https://github.com/15ohms/nvim"` and place in the nvim config path. This usually in `~/.config/nvim`. Ensure that the following dependencies are installed, or not needed for your use case.

## Dependencies
[!NOTE] I have installed as many dependencies as possible with nvim's tools via lazy.nvim; but there are some that are better to be installed system-wide. The table below attempts to explain why and what for each dependency is needed[/NOTE]

[!NOTE] Dependency install instructions are for arch (via AUR or pacman). They can easily be installed on other distros with the distro specific package manager [/NOTE]

| Dependency | Needed for | Why System-wide | Install (on arch) |
| ---------- | ---------- | --------------- | ----------------- |
| `fd` | telescope fast finding | N/A | `sudo pacman -S fd` |
| LSPs | Completion and error checking | So that other programs or IDEs can reference them | `sudo pacman -S {lsp names}` |


# Usage

## Theming
- Add themes to `lua/plugins/theming.lua`
- Change applied theme in `lua/config/general.lua`
