# Neovim Config — NvChad

NvChad v2.5-based configuration with LSP, debugging, and formatting for multiple languages.

## Theme

- **Theme:** chadracula with transparent background

## LSP Servers

| Language     | Server                     | Status |
| ------------ | -------------------------- | ------ |
| C/C++        | `clangd`                   | ✅     |
| Go           | `gopls`                    | ✅     |
| Java         | `jdtls`                    | ⏳     |
| Rust         | `rust_analyzer`            | ✅     |
| JavaScript   | `typescript-language-server` | ✅   |
| TypeScript   | `typescript-language-server` | ✅   |
| PHP          | `intelephense`             | ✅     |
| Python       | `pyright`                  | ✅     |

> Java LSP (`jdtls`) not yet installed — run `:MasonInstall jdtls` or open nvim and it will auto-install.

## Debugger (DAP)

| Language | Adapter     | Config file              |
| -------- | ----------- | ------------------------ |
| C/C++    | `codelldb`  | `lua/configs/dap.lua`    |
| Go       | `delve`     | `lua/configs/dap.lua`    |
| Java     | `java-debug-adapter` | `lua/configs/dap.lua` |

### Debug Keymaps

| Key           | Action               |
| ------------- | -------------------- |
| `<leader>db`  | Toggle breakpoint    |
| `<leader>dB`  | Conditional breakpoint |
| `<leader>dc`  | Continue / start     |
| `<leader>dsi` | Step into            |
| `<leader>dso` | Step over / out      |
| `<leader>dt`  | Terminate            |
| `<leader>du`  | Toggle DAP UI sidebar |
| `<leader>dh`  | Hover evaluate       |
| `<leader>dr`  | Evaluate expression  |

## Format on Save

Auto-formats via `conform.nvim` on save:

| Language   | Formatter          |
| ---------- | ------------------ |
| Lua        | `stylua`           |
| C/C++      | `clang-format`     |
| Go         | `gofmt`            |
| Rust       | `rustfmt`          |
| Java       | `google-java-format` |
| Python     | `black`            |
| JavaScript | `prettier`         |
| TypeScript | `prettier`         |
| PHP        | `php-cs-fixer`     |
| HTML/CSS   | `prettier`         |
| JSON/YAML  | `prettier`         |

## Telescope (Fuzzy Finder)

| Key           | Action            |
| ------------- | ----------------- |
| `<C-p>`       | Find files        |
| `<C-f>`       | Live grep (search text) |
| `<leader>ff`  | Find files (NvChad default) |
| `<leader>fw`  | Live grep (NvChad default) |
| `<leader>fb`  | Buffers           |
| `<leader>fh`  | Help tags         |

## File Explorer

Toggle with `<leader>e` (NvChad default) via `nvim-tree.lua`.

## Terminal

Use `<leader>h` for horizontal terminal or `<leader>v` for vertical terminal (via `toggleterm.nvim`).

## Splits

| Key           | Action           |
| ------------- | ---------------- |
| `<leader>sv`  | Vertical split   |
| `<leader>sh`  | Horizontal split |
| `<leader>sx`  | Close split      |
| `<C-w>h/j/k/l`| Navigate splits |

## Other Keymaps

| Key               | Action               |
| ----------------- | -------------------- |
| `;`               | Enter command mode   |
| `jk`              | Escape (insert mode) |
| `gd`              | Go to definition     |
| `gD`              | Go to declaration    |
| `gr`              | Find references      |
| `gI`              | Go to implementation |
| `K`               | Hover documentation  |
| `<leader>rn`      | Rename symbol        |
| `<leader>ca`      | Code action          |
| `<leader>sm`      | Maximize split       |
| `<Tab>`           | Next buffer          |
| `<S-Tab>`         | Previous buffer      |
| `<leader>x`       | Close buffer         |

## Customization

- **Plugins:** `lua/plugins/init.lua`
- **Keymaps:** `lua/mappings.lua`
- **Options:** `lua/options.lua`
- **LSP config:** `lua/configs/lspconfig.lua`
- **DAP config:** `lua/configs/dap.lua`
- **DAP UI config:** `lua/configs/dapui.lua`
- **Formatter config:** `lua/configs/conform.lua`
- **UI/theme:** `lua/chadrc.lua`
